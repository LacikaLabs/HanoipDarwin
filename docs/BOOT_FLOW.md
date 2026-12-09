# Boot flow

This document tracks the intended integration boundaries. It is not a working boot implementation.

The eventual device path must account for:

1. The device's existing boot firmware and bootloader chain.
2. A supported handoff format and memory map.
3. ARM64 exception level and CPU initialization requirements.
4. Device-tree or equivalent hardware-description handoff.
5. XNU startup and platform-expert initialization.
6. Driver discovery and the transition to a usable kernel environment.
7. A compatible Darwin userspace.

Each stage needs an implementation and a test result before the next stage is considered complete. No boot stage is currently claimed as working on the Moto G60.
