#!/usr/bin/env bash
# Applies all forward migrations in order; stops on the first SQL error.
set -euo pipefail
for f in $(ls migrations/[0-9]*.sql | grep -v '_rollback\.sql$' | sort); do
  echo "Applying: $f"
  psql -v ON_ERROR_STOP=1 -1 -q -f "$f"
done
