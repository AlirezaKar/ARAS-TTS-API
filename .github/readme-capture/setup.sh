#!/usr/bin/env bash
set -euo pipefail
python -m pip install -r requirements.txt
python -m uvicorn app.main:app --host 127.0.0.1 --port 5004 >"$RUNNER_TEMP/preview-api.log" 2>&1 &
curl -fsS --retry 35 --retry-all-errors --retry-delay 1 http://127.0.0.1:5004/health >/dev/null
