#!/usr/bin/env python3
"""Build the lesson pages. Run it with: ./do-nothing/do-nothing pages [--check]

Each lesson with a page.md gets an index.html beside it, and index.html at the
top of the project links them together. The words, steps and commands come from
teach.sh, README.md, the lesson's scripts and page.md, so change those and build
again. Python's standard library only.

    build.py ROOT BASH [--check] < list of teach.sh paths, one per line
"""
import html
import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import quote

MARK = "<!-- Built by do-nothing pages. Don't edit by hand. -->"
FROM_README = re.compile(r"(?i)wiring$|if (something|it) ")


class Problem(Exception):
    pass


def esc(text):
    return html.escape(text, quote=False)


# ── Markdown, as far as these lessons use it ──────────────────────────


def inline(text, folder):
    def link(m):
        picture, words, url = m[1], m[2], html.unescape(m[3])
        if picture:
            return f'<a href="{html.escape(url)}"><img src="{html.escape(url)}" alt="{html.escape(html.unescape(words))}"></a>'
        # Another lesson's README is that lesson's page, if it has one.
        if url.endswith("README.md") and "://" not in url and (folder / url).with_name("page.md").is_file():
            url = url[: -len("README.md")] or "./"
        return f'<a href="{html.escape(url)}">{words}</a>'

    codes = []

    def keep(m):
        codes.append(f"<code>{esc(m[1])}</code>")
        return f"\0{len(codes) - 1}\0"

    text = esc(re.sub(r"`([^`]+)`", keep, text))
    text = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", text)
    text = re.sub(r"(!?)\[([^\]]*)\]\(([^)\s]+)\)", link, text)
    return re.sub(r"\0(\d+)\0", lambda m: codes[int(m[1])], text)


def plain(text):
    return html.unescape(re.sub(r"<[^>]+>", "", inline(text, Path("."))))


def list_html(kind, items):
    return f"<{kind}>" + "".join(f"<li>{item}</li>" for item in items) + f"</{kind}>"


def markdown(text, folder):
    out, words, items, kind, lines = [], [], [], "", text.split("\n")

    def flush():
        if words:
            out.append(f"<p>{inline(' '.join(words), folder)}</p>")
        if items:
            out.append(list_html(kind, [inline(i, folder) for i in items]))
        words.clear()
        items.clear()

    i = 0
    while i < len(lines):
        line = lines[i]
        i += 1
        item = re.match(r"(-|\d+\.) +(.*)", line)
        if line.startswith("```"):
            flush()
            code = []
            while i < len(lines) and not lines[i].startswith("```"):
                code.append(lines[i])
                i += 1
            i += 1
            out.append("<pre>" + esc("\n".join(code)) + "</pre>")
        elif not line.strip():
            flush()
        elif line.startswith("### "):
            flush()
            out.append(f"<h3>{inline(line[4:], folder)}</h3>")
        elif line.startswith("> "):
            flush()
            out.append(f'<div class="warn">{inline(line[2:], folder)}</div>')
        elif item:
            new = "ul" if item[1] == "-" else "ol"
            if words or new != kind:
                flush()
            kind = new
            items.append(item[2])
        elif items:
            items[-1] += " " + line.strip()
        else:
            words.append(line.strip())
    flush()
    return "\n".join(out)


def sections(text):
    """Split Markdown at its ## headings: the part before them, then (heading, body)."""
    parts = [[None, []]]
    fenced = False
    for line in text.split("\n"):
        fenced ^= line.startswith("```")
        if line.startswith("## ") and not fenced:
            parts.append([line[3:].strip(), []])
        else:
            parts[-1][1].append(line)
    return [(heading, "\n".join(body).strip()) for heading, body in parts]


def read_readme(path):
    """The title, the first paragraph, the rest of the top part, and the sections."""
    text = path.read_text(encoding="utf-8") if path.is_file() else ""
    (_, top), *rest = sections(text)
    title = re.search(r"^# (.+)$", top, re.M)
    blocks = [b for b in re.split(r"\n\s*\n", re.sub(r"^# .+$", "", top, count=1, flags=re.M).strip()) if b.strip()]
    summary = ""
    if blocks and not re.match(r"\*\*|-|>|```|!|\d+\.", blocks[0]):
        summary = " ".join(blocks.pop(0).split())
    return title[1].strip() if title else "", summary, "\n\n".join(blocks), rest


# ── The steps of teach.sh ─────────────────────────────────────────────


def prose(text):
    """A step's words. Lines stay as typed; lists become lists."""
    out, run, kind = [], [], None

    def flush():
        if kind == "p":
            out.append("<p>" + "<br>\n".join(run) + "</p>")
        elif kind == "pre":
            out.append("<pre>" + "\n".join(run) + "</pre>")
        elif kind:
            out.append(list_html(kind, run))
        run.clear()

    for line in text.split("\n"):
        item = re.match(r"(-|\d+\.) +(.*)", line)
        if item:
            new, line = ("ul" if item[1] == "-" else "ol"), item[2]
        else:
            new = "pre" if line.startswith("  ") else "p" if line.strip() else None
        if new != kind:
            flush()
            kind = new
        if new:
            line = esc(line[2:] if new == "pre" else line)
            if new != "pre":
                line = re.sub(r"(https?://[^\s<]*[^\s<.,;:!?)'])", r'<a href="\1">\1</a>', line)
            run.append(line)
    flush()
    return "\n".join(out)


def shell(command):
    return f'<div class="shell"><pre>{esc(command)}</pre><button type="button" class="copy">Copy</button></div>'


def step(title, body):
    title, stop = re.subn(r"\s*\(([^)]*to stop)\)$", "", title)
    hint = '<p class="hint">Runs until you press Ctrl+C</p>\n' if stop else ""
    return f'<section class="step">\n<h2>{esc(title)}</h2>\n{hint}{body}\n</section>'


def steps_of(root, bash, folder):
    script = folder / "teach.sh"
    run = subprocess.run([bash, str(script.relative_to(root)), "--export"], cwd=root, stdin=subprocess.DEVNULL, capture_output=True)
    if run.returncode:
        raise Problem("teach.sh stopped: " + (run.stderr.decode(errors="replace").strip().splitlines() or ["no message"])[0])
    fields = run.stdout.decode("utf-8").split("\0")[:-1]
    if not fields or len(fields) % 4:
        raise Problem("couldn't read the steps of teach.sh. Does it print anything outside its steps?")
    for i in range(0, len(fields), 4):
        kind, title, text, extra = fields[i : i + 4]
        body = prose(text)
        if kind == "manual":
            body = '<p class="hint">You do this by hand</p>\n' + body
        elif kind == "guide":
            body += f'\n<p><a href="{html.escape(extra)}">Open {esc(re.sub(r"^https?://", "", extra))}</a></p>'
        elif kind == "ask":
            body += f'\n<div class="note">The commands on this page use <code>{esc(extra)}</code>. Swap in your own answer when you type them.</div>'
        elif kind == "command":
            # show_and_run: the page shows the file, so the command only has to run it.
            shown = re.match(r"cat (\S+); echo '--- running ---'; (.*)", extra, re.S)
            if shown and (root / shown[1]).is_file():
                path, extra = root / shown[1], shown[2]
                body += f'\n<details open><summary>Read {esc(path.name)} first</summary><pre>{esc(path.read_text(encoding="utf-8").rstrip())}</pre></details>'
            body += "\n" + shell(extra)
        yield step(title, body)


# ── page.md ───────────────────────────────────────────────────────────


def quiz(text, folder):
    out = []
    intro, *questions = re.split(r"^### ", text, flags=re.M)
    if not questions:
        raise Problem("page.md: 'Check yourself' has no questions. Start each one with ###")
    for number, block in enumerate(questions, 1):
        question, _, rest = block.partition("\n")
        answers = re.findall(r"^- \[([ xX])\] (.+)$", rest, re.M)
        right = [i for i, (tick, _) in enumerate(answers) if tick != " "]
        why = re.search(r"^Why: (.+(?:\n.+)*)", rest, re.M)
        if len(answers) < 2 or len(right) != 1:
            raise Problem(f"page.md: question {number} needs two or more answers, with one marked - [x]")
        labels = "\n".join(
            f'<label><input type="radio" name="q{number}" value="{i}"> {inline(words, folder)}</label>' for i, (_, words) in enumerate(answers)
        )
        reason = html.escape(plain(" ".join(why[1].split()))) if why else ""
        out.append(f'<fieldset data-answer="{right[0]}" data-why="{reason}">\n<legend>{number}. {inline(question.strip(), folder)}</legend>\n{labels}\n</fieldset>')
    return markdown(intro, folder) + '\n<form class="quiz">\n' + "\n".join(out) + "\n</form>"


def extras(folder):
    """The steps that page.md adds, and the box for the foot of the page."""
    text = re.sub(r"<!--.*?-->", "", (folder / "page.md").read_text(encoding="utf-8"), flags=re.S)
    steps, foot = [], ""
    for heading, body in sections(text)[1:]:
        if heading == "Check yourself":
            steps.append(step(heading, quiz(body, folder)))
        elif heading == "Your win":
            steps.append(step(heading, f'<div class="win">{markdown(body, folder)}</div>'))
        elif heading == "Stuck, or curious?":
            foot = f'<div class="ask"><strong>{heading}</strong> {inline(" ".join(body.split()), folder)}</div>'
        else:
            steps.append(step(heading, markdown(body, folder)))
    return steps, foot


# ── The pages ─────────────────────────────────────────────────────────


def head(root, up, title, description):
    theme = f'\n<link rel="stylesheet" href="{up}theme.css">' if (root / "theme.css").is_file() else ""
    return f"""<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{esc(title)}</title>
<meta name="description" content="{html.escape(description)}">
<link rel="stylesheet" href="{up}do-nothing/pages/style.css">
<link rel="stylesheet" href="{up}do-nothing/pages/lesson.css">{theme}
</head>
{MARK}
"""


def lesson_page(root, bash, folder, group):
    rel = folder.relative_to(root)
    up = "../" * len(rel.parts)
    title, summary, facts, more = read_readme(folder / "README.md")
    added, foot = extras(folder)
    steps = [*steps_of(root, bash, folder), *added]
    details = "\n".join(
        f'<details class="more"><summary>{esc(heading)}</summary>\n{markdown(body, folder)}\n</details>'
        for heading, body in more
        if FROM_README.match(heading)
    )
    at = group.index(folder)

    def near(i, word):
        if not 0 <= i < len(group):
            return "<span></span>"
        return f'<a href="{up}{quote(group[i].relative_to(root).as_posix())}/index.html">{word}: {esc(name_of(group[i]))}</a>'

    return head(root, up, title or rel.name, plain(summary)) + f"""<body>
<main>
<header class="lesson">
  <div class="kicker"><a href="{up}index.html">{esc(heading_of(rel.parent.as_posix()))}</a> · Lesson {at + 1} of {len(group)}</div>
  <h1>{esc(title or rel.name)}</h1>
  <p class="lede">{inline(summary, folder)}</p>
  <div class="facts">
{markdown(facts, folder)}
  </div>
</header>
<div class="note">Nothing on this page runs. Type each command in a terminal, from the project's top folder. To be walked through the same steps there: <code>./{esc(rel.as_posix())}/teach.sh</code></div>
<div class="walk" hidden><button type="button" class="back">Back</button><span class="where" role="status"></span><button type="button" class="all">Show all</button><button type="button" class="next">Next</button></div>
{chr(10).join(steps)}
<div class="walk walk-end" hidden><button type="button" class="back">Back</button><button type="button" class="next">Next</button></div>
{details}
{foot}
<nav class="course">{near(at - 1, "Previous")}<a href="{up}index.html">All lessons</a>{near(at + 1, "Next")}</nav>
</main>
<script src="{up}do-nothing/pages/lesson.js"></script>
</body>
</html>
"""


def heading_of(parent):
    """What to call a folder of lessons. Pages use this and not the project's name,
    so renaming the project changes only the top index.html."""
    words = parent.replace("-", " ").replace("_", " ").strip(".") or "lessons"
    return words[0].upper() + words[1:]


def name_of(folder):
    return read_readme(folder / "README.md")[0] or folder.name


def is_draft(folder):
    return any("TODO:" in f.read_text(encoding="utf-8", errors="ignore") for f in folder.iterdir() if f.is_file() and f.name != "index.html")


def index_page(root, site, lede, groups):
    total = sum(map(len, groups.values()))
    out = []
    for parent, folders in groups.items():
        cards = []
        for folder in folders:
            summary = re.sub(r"</?a\b[^>]*>", "", inline(read_readme(folder / "README.md")[1], folder))
            badge = '\n  <div class="meta"><span class="badge draft">Draft</span></div>' if is_draft(folder) else ""
            cards.append(f"""<article class="card">
  <h3><a href="{quote(folder.relative_to(root).as_posix())}/index.html">{esc(name_of(folder))}</a></h3>
  <p class="summary">{summary}</p>{badge}
</article>""")
        out.append(f'<section class="board-group">\n<h2>{esc(heading_of(parent))}</h2>\n<div class="cards">\n{chr(10).join(cards)}\n</div>\n</section>')
    return head(root, "", site, plain(lede)) + f"""<body class="board">
<main>
<header class="lesson">
  <div class="kicker">{total} lesson{"" if total == 1 else "s"}</div>
  <h1>{esc(site)}</h1>
  <p class="lede">{inline(lede, root)}</p>
</header>
{chr(10).join(out)}
</main>
</body>
</html>
"""


def in_order(path):
    return [(0, int(p), "") if p.isdigit() else (1, 0, p) for p in re.split(r"(\d+)", path) if p]


def main():
    root, bash, check = Path(sys.argv[1]).resolve(), sys.argv[2], "--check" in sys.argv[3:]
    lessons = [root / line for line in sys.stdin.read().splitlines() if line]
    folders = sorted((p.parent for p in lessons), key=lambda f: in_order(f.relative_to(root).as_posix()))
    groups = {}
    for folder in folders:
        if folder != root and (folder / "page.md").is_file():
            groups.setdefault(folder.parent.relative_to(root).as_posix(), []).append(folder)
    # The project's own lessons come before its examples.
    groups = dict(sorted(groups.items(), key=lambda g: g[0] != "lessons"))
    title, lede, _, _ = read_readme(root / "README.md")
    site = title or "Lessons"

    # What each index.html should be. None means a built page that's no longer wanted.
    wanted, problems = {}, []
    for folder in folders:
        if folder != root:
            wanted[folder / "index.html"] = None
    for group in groups.values():
        for folder in group:
            try:
                wanted[folder / "index.html"] = lesson_page(root, bash, folder, group)
            except (Problem, UnicodeDecodeError) as error:
                problems.append(f"{folder.relative_to(root).as_posix()}: {error}")
    wanted[root / "index.html"] = index_page(root, site, lede, groups) if groups else None

    stale = []
    for path, text in wanted.items():
        name = path.relative_to(root).as_posix()
        now = path.read_text(encoding="utf-8", errors="replace") if path.is_file() else None
        if now == text or (now is not None and text is None and MARK not in now):
            continue
        if now is not None and MARK not in now:
            problems.append(f"{name} wasn't made by this tool, so it won't be replaced. Move or rename it")
        else:
            stale.append((path, name, text))
    if problems:
        sys.exit("\n".join(problems))
    if check:
        if stale:
            sys.exit("out of date, so run ./do-nothing/do-nothing pages: " + ", ".join(name for _, name, _ in stale))
        return
    for path, name, text in stale:
        if text is None:
            path.unlink()
            print(f"Removed {name}")
        else:
            path.write_text(text, encoding="utf-8")
            print(f"Wrote {name}")
    if not groups:
        print("No lesson has a page yet. Add one: ./do-nothing/do-nothing page FOLDER")
    elif not stale:
        print("The pages are up to date")


if __name__ == "__main__":
    main()
