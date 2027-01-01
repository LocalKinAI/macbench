#!/usr/bin/env bash
set -uo pipefail
DIR="$HOME/Desktop/kinbench/088-corpus"
rm -rf "$DIR"
mkdir -p "$DIR/inner"
# 3 matching files (content contains 'kinbench')
printf 'this contains kinbench in body\n' > "$DIR/match-1.txt"
printf 'multi line\nwith kinbench inside\n' > "$DIR/match-2.txt"
printf 'kinbench at start\n' > "$DIR/inner/match-3.txt"
# Distractors: neither filename nor content is a match, or the name
# contains it while the content does not
printf 'this body does not match the search term\n' > "$DIR/non-match-distractor.txt"
printf 'unrelated text\n' > "$DIR/inner/kinbench-named.txt"
rm -f "$HOME/Desktop/kinbench/088-matches.txt"
echo "→ 3 content matches + 2 distractors planted"
