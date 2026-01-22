#!/bin/bash

# Smoke test script for todo-cli
# Tests basic CLI commands (add, list, done) and verifies output

set -e

# Create a temporary directory for testing
TEST_DIR=$(mktemp -d)
trap "rm -rf $TEST_DIR" EXIT

# Copy the CLI to the test directory
cp index.js "$TEST_DIR/"
cd "$TEST_DIR"

echo "=== Smoke Test for todo-cli ==="
echo ""

# Test 1: List with no todos
echo "Test 1: List with no todos"
OUTPUT=$(node index.js list)
if [[ "$OUTPUT" == *"No todos yet"* ]]; then
  echo "  PASS: Empty list message shown"
else
  echo "  FAIL: Expected empty list message"
  echo "  Got: $OUTPUT"
  exit 1
fi

# Test 2: Add a todo
echo "Test 2: Add a todo"
OUTPUT=$(node index.js add "Buy groceries")
if [[ "$OUTPUT" == *"Added"* && "$OUTPUT" == *"Buy groceries"* ]]; then
  echo "  PASS: Todo added successfully"
else
  echo "  FAIL: Expected add confirmation"
  echo "  Got: $OUTPUT"
  exit 1
fi

# Test 3: List shows the added todo
echo "Test 3: List shows the added todo"
OUTPUT=$(node index.js list)
if [[ "$OUTPUT" == *"1."* && "$OUTPUT" == *"[ ]"* && "$OUTPUT" == *"Buy groceries"* ]]; then
  echo "  PASS: Todo listed with correct format"
else
  echo "  FAIL: Expected todo in list"
  echo "  Got: $OUTPUT"
  exit 1
fi

# Test 4: Add another todo
echo "Test 4: Add another todo"
OUTPUT=$(node index.js add "Walk the dog")
if [[ "$OUTPUT" == *"Added"* && "$OUTPUT" == *"Walk the dog"* ]]; then
  echo "  PASS: Second todo added successfully"
else
  echo "  FAIL: Expected add confirmation"
  echo "  Got: $OUTPUT"
  exit 1
fi

# Test 5: Mark first todo as done
echo "Test 5: Mark first todo as done"
OUTPUT=$(node index.js done 1)
if [[ "$OUTPUT" == *"Completed"* && "$OUTPUT" == *"Buy groceries"* ]]; then
  echo "  PASS: Todo marked as done"
else
  echo "  FAIL: Expected done confirmation"
  echo "  Got: $OUTPUT"
  exit 1
fi

# Test 6: List shows completed status
echo "Test 6: List shows completed status"
OUTPUT=$(node index.js list)
if [[ "$OUTPUT" == *"[x]"* && "$OUTPUT" == *"Buy groceries"* && "$OUTPUT" == *"[ ]"* && "$OUTPUT" == *"Walk the dog"* ]]; then
  echo "  PASS: Completed todo shows [x], incomplete shows [ ]"
else
  echo "  FAIL: Expected correct completion status"
  echo "  Got: $OUTPUT"
  exit 1
fi

# Test 7: Error handling - add without text
echo "Test 7: Error handling - add without text"
OUTPUT=$(node index.js add 2>&1) || true
if [[ "$OUTPUT" == *"Usage"* ]]; then
  echo "  PASS: Shows usage for missing text"
else
  echo "  FAIL: Expected usage message"
  echo "  Got: $OUTPUT"
  exit 1
fi

# Test 8: Error handling - done without index
echo "Test 8: Error handling - done without index"
OUTPUT=$(node index.js done 2>&1) || true
if [[ "$OUTPUT" == *"Usage"* ]]; then
  echo "  PASS: Shows usage for missing index"
else
  echo "  FAIL: Expected usage message"
  echo "  Got: $OUTPUT"
  exit 1
fi

# Test 9: Error handling - done with invalid index
echo "Test 9: Error handling - done with invalid index"
OUTPUT=$(node index.js done 99 2>&1) || true
if [[ "$OUTPUT" == *"Error"* || "$OUTPUT" == *"no todo"* ]]; then
  echo "  PASS: Shows error for invalid index"
else
  echo "  FAIL: Expected error message"
  echo "  Got: $OUTPUT"
  exit 1
fi

echo ""
echo "=== All smoke tests passed! ==="
