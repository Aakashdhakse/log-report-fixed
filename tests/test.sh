#!/bin/bash
set -e

mkdir -p /logs/verifier

set +e
pytest /tests/test_outputs.py \
    --ctrf=/logs/verifier/ctrf.json
TEST_EXIT_CODE=$?
set -e

if [ $TEST_EXIT_CODE -eq 0 ]; then
    echo 1 > /logs/verifier/reward.txt
else
    echo 0 > /logs/verifier/reward.txt
fi

exit $TEST_EXIT_CODE