#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
./tests/run-contactsource.sh
./tests/run-sipthread.sh
./tests/run-credentialstore.sh
./tests/run-dtmftone.sh
./tests/run-tls-identity.sh
./tests/run-shutdown-guard.sh
./tests/run-qml-syntax.sh
for script in tests/run-*.sh; do
    bash -n "$script"
done
python3 - <<'CHECK_PY'
import ast
from pathlib import Path

for script in Path("tests").glob("check-device-*.py"):
    ast.parse(script.read_text(encoding="utf-8"), filename=str(script))
CHECK_PY
