// A lesson page: one step at a time, Copy buttons and the quiz.
(function () {
  const $ = (q, el = document) => el.querySelector(q);
  const $$ = (q, el = document) => [...el.querySelectorAll(q)];
  const steps = $$('.step');
  let at = 0;
  let all = false;

  function draw(moved) {
    at = Math.max(0, Math.min(at, steps.length - 1));
    steps.forEach((step, i) => step.classList.toggle('off', !all && i !== at));
    $('.where').textContent = all ? `${steps.length} steps` : `Step ${at + 1} of ${steps.length}`;
    $('.all').textContent = all ? 'One at a time' : 'Show all';
    for (const b of $$('.back')) b.disabled = all || at === 0;
    for (const b of $$('.next')) b.disabled = all || at === steps.length - 1;
    $('.walk-end').hidden = all;
    if (!moved) return;
    history.replaceState(null, '', all ? '#all' : `#step-${at + 1}`);
    if ($('.walk').getBoundingClientRect().top < 0) $('.walk').scrollIntoView();
  }

  function fromAddress() {
    const step = location.hash.match(/^#step-(\d+)$/);
    all = location.hash === '#all';
    if (step) at = Number(step[1]) - 1;
    draw(false);
  }

  for (const b of $$('.next')) b.addEventListener('click', () => { at += 1; draw(true); });
  for (const b of $$('.back')) b.addEventListener('click', () => { at -= 1; draw(true); });
  $('.all').addEventListener('click', () => { all = !all; draw(true); });
  addEventListener('hashchange', fromAddress);

  for (const b of $$('.copy')) {
    b.addEventListener('click', async () => {
      const pre = $('pre', b.parentNode);
      try {
        await navigator.clipboard.writeText(pre.textContent);
        b.textContent = 'Copied';
      } catch {
        // No clipboard here: select the command, ready for the usual copy keys.
        getSelection().selectAllChildren(pre);
        b.textContent = 'Selected';
      }
      setTimeout(() => { b.textContent = 'Copy'; }, 1500);
    });
  }

  for (const set of $$('.quiz fieldset')) {
    const feedback = document.createElement('div');
    feedback.className = 'feedback';
    feedback.setAttribute('aria-live', 'polite');
    set.append(feedback);
    set.addEventListener('change', (event) => {
      const right = event.target.value === set.dataset.answer;
      feedback.className = `feedback ${right ? 'right' : 'wrong'}`;
      feedback.textContent = right
        ? `Right: ${set.dataset.why}`
        : 'Not quite. Think it through again, then try another answer.';
    });
  }

  for (const el of $$('.walk')) el.hidden = false;
  document.documentElement.classList.add('js');
  fromAddress();
})();
