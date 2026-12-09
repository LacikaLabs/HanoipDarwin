# Building

## Current state

The repository is being initialized. A complete HanoipDarwin XNU build integration is not committed yet. Do not treat the host-tool check as a kernel build.

## Host environment

The current development path is WSL2 with Ubuntu. The initial helper expects:

- Git
- GNU Make
- Clang/LLVM
- Python 3
- An ARM64-capable XNU build configuration and SDK/toolchain, to be established from the selected upstream XNU revision

Run:

```sh
make check-host
```

## Kernel build integration

Before adding a reproducible build target:

1. Record the exact XNU source revision and its upstream URL.
2. Preserve all upstream license and copyright notices.
3. Identify the supported build target, SDK, compiler, and required build tools from that revision's own build instructions.
4. Reproduce the upstream build without HanoipDarwin patches.
5. Add a scripted build target and record the exact command and output artifacts.

Do not invent an SDK, target name, or compiler combination. The build system must match the selected XNU revision.

## Build result reporting

Every reported build should include:

- XNU revision
- Host OS and architecture
- Compiler and version
- Exact build command
- Exit status
- Output artifact paths

A successful host build is not evidence of a successful Moto G60 boot.
