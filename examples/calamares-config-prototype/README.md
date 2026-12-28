# Calamares configuration prototype

This bundle demonstrates the proposed page flow with Calamares' existing
modules. It is a UI and selection preview, **not an installer**.

## What it demonstrates

- One required desktop, terminal, and file-manager choice each.
- Multiple interest presets selected on one page, followed by an editable
  package tree on the next page.
- A hidden, immutable shared-essentials group.
- Language/location, keyboard, user setup, partitioning, summary, and finished
  pages in the intended order.

The preset chooser uses `packagechooser`'s `netinstall-select` method to check
matching groups in `netinstall`. Users can then edit the individual package
checkboxes in that tree. Stock modules do not move edited packages into a
separate "Custom" preset, nor do they provide the browser prototype's
apply/override behavior. A dedicated view module would be needed for that
exact interaction.

## Safety and integration status

`settings.conf` deliberately uses the `dummy` package backend and does not
execute partition, mount, user-creation, or bootloader jobs. Running the
preview cannot install packages or partition a disk. Do not replace the dummy
backend or ship this bundle as an installer until the missing integration is
implemented and tested.

The package names are candidates from the existing browser mockup and the
current Arch environment, not a verified distro package manifest. In
particular, the Gaming preset's `steam` package needs the multilib repository.
Replace this list with the distro's approved package/repository list before
enabling a real package-manager backend. No AUR recipes are included.

Before this can become an installer, the ISO team must provide or agree on:

- The live ISO's base-system installation method and target-root layout.
- A Limine install/configuration job; this checkout's upstream bootloader
  module does not install Limine.
- The ESP mount point, initramfs setup, and required base packages.
- Verified package names, enabled repositories, and desktop-specific rice.
- Network setup and a separate, reviewed first-login flow for any AUR choices.

For an ISO layout, place `settings.conf` at `/etc/calamares/settings.conf`,
the files in `modules/` at `/etc/calamares/modules/`, and
`branding/hackclub/` at `/etc/calamares/branding/hackclub/`. Keep the dummy
backend for UI testing; it only logs the selected packages.

See the repository's [TESTING.md](../../TESTING.md) for a safe VM smoke-test
procedure.

## Visual direction

The native Qt preview maps Hack Club's dark background/surface/text colors,
red actions, orange keyboard-focus treatment, rounded inputs, and active
navigation onto Calamares' existing Qt widgets. Hack Club's web components do
not apply to Qt widgets, and QSS cannot reproduce their shadow-DOM internals
or change Calamares' page layout. See
[design.hackclub.com/tokens](https://design.hackclub.com/tokens/) for the
source tokens.
The stylesheet requests Phantom Sans without bundling it; Qt uses its normal
font fallback if that family is not installed on the live image.
