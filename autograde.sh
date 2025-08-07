#!/bin/bash
# =========================================
# Linux Exam Auto-Grader for Termux
# Author: Instructor
# =========================================

# CONFIGURATION
EXAM_DIR="$HOME/linux_exam"
HISTORY_FILE="$HOME/.bash_history"
TOTAL_SCORE=0
MAX_SCORE=100

# Helper: Award points and print status
award_points() {
    local points=$1
    local message=$2
    TOTAL_SCORE=$((TOTAL_SCORE + points))
    echo "[+${points}] $message"
}

# Helper: Deduct points (optional, not used here)
deduct_points() {
    local points=$1
    local message=$2
    TOTAL_SCORE=$((TOTAL_SCORE - points))
    echo "[-${points}] $message"
}

# Ensure we are in the correct directory
if [ ! -d "$EXAM_DIR" ]; then
    echo "ERROR: Exam directory $EXAM_DIR not found."
    exit 1
fi
cd "$EXAM_DIR"

echo "=== Auto-Grading Linux Exam ==="
echo "Exam Directory: $EXAM_DIR"
echo "History File: $HISTORY_FILE"
echo "-------------------------------"

# PART A: Environment Setup & Basics
if grep -q "pkg update" "$HISTORY_FILE" && grep -q "pkg install coreutils" "$HISTORY_FILE"; then
    award_points 2 "Updated packages & installed coreutils"
fi

if [ -d "$EXAM_DIR" ]; then
    award_points 3 "Created linux_exam directory"
fi

if [ -f "info.txt" ] || [ -f "projects/notes/linux_notes.txt" ]; then
    award_points 2 "Created info.txt with content"
    if grep -q "Linux is powerful." "projects/notes/linux_notes.txt" 2>/dev/null; then
        award_points 1 "Correct content in linux_notes.txt"
    fi
fi

# Check word/line/char count
if [ -f "projects/notes/linux_notes.txt" ]; then
    output=$(wc projects/notes/linux_notes.txt)
    if echo "$output" | grep -q "1 3 19"; then
        award_points 3 "Word, line, and char count matches"
    fi
fi

# PART B: File & Directory Management
if [ -d "projects/scripts" ] && [ -d "projects/notes" ]; then
    award_points 4 "Created directory structure"
fi

if [ -f "projects/notes/linux_notes.txt" ]; then
    award_points 4 "Moved and renamed info.txt correctly"
fi

if [ -f "projects/scripts/readme.md" ]; then
    award_points 4 "Created readme.md in scripts folder"
fi

if realpath "projects/notes/linux_notes.txt" >/dev/null 2>&1; then
    award_points 4 "Used realpath to display full path"
fi

if [ -f "projects_backup.tar.gz" ]; then
    award_points 4 "Compressed projects/ directory"
fi

# PART C: Package Management & Networking
if grep -q "pkg install curl" "$HISTORY_FILE" && grep -q "pkg install htop" "$HISTORY_FILE"; then
    award_points 3 "Installed curl and htop"
fi

if [ -f "example.html" ]; then
    award_points 5 "Fetched HTML from example.com"
fi

if grep -qi "example" "example.html" 2>/dev/null; then
    award_points 4 "Grep found keyword 'example'"
fi

if grep -q "ping -c 4 google.com" "$HISTORY_FILE"; then
    award_points 4 "Pinged Google"
fi

if grep -Eq "ifconfig|ip a" "$HISTORY_FILE"; then
    award_points 4 "Checked IP address"
fi

# PART D: Shell Scripting
if [ -x "hello.sh" ]; then
    award_points 5 "hello.sh exists & is executable"
fi

if [ -x "check_dir.sh" ]; then
    award_points 5 "check_dir.sh exists & is executable"
fi

if [ -x "counter.sh" ]; then
    award_points 5 "counter.sh exists & is executable"
fi

if ls -l *.sh 2>/dev/null | grep -q "x"; then
    award_points 5 "Scripts made executable"
fi

if [ -f "output.log" ]; then
    award_points 5 "Ran check_dir.sh and saved output to log"
fi

# PART E: System Info & Permissions
if grep -q "whoami" "$HISTORY_FILE" && grep -q "hostname" "$HISTORY_FILE"; then
    award_points 3 "Checked current user & hostname"
fi

if grep -q "ps aux" "$HISTORY_FILE" && grep -q "grep" "$HISTORY_FILE"; then
    award_points 4 "Filtered running processes for sh/bash"
fi

if [ -f "projects/scripts/readme.md" ]; then
    perms=$(stat -c "%a" projects/scripts/readme.md 2>/dev/null)
    if [ "$perms" = "600" ]; then
        award_points 4 "Correct permissions (600) for readme.md"
    fi
fi

if grep -q "du -sh" "$HISTORY_FILE"; then
    award_points 4 "Checked disk usage"
fi

# PART F: Cleanup & Archiving
if [ -x "cleanup.sh" ]; then
    award_points 5 "cleanup.sh exists & is executable"
fi

if [ -f "scripts_archive.zip" ] || [ -f "scripts_archive.tar.gz" ]; then
    award_points 5 "Archived scripts"
fi

echo "-------------------------------"
echo "TOTAL SCORE: $TOTAL_SCORE / $MAX_SCORE"
echo "Grading complete!"
