#!/usr/bin/env bash
set -u

required_tools=(git make clang python3)
missing=0

echo "=== HanoipDarwin host environment ==="
echo "System: $(uname -srm)"

for tool in "${required_tools[@]}"; do
    if command -v "$tool" >/dev/null 2>&1; then
        printf '[OK]      %-8s %s\n' "$tool" "$(command -v "$tool")"
    else
        printf '[MISSING] %s\n' "$tool"
        missing=1
    fi
done

if command -v clang >/dev/null 2>&1; then
    clang --version | head -n 1
fi

if command -v make >/dev/null 2>&1; then
    make --version | head -n 1
fi

if [ "$missing" -ne 0 ]; then
    echo "Some basic tools are missing. See docs/BUILDING.md."
    exit 1
fi

echo "Basic host-tool check passed. This does not mean XNU has been built."
