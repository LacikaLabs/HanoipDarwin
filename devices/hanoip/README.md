# Motorola Moto G60 (hanoip)

Device-specific integration for the Motorola Moto G60.

| Property | Value |
|---|---|
| Codename | `hanoip` |
| Architecture | ARM64 |
| SoC | Qualcomm Snapdragon 732G |
| SoC family identifier | SM7150 |
| GPU | Adreno 618 |

Motorola's product specifications identify the Moto G60 as using the Snapdragon 732G. Public device specifications identify the chipset family as SM7150. Some local device properties previously observed during development may report a different platform string; verify the exact board, device tree, and boot properties before using a SoC identifier in kernel code.

This directory will contain only implementation that is specific to this device: platform configuration, hardware-description handling, initialization, and device test notes.

Do not mark a component supported until it has been built and tested on the actual device. Record the exact device build and test evidence for each result.
