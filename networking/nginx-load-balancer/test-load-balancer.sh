#!/bin/bash
set -euo pipefail

seq 1 30 | xargs -P 10 -I {} \
    curl -fsS --max-time 5 http://localhost:8080 \
    | sort | uniq -c
