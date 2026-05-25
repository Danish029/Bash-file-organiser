#!/bin/bash
# ============================================================
#  Test Script for Bash File Organizer
#  Creates dummy files and verifies organization logic
# ============================================================

TEST_DIR="/tmp/bash_organizer_test_$$"
SCRIPT="./file_organizer.sh"
PASS=0; FAIL=0

setup() {
    mkdir -p "$TEST_DIR"
    touch "$TEST_DIR/photo.jpg"
    touch "$TEST_DIR/report.pdf"
    touch "$TEST_DIR/song.mp3"
    touch "$TEST_DIR/archive.zip"
    touch "$TEST_DIR/script.sh"
    touch "$TEST_DIR/junk.tmp"
    touch "$TEST_DIR/backup.bak"
    echo "Test files created in $TEST_DIR"
}

assert_exists() {
    if [[ -e "$1" ]]; then
        echo "  [PASS] Found: $1"; ((PASS++))
    else
        echo "  [FAIL] Missing: $1"; ((FAIL++))
    fi
}

assert_not_exists() {
    if [[ ! -e "$1" ]]; then
        echo "  [PASS] Correctly absent: $1"; ((PASS++))
    else
        echo "  [FAIL] Should not exist: $1"; ((FAIL++))
    fi
}

run_tests() {
    echo ""; echo "=== Running Tests ==="
    source "$SCRIPT" 2>/dev/null

    organize_files "$TEST_DIR"
    assert_exists "$TEST_DIR/Images/photo.jpg"
    assert_exists "$TEST_DIR/Documents/report.pdf"
    assert_exists "$TEST_DIR/Music/song.mp3"
    assert_exists "$TEST_DIR/Archives/archive.zip"
    assert_exists "$TEST_DIR/Scripts/script.sh"

    clean_junk_files "$TEST_DIR"
    assert_not_exists "$TEST_DIR/junk.tmp"
    assert_not_exists "$TEST_DIR/backup.bak"
}

cleanup() {
    rm -rf "$TEST_DIR"
    echo "Cleaned up test directory."
}

setup
run_tests
cleanup

echo ""
echo "=== Test Results: $PASS passed, $FAIL failed ==="
[[ $FAIL -eq 0 ]] && exit 0 || exit 1
