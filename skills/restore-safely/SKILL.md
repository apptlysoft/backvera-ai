---
name: restore-safely
description: Restore a WordPress site, file, database table, post or order from a Backvera backup without losing newer work. Use when a site kept in Backvera is broken or hacked, something on it was deleted, an update went wrong, or the user wants to go back to an earlier version. Do not use for backups made by another product.
---

# Restore safely

A restore overwrites. On a live site, everything newer than the backup (orders,
comments, edits) is lost in whatever part is restored. So restore as little as
solves the problem, and try it elsewhere first when you can.

## 1. Understand

Find the site with `search`; ask if several match. Then find out what is wrong,
when it was last right, and whether the site takes orders or other input all day
(`hasWoocommerce`, `hasEdd` or `hasSureCart` in `get_site`).

## 2. Pick the backup

`list_backups`, and take the newest finished one from before the problem. Check
that it holds what is needed: `browse_backup_files`, `list_backup_posts`,
`list_backup_orders` or `list_backup_tables`. For a hacked site, the break-in is
often older than its first visible sign, so prefer an earlier backup and say why.

## 3. Pick the smallest restore

| Problem | `scope` in `create_restore` |
|---|---|
| Deleted or changed posts | `entities` with `entity_kind: post` |
| Missing orders | `orders` |
| A broken plugin, theme or folder | `paths` |
| One damaged table | `tables` |
| The whole site is broken or hacked | `full` |

Going back to `full` on a shop loses every order since the backup. Say so with
the date, and look for a smaller restore first.

## 4. Try it on staging

For a `full` restore, unless the site is down and the user cannot wait: offer
`create_staging` with that backup, wait for `get_staging` to say it is ready, and
give the user the address to check. Staging is not on every plan. If it already
exists, `reload_staging` replaces it, so ask first.

Do not then push staging to live to finish the job: restore the same backup to
the live site, which has its own safety steps.

## 5. Restore

1. `create_restore`. Leave `safety_backup` on. Leave `delete_extras` off unless the
   user wants files that are not in the backup removed, as after a hack.
2. Tell the user in one short list: the site's address, the backup's date, what
   will be overwritten, and what newer work will be lost.
3. Wait for a clear yes to that. An earlier "please restore my site" is not it.
4. Check with `list_backups` that the safety backup finished. The restore goes
   ahead even if that backup fails, and then there is no way back: if it failed,
   say so and ask again.
5. `confirm_restore`, with the token from step 1.

If they say no, `cancel_restore`.

## 6. Check

Follow it with `get_restore`, at least 15 seconds apart. If it ends with errors,
look at `error_summary` and say plainly what did not come back. When done, ask the
user to open the site and check it, and tell them that the backup made just
before the restore is the way back.

After a hack, also say that a restore does not close the hole: update everything,
change passwords, and look at the site's Security tab in Backvera.
