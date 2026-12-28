# calamares-config

config :D

## Calamares configuration prototypes

This local repository holds the Hack Club distro's Calamares configuration
work and UI prototypes. It is not a complete or deployable installer yet.

## Contents

- [`examples/calamares-config-prototype/`](./examples/calamares-config-prototype/)
  is the native Calamares module configuration preview.
- [`examples/software-chooser-prototype/`](./examples/software-chooser-prototype/)
  is an earlier browser-only interaction mockup.
- [`TESTING.md`](./TESTING.md) gives the ISO team a safe VM smoke-test procedure.

The native preview uses Calamares' dummy package backend and does not run
partitioning or target-system installation jobs. Keep it that way for UI
testing; do not ship it as an installer.
