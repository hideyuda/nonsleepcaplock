# Fork maintenance

NonSleepCapLock is a rebranded fork of [fuji-mak/Capsomnia](https://github.com/fuji-mak/Capsomnia) (MIT).
This file describes how the fork stays in sync with upstream.

## Remotes

| Remote     | URL                                          | Role                       |
| ---------- | -------------------------------------------- | -------------------------- |
| `origin`   | `git@github.com:hideyuda/nonsleepcaplock.git` | This fork — push here      |
| `upstream` | `git@github.com:fuji-mak/Capsomnia.git`      | Read-only source of changes |

If a fresh clone is missing `upstream`:

```sh
git remote add upstream git@github.com:fuji-mak/Capsomnia.git
```

## Syncing upstream

```sh
./scripts/sync-upstream.sh          # merges upstream/main, then re-applies the rebrand
./scripts/sync-upstream.sh develop  # merge a different upstream branch
git push origin main
```

The script refuses to run with a dirty working tree. On a clean merge it re-runs
`scripts/rebrand.sh` and commits the result. On conflicts it stops and prints the
manual steps — resolve conflicts in favour of upstream's *logic* and let the
rebrand script handle the *names*.

## What the rebrand replaces

`scripts/rebrand.sh` is idempotent and is the single place where fork identity lives:

- `Capsomnia` → `NonSleepCapLock`, `capsomnia` → `nonsleepcaplock`, `CAPSOMNIA` → `NONSLEEPCAPLOCK`
- `fuji-mak` → `hideyuda` (bundle id becomes `com.github.hideyuda.nonsleepcaplock`)
- `Taketo Fujimaki` → `hideyuda`
- `capsomnia.com` → `nonsleepcaplock.sakuraai.co`
- Apple Developer team `ZJZ8627852` → `TEAMID` placeholder
- Renames `Sources/Capsomnia`, `Sources/CapsomniaPmsetHelper`, `Tests/CapsomniaTests`,
  `resources/CapsomniaIcon.svg` to their `NonSleepCapLock` equivalents
- Removes the upstream author's Product Hunt badge, funding links, and traffic numbers
- Re-appends the credits section to each README from `scripts/credits/`

`LICENSE` and `scripts/credits/` are intentionally excluded from the rewrite: they
must keep naming the upstream author.

## Installing

This fork is built and installed from source, not from a signed `.pkg`:

```sh
./scripts/install.sh     # builds release, installs to ~/Applications, needs sudo
./scripts/uninstall.sh   # removes app, helper, sudoers rule, LaunchAgent
```

A locally built app never gets a quarantine attribute, so Gatekeeper does not
require a signature. Re-run `install.sh` after every `sync-upstream.sh` to pick
up upstream changes.

Note: the app is signed ad hoc, so macOS may drop the Accessibility permission
after a rebuild. Re-grant it in System Settings → Privacy & Security →
Accessibility if "Prevent all-caps typing" stops working.

## Not yet configured for this fork

- **Code signing / notarization.** Not set up — this fork is not distributed as a
  signed package. `scripts/build-pkg.sh` defaults to a `TEAMID` placeholder and
  will fail at `codesign` unless you pass `SKIP_SIGNING=true` (what CI does) or
  set `APP_SIGN_ID` / `PKG_SIGN_ID` to a real Developer ID. Distributing a `.pkg`
  would require an Apple Developer Program membership with both a Developer ID
  Application and a Developer ID Installer certificate.
- **Site hosting.** `docs/CNAME` and `wrangler.jsonc` point at
  `nonsleepcaplock.sakuraai.co`; DNS and the Cloudflare Worker route still need to
  be pointed at this repo's Pages deployment.
