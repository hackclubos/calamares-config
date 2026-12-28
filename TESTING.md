# Testing the Calamares configuration preview

This procedure is for an ISO-team **UI smoke test** in a disposable Linux VM.
It is not an end-to-end installation test.

## Safety boundary

Before launching, inspect
[`examples/calamares-config-prototype/settings.conf`](./examples/calamares-config-prototype/settings.conf):

- The `packages` module must still use the `dummy` backend.
- The `exec` phase must contain only the `packages` job.
- The `partition` page may be displayed, but no partitioning, mount, user,
  bootloader, or target-system job may be added to `exec`.

With that configuration, pressing Install runs the dummy package job, which
logs selections instead of installing them. Use a disposable VM snapshot
anyway, and do not attach a disk containing data you care about. Stop if any
of the safety checks above fail.

## What is needed

- A Linux x86_64 VM with a working graphical session; an ISO build is preferred
  for checking the module set that will actually ship.
- Calamares and the runtime plugins for the modules named in the preview:
  welcome, locale, keyboard, users, packagechooser, partition, netinstall,
  packages (including its dummy backend), summary, and finished.
- The repository available inside the VM, or the native preview copied into
  it with its `settings.conf`, `modules/`, and `branding/` directories intact.
- A disposable VM snapshot so the test can be discarded afterward.
- A throwaway virtual disk may be needed for the partition page to populate;
  never pass through a host or data-bearing disk.

No AUR setup, package download, real target disk, or environment file is
required for this dummy-backend UI test.

## Launch

From the repository root in the VM, use the same privileged GUI launcher the
ISO normally uses, passing the preview directory as Calamares' config path.
For a session where direct root GUI launch is supported:

```sh
sudo calamares --debug --config "$PWD/examples/calamares-config-prototype"
```

The `--config` value must be the directory containing the preview's
`settings.conf`. If Calamares cannot access the graphical session as root,
use the ISO's normal Calamares launcher with the same config path; do not
change the package backend to work around a display error.

## Checklist

1. Confirm the page order: Welcome, Locale, Keyboard, Users, Desktop,
   Partition, Terminal, File Manager, Presets, NetInstall packages, Summary,
   then Finished.
2. On desktop, terminal, and file-manager pages, verify a choice is required
   and that selecting a different option replaces the previous choice.
3. Select two or more interest presets. Verify their NetInstall groups are
   selected, shared essentials remain selected and unavailable for removal,
   and individual optional packages can be edited.
4. Review the summary for the chosen desktop and package selection.
5. Only after rechecking the safety boundary above, click Install once. Expect
   the dummy job to finish and Calamares to show Finished. Confirm that no
   packages were installed and no disk layout changed.

The stock modules do not automatically move manual package edits into a
separate "Custom" preset. Record that as a known limitation, not a test failure.

## Report back

Send the configuration owner:

- ISO build/commit identifier, Calamares version, and VM architecture.
- Pass/fail for each checklist item and any missing module/plugin names.
- Relevant sanitized debug-log excerpts and screenshots of UI issues.

Do not include passwords, SSH keys, or other credentials in screenshots or
logs.
