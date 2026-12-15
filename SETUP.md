# Setting up a CM Command Centre agent team

Follow this when the user asks you to set them up (the dashboard's "Set me up in Claude" link sends that prompt,
with their dashboard address). The user may not be technical: explain each approval in one plain sentence, and do
the work yourself wherever a tool lets you. Never ask them to paste a token or secret into the chat.

You need from the prompt: the dashboard address (`https://…`), called DASHBOARD below, and its host name, HOST.

1. **Environment.** Call `get_environment`, then `create_environment` with:
   - name `CM Command Centre`, scope `personal`, repositories `["<this repository's owner/name>"]`
   - `set_environment_variables`: `{"CM_URL": "DASHBOARD"}`
   - `allowed_hosts`: `["HOST"]`, `allow_package_managers: true`, `allow_mcp_servers: true`
   - `switch_session`: `network_only`
   Tell the user first: "I'm creating your CM Command Centre environment. Please approve it."
   If they already have an environment with that name, use it and skip to step 2.
2. **Token.** The agent token comes from step 2 of the dashboard's setup page. If you have `request_credential`,
   use it for HOST, header `Authorization`, prefix `Bearer`, so the user pastes it into a secure box, not the chat.
   If you don't, tell the user exactly this, then wait for them to say it's done:
   "Open claude.ai/code, click the environment control under the message box, hover over CM Command Centre and
   click its settings icon. Click Network secrets, then Add secret. Put HOST in the Host (or Allowed websites)
   field and paste your agent token into Token (or Value). Click Add."
3. **Check.** Run `curl -s -o /dev/null -w '%{http_code}' DASHBOARD/api/kit`. 200 means the token works. 401 means
   the token is wrong or missing: ask the user to create a new one on the setup page and repeat step 2. Anything
   else: tell the user what you saw and stop.
4. **Agent task.** Call `create_trigger` with name `dispatch`, `create_new_session_on_fire: true`, no
   `cron_expression`, the environment id from step 1, `initiation: human_request`, and prompt
   `Follow ops/routines/dispatch.md for the payload below.` Pass no `connectors` argument, so the user's connectors
   stay available. If `create_trigger` is not available, tell the user to create it on claude.ai/code/routines with
   that name and prompt, this repository, the CM Command Centre environment and an API trigger.
5. **Hand back.** Tell the user, in these words or close to them:
   "Last step, about a minute: open claude.ai/code/routines, open the task called dispatch, choose Edit from the
   menu next to its name, click + in the Trigger row and choose API. Copy the Fire URL, click Generate token and
   copy the token. Paste both into step 4 of the dashboard's setup page, click Save trigger, then Test."
   Only the user can generate that token: Claude Code has no tool for it.

Do not edit or commit anything in this repository during setup.
