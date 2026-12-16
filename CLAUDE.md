# CM Command Centre agent launcher

This repository starts a CM Command Centre agent team on your own Claude account. It holds no agents itself:
at session start, `scripts/sync-kit.sh` downloads the subagents, skills, hooks and routines from the dashboard
into `.claude/` and `ops/`, using the agent token that your Claude environment adds to the request.

- If the user asks you to set them up, follow `SETUP.md`. That works without the agent kit.
- Otherwise, if the session-start message says the agent kit was not installed, or `.claude/kit-version` does
  not exist, tell the user what that message said and stop. Do not try to work around it.
- Otherwise follow the prompt you were given, for example `ops/routines/dispatch.md` or `ops/chief-of-staff.md`.
- Never edit or commit the downloaded files. They are replaced at the next session start.
