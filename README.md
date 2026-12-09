# HanoipDarwin

**A native Darwin/XNU porting project targeting the Motorola Moto G60 (hanoip).**

HanoipDarwin is an engineering project to adapt Apple's open-source Darwin/XNU kernel architecture to the Moto G60's ARM64 platform. The project is inspired by the practical, component-based development style of HakiOS.

> **Development status:** early bring-up. No successful boot on the Moto G60 has been demonstrated yet.

## Project goals

- Build and modify a genuine Apple XNU source baseline.
- Develop the platform-specific ARM64 integration needed by the Moto G60.
- Implement a suitable boot path and device initialization.
- Add hardware support incrementally, based on working code and tests.
- Bring up a compatible Darwin userspace if the kernel and platform work make that possible.

The long-term target is a Darwin 26.5-based environment. This is a goal, not a claim that the current source tree or device support is already compatible with that release. A Darwin/XNU boot alone would not constitute a complete Apple iOS installation; proprietary iOS components are outside this repository.

## Target device

| Property | Target |
|---|---|
| Device | Motorola Moto G60 |
| Device codename | `hanoip` |
| SoC | Qualcomm Snapdragon 732G (SM7150 family) |
| GPU | Qualcomm Adreno 618 |
| Architecture | ARM64 |
| Kernel family | Apple XNU / Darwin |
| Intended OS target | Darwin 26.5 |

Motorola identifies the Moto G60 as using the Snapdragon 732G. The SM7150 family identifier is reported by device specification sources; reconcile this with the exact board/device-tree identifiers before using it in low-level platform code.

## Repository layout

| Path | Purpose |
|---|---|
| `kernel/` | XNU source integration and project patches |
| `boot/` | Boot-chain and loader integration |
| `devices/hanoip/` | Moto G60 device-specific implementation |
| `drivers/` | Hardware driver work |
| `configs/hanoip/` | Device and build configuration |
| `scripts/` | Development helper scripts |
| `docs/` | Build and architecture notes |
| `tests/` | Host-side and device-side tests |

## First development steps

1. Preserve the existing AstraXNU worktree and identify its exact XNU revision.
2. Integrate that source baseline into this repository without losing Apple's license notices.
3. Reproduce a clean XNU build from the HanoipDarwin tree.
4. Add the first small, reviewable Hanoip-specific kernel change.
5. Test each change before attempting device boot.

## Host development

The initial helper checks for the basic host tools:

```sh
make check-host
```

See [docs/BUILDING.md](docs/BUILDING.md) before attempting a kernel build. The project does not yet provide a complete Moto G60 build or boot procedure.

## Project principles

- **Code first:** prioritize buildable changes and executable tests.
- **No false boot claims:** distinguish host builds, emulator tests, and physical-device results.
- **Preserve upstream licensing:** retain Apple copyright and APSL notices in XNU-derived files.
- **No proprietary firmware uploads:** do not commit Apple IPSW files, proprietary firmware, or device secrets.
- **Reproducibility:** record source revisions, toolchain versions, commands, and test results.

## Licensing

This repository does not yet declare a single project-wide license. XNU-derived files remain subject to the license terms and notices that accompany their upstream source. Do not assume that the repository's original files or third-party components share the same license. A project-wide licensing decision will be added after the source and contribution boundaries are established.

## Disclaimer

HanoipDarwin is an independent experimental project. It is not affiliated with or endorsed by Apple Inc. or Motorola Mobility LLC. Apple, iOS, Darwin, and XNU are trademarks or product names of their respective owners.
