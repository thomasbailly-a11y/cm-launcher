# CM Command Centre launcher

A public starting point for CM Command Centre agent teams. It contains no business content: the agent team
(subagents, skills, hooks, routines) is downloaded from your dashboard at the start of each Claude Code session,
and only with your own agent token.

## Use it

1. Sign in to your CM Command Centre and follow **Connect your own Claude** (`/setup`). It gives you an agent token.
2. In Claude Code on the web, create a cloud environment with:
   - environment variable `CM_URL` set to the dashboard's address,
   - network access to the dashboard's host,
   - a network secret for that host: header `Authorization`, value `Bearer <your token>`.
3. Create your `dispatch` routine on this repository, in that environment.

The source of this repository lives in the dashboard repository under `launcher/`. Change it there.
