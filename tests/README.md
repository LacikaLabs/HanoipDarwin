# Tests

Tests are grouped by what they actually prove:

- **Host tests:** validate portable code and helper tools on the development machine.
- **Build tests:** confirm that a specified source revision compiles with a recorded toolchain.
- **Emulator tests:** validate only the emulated platform and devices provided by that emulator.
- **Physical-device tests:** validate behavior on the Motorola Moto G60 itself.

Never report a host or emulator result as proof of physical-device support. Every test record should include its command, environment, result, and relevant logs.
