# Backvera for AI agents

[Backvera](https://backvera.com) backs up WordPress sites and restores them. This repository connects AI agents to it: the configuration for the Backvera MCP server, and skills that teach an agent the common workflows.

With it you can ask your agent things like:

- "Which of my sites need attention?"
- "Why does the backup of example.com keep failing?"
- "Back up example.com now, with the note 'before the redesign'."
- "Put yesterday's backup of example.com on staging."
- "The post 'Summer sale' on example.com was deleted. Bring it back from the last backup that has it."

## What is in here

| Path | What it is |
|---|---|
| `skills/` | Three workflow skills (below) |
| `rules/` | The same ground rules as a Cursor rule |
| `.claude-plugin/` | Claude Code plugin manifest and marketplace |
| `.cursor-plugin/` | Cursor plugin manifest |
| `.codex-plugin/`, `.agents/plugins/` | Codex and ChatGPT plugin manifest, and a marketplace for local installs |
| `.mcp.json`, `mcp.json` | The Backvera MCP server. Claude Code and Codex read the first, Cursor the second |
| `server.json` | The server's entry in the MCP Registry |
| `AGENTS.md` | A short brief for any agent, to read or to paste into your own `AGENTS.md` |
| `scripts/check.sh` | Checks the manifests against each other and against the directories' limits |
| `plugin/` | The same plugin with only the files Claude's plugin directory accepts; written by `scripts/sync-directory-plugin.sh`, not edited by hand |
| `scripts/build-openai-zip.sh` | Builds the ZIP for OpenAI's plugin directory into `dist/` |
| `.github/workflows/` | Runs the checks on every push, and publishes `server.json` to the MCP Registry on request |

## Skills

| Skill | Use it for |
|---|---|
| `check-sites` | What needs attention across all your sites, most urgent first |
| `investigate-failed-backup` | Why a site's backups fail or stopped, and what to do about it |
| `restore-safely` | Bringing back a site, a file, a table, a post or an order without losing newer work |

The skills describe procedures; the MCP server's own tool descriptions say what each tool takes. Skills ask for your confirmation before anything that overwrites or deletes.

## Install

You need a Backvera account, on any plan. Sign-in is OAuth in the browser: you pick full access or view only, and can disconnect at any time in Backvera under Settings, API & apps.

### Claude Code

```bash
claude plugin marketplace add apptlysoft/backvera-ai
claude plugin install backvera@backvera
```

Then run `/mcp` in Claude Code, pick `backvera` and sign in.

To try it from a clone without installing: `claude --plugin-dir ./backvera-ai`.

### Cursor

```bash
git clone https://github.com/apptlysoft/backvera-ai.git ~/.cursor/plugins/local/backvera
```

Run "Developer: Reload Window", then sign in to the `backvera` server in the MCP settings.

### Codex

Open a clone of this repository in Codex: its marketplace in `.agents/plugins/` is found by itself. To add it from anywhere:

```bash
codex plugin marketplace add apptlysoft/backvera-ai
```

Install `backvera` from the plugin list, then sign in once (Codex does not
open the sign-in page by itself):

```bash
codex mcp login backvera    # or /mcp login backvera inside Codex
```

### MCP server only

Any client that speaks remote MCP and can sign in with OAuth can connect to the server without the skills:

```
https://mcp.backvera.com/mcp
```

```bash
# Claude Code
claude mcp add --transport http --scope user backvera https://mcp.backvera.com/mcp
```

```json
{
  "mcpServers": {
    "backvera": { "url": "https://mcp.backvera.com/mcp" }
  }
}
```

That JSON goes in `.cursor/mcp.json` for Cursor. The steps for Claude, ChatGPT, Gemini CLI and others are on [backvera.com/mcp-server](https://backvera.com/mcp-server/).

## The MCP server

- **Endpoint**: `https://mcp.backvera.com/mcp`, Streamable HTTP.
- **Sign-in**: OAuth only. API keys are for the REST API and are not accepted here.
- **View only**: chosen at sign-in. The agent can then look but not change anything.
- **Permissions**: the agent acts as you, in every workspace you belong to, and can do no more than your role allows. Plan limits apply as they do in the app.
- **Record**: changes an agent makes are marked with its name in the audit log.

## What the tools can do in your name

With full access, the server's tools can:

- **Overwrite a website**: restore a backup over a live site or another site in your account, load a backup into staging, and push staging to the live site.
- **Delete**: sites and projects together with all their backups (this cannot be undone), staging sites, remote copy destinations, notification channels and report schedules. Shortening how long backups are kept deletes the older ones.
- **Send**: email invitations, backup reports by email to the addresses you give, test notifications, and copies of your backups to storage you connected in Backvera.
- **Change access**: invite people to a workspace, change their role and remove them.
- **Change settings**: add sites and projects, change backup schedules and pause backups, choose who is notified, start backups and downloads, make and extend staging sites, and move a subscription from one site to another.

They cannot buy, change or cancel a plan, and they take no payments. They never ask for a password, key or token of another service: storage logins, server logins and chat webhooks are entered in the Backvera app only. With view only access, every tool that changes something is refused.

## Privacy

The plugin contains no code that runs on your machine: it is configuration and Markdown. The MCP server passes your requests to the Backvera API with your own sign-in and stores none of the data. See the [privacy policy](https://backvera.com/privacy-policy/) and [terms](https://backvera.com/terms-of-service/).

## Support

[backvera.com/contact](https://backvera.com/contact/), or open an issue in this repository.

## License

MIT
