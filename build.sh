#!/bin/bash
# TinyDroid iOS 7 on S2 - Safe test on Codespaces, no phone needed
set -e
echo "=== Cloning xnu-i9100 ==="
git clone --branch i9100-source https://github.com/kernel86-64/xnu-i9100.git xnu || true
git clone --branch i9100 https://github.com/kernel86-64/uniloader.git uniloader || true
cd uniloader
echo "=== Building uniLoader + XNU for i9100 ==="
python3 scripts/build-i9100.py --xnu ../xnu --jobs 4
echo "=== Build done, outputs in out/ ==="
ls -lh out/
echo "=== Running QEMU checks (no phone) ==="
python3 ../xnu/port-tests/check_i9100.py --log /tmp/i9100-checks.log || echo "Checks finished - see /tmp/i9100-checks.log"
echo "DONE - Safe, phone not touched"
