#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
python="${PYTHON:-python3}"

for skill in remove-ai-marks clean-user-facing-text; do
    if [[ ! -f ".agents/skills/$skill/SKILL.md" ]]; then
        "$python" install_skill.py --target codex-project --project-dir "$PWD" \
            --skill "$skill" --no-check-service
    fi
done

# The core HTTP service and standalone skill use the Python standard library.
# Install the repository's pinned tooling so functional tests can run offline.
if [[ ! -x .venv/bin/python ]]; then
    "$python" -m venv .venv
fi
.venv/bin/python -m pip install -r requirements-dev.txt

printf 'Setup complete. Start the loopback HTTP service with make serve.\n'
