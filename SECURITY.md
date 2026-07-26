# Security Policy

## Security Updates

Security fixes are provided only for the latest release. Older releases are not maintained.

## Reporting a Vulnerability

Please do not open a public issue for sensitive security reports.

Report sensitive vulnerabilities by emailing the project maintainer:

- Email: hidenariyuda@gmail.com
- Repository: https://github.com/hideyuda/nonsleepcaplock
- Maintainer: https://github.com/hideyuda

For non-sensitive bugs or documentation issues, opening a public GitHub issue is fine.

Please include:

- A short summary of the issue.
- Steps to reproduce.
- The macOS version.
- Whether the issue affects install, uninstall, sudoers, the privileged helper, or runtime behavior.

## Security Model

NonSleepCapLock's menu bar app runs as the current user. It does not run as root.

NonSleepCapLock itself does not make network requests, collect telemetry, or require an account.

When "Prevent all-caps typing" is disabled, NonSleepCapLock does not request Input Monitoring or inspect keyboard events. When enabled, it requires Accessibility permission for a local active Core Graphics event filter. The filter removes only the Caps Lock modifier and suppresses the Caps Lock modifier-change event; it does not log, persist, or transmit event contents. If the filter is unavailable, NonSleepCapLock turns sleep prevention off and reports an error instead of acting on the physical switch.

System sleep settings require elevated privileges, so NonSleepCapLock installs a small root-owned native helper at:

```text
/Library/PrivilegedHelperTools/nonsleepcaplock-pmset
```

The sudoers rule only permits the current user to run:

```text
/Library/PrivilegedHelperTools/nonsleepcaplock-pmset on
/Library/PrivilegedHelperTools/nonsleepcaplock-pmset off
/Library/PrivilegedHelperTools/nonsleepcaplock-pmset display-sleep
```

The helper is a compiled executable. It does not invoke a shell or load shell startup files. It only accepts `on`, `off`, and `display-sleep`, and only executes `/usr/bin/pmset -a disablesleep` or `/usr/bin/pmset displaysleepnow`.

This fork is installed from source with `scripts/install.sh`, not from a signed package. That means:

- The app is **not signed with a Developer ID and is not notarized.** It is built locally and ad-hoc signed, so its authenticity rests on the source you built it from, not on an Apple-issued signature.
- The app bundle lives at `~/Applications/NonSleepCapLock.app` and the LaunchAgent at `~/Library/LaunchAgents/`, both **writable by the installing user.** Any code already running as that user can replace them, and the replacement runs at the next login. This grants no additional privilege — the sudoers rule names the helper, not the app, so a replaced app still cannot run anything as root beyond the three fixed helper commands. macOS also re-prompts for Accessibility permission when the binary's code hash changes.
- The helper itself is installed to a `root:wheel` directory as `root:wheel` mode `0755`, and the sudoers file as `root:wheel` mode `0440`, so neither can be modified without `sudo`.

Building the signed `/Applications` package described in `RELEASING.md` requires an Apple Developer ID that this fork does not have. Do not assume signature-based protections are in place.

The app process runs as the signed-in user. NonSleepCapLock verifies the actual `SleepDisabled` state after each change and every ten seconds afterward. If the helper cannot apply a sleep-state change, the actual state cannot be verified, or the setting drifts, NonSleepCapLock shows a red status indicator and retries instead of reporting the requested state as active.

The LaunchAgent restarts NonSleepCapLock after crashes. If the app is force-killed while crash recovery is disabled or unavailable, the last system sleep setting can remain active. Users can restore normal behavior with `sudo pmset -a disablesleep 0`.
