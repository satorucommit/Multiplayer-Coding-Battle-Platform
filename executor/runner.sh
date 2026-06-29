#!/bin/bash

# Secure code execution script
# Usage: ./runner.sh <language> <code_file> <problem_id>

LANGUAGE=$1
CODE_FILE=$2
PROBLEM_ID=$3
TIMEOUT=2

# Create temp directory for execution
TEMP_DIR=$(mktemp -d)
cd "$TEMP_DIR"

# Copy code file
cp "$CODE_FILE" ./code

# Execute based on language
case $LANGUAGE in
  python)
    timeout $TIMEOUT python3 ./code 2>&1
    EXIT_CODE=$?
    ;;
  
  javascript)
    timeout $TIMEOUT node ./code 2>&1
    EXIT_CODE=$?
    ;;
  
  cpp)
    g++ -o program ./code 2>&1
    if [ $? -eq 0 ]; then
      timeout $TIMEOUT ./program 2>&1
      EXIT_CODE=$?
    else
      EXIT_CODE=1
    fi
    ;;
  
  java)
    javac Code.java 2>&1
    if [ $? -eq 0 ]; then
      timeout $TIMEOUT java Code 2>&1
      EXIT_CODE=$?
    else
      EXIT_CODE=1
    fi
    ;;
  
  *)
    echo "Unsupported language: $LANGUAGE"
    EXIT_CODE=1
    ;;
esac

# Cleanup
cd /
rm -rf "$TEMP_DIR"

exit $EXIT_CODE
