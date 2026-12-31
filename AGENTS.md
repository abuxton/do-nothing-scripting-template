# AGENTS.md

This project teaches scripting, development and electronics through do-nothing lessons: scripts that explain each step and run nothing unless the learner chooses to. Courses are planned with Matt Pocock's [teach skill](https://www.aihero.dev/skills-teach): it decides what to teach next, and do-nothing lessons are how it's taught.

- When writing or changing a lesson, follow [do-nothing/AUTHORING.md](do-nothing/AUTHORING.md).
- **When the person runs `/teach`:** this folder is the teaching workspace. Keep `MISSION.md`, `RESOURCES.md`, `NOTES.md`, `learning-records/` and `reference/` at the top, as the skill says. Don't write `lessons/NNNN-name.html`. Make each lesson with `./do-nothing/do-nothing new --page` instead, and follow [Build a course with the teach skill](do-nothing/AUTHORING.md#build-a-course-with-the-teach-skill).
- **When the person wants to learn a topic, or wants a course:** only they can start the skill, so suggest they type `/teach`. `./do-nothing/do-nothing skill` says whether it's installed and how to get it. Ask before installing it. For a single lesson, just write it.
- Lessons live in `lessons/`. Start each one with `./do-nothing/do-nothing new`.
- `index.html` files are built. Change `teach.sh`, `README.md` or `page.md`, then run `./do-nothing/do-nothing pages`.
- Before you finish, run `./do-nothing/do-nothing check`.
- `do-nothing/` is the shared tool. Change it only when asked to, and then run `./do-nothing/tests/run.sh`.
