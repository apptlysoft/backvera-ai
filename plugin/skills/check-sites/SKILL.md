---
name: check-sites
description: Review the user's Backvera sites and report what needs attention, most urgent first. Use when the user asks whether their Backvera backups are OK, which of their sites need attention, or wants a morning check or weekly review of the WordPress sites kept in Backvera. Do not use for other backup products or for general WordPress maintenance advice.
---

# Check sites

Find out which sites are at risk and say so briefly. Only look: change nothing
unless the user then asks for it.

1. Call `get_overview` on the Backvera server. If the user named a project or
   workspace, get its id from `list_projects` or `list_workspaces` and stay in it.
2. Call `list_sites` with status `needs_attention`, then `disconnected`, then
   `paused`. Go through every page: `total` says how many there are.
3. For each of those sites (at most 10; say so if there are more), call
   `list_backups` with a limit of 5. Note the last backup that finished and the
   error of any that failed since.
4. Call `list_sites` with status `vulnerable`, and `get_site_vulnerabilities` for
   each of those (at most 10, worst first). Then call it with status `security`.

Report in this order, leaving out empty groups:

1. **No recent backup**: nothing finished within twice the site's schedule. Give
   the date of the last good backup. These lose data if something breaks today.
2. **Failing**: the newest backup failed, but there is a recent good one. Give
   the reason in plain words.
3. **Disconnected**: Backvera cannot reach the site.
4. **Paused**: somebody turned backups off. List these, since they are easy to forget.
5. **Vulnerable**: name each package with its version, how serious it is and the
   version to update to. Link each vulnerability's own page and end with the
   notice that came with it. If no fix exists yet, say so.
6. **Flagged for security**: say how many, and that the details are on the site's
   Security tab in Backvera. They are not available here.

One line per site: name, what is wrong, what to do. If all is well, say that in
one sentence with the number of sites checked. End by offering the most useful
next step, such as looking into one failing site.
