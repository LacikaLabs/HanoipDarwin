# Device drivers

Hardware support will be added here as individual, testable components.

Planned areas include interrupt-controller integration, timers, serial/debug output, storage, display, touch, power management, and other device interfaces as the platform bring-up progresses.

A driver is not considered implemented merely because a device node or placeholder exists. Each driver needs a defined interface, build integration, and a test appropriate to the hardware. Keep unsupported devices explicitly marked as unsupported.
