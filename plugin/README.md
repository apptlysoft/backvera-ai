# Backvera for Claude

Backvera backs up WordPress sites and restores them. This plugin connects Claude to your Backvera account and adds three skills for the common workflows.

## What it contains

- **A connection to the Backvera MCP server**, hosted by Backvera. This is the only server the plugin contacts.
- **Three skills**, as Markdown: procedures Claude follows for a task.

The plugin contains no code, and nothing in it runs on your computer.

## Skills

| Skill | Use it for |
|---|---|
| `check-sites` | What needs attention across all your sites, most urgent first |
| `investigate-failed-backup` | Why a site's backups fail or stopped, and what to do about it |
| `restore-safely` | Bringing back a site, a file, a table, a post or an order without losing newer work |

## Getting started

Add Backvera from Claude's plugin directory, then sign in to Backvera when Claude asks.

## What you need

- A Backvera account, on any plan. Sign-in is OAuth in the browser, with no API key to create or paste.
- During sign-in you choose full access or view only. To take access away, open Backvera, go to Settings, then API & apps, and choose Disconnect.
- Some tools need features your Backvera plan includes, such as staging or known vulnerabilities.

## What is sent and where

Claude calls the Backvera MCP server with your sign-in. What it reads and changes there is the data of your Backvera account: sites, backups and what is in them, restores, staging sites, reports, notification settings, team members and the audit log. It acts as you, within the access you chose and your role in each workspace. Changes it makes are marked with its name in the audit log. The plugin sends nothing anywhere else.

## Confirmation

Claude is told to ask before anything that overwrites or deletes, gives someone access, or sends backups or reports somewhere new. A restore is prepared first and changes nothing until it is confirmed. With view only access Claude cannot change anything at all.

The plugin works only with sites kept in Backvera. It does not read other backup products.

## Examples

- "Which of my Backvera sites need attention?"
- "Why did last night's Backvera backup of example.com fail?"
- "Put yesterday's Backvera backup of example.com on staging."
- "Bring back the post 'Summer sale' on example.com from the last Backvera backup that has it."

## More

The documentation, support, privacy policy and source code are linked from the plugin's manifest.

MIT license.
