#!/usr/bin/env bash
set -euo pipefail

INPUT="${1:-input.txt}"
DUPLICATES="${2:-duplicates.txt}"

echo "1. Lines containing manager"
sed -n '/manager/p' "$INPUT"

echo
echo "2. Replace manager with Manager in output"
sed -n 's/manager/Manager/p' "$INPUT"

echo
echo "3. Delete the first line in output"
sed '1d' "$INPUT"

echo
echo "4. Delete the second and third lines in output"
sed '2,3d' "$INPUT"

echo
echo "5. Print the third line"
sed -n '3p' "$INPUT"

echo
echo "6. Print the third, fourth, and fifth lines"
sed -n '3,5p' "$INPUT"

echo
echo "7. Add a line after the fifth line"
sed '5a vijay attender sales 15000' "$INPUT"

echo
echo "8. Add a line before the fourth line"
sed '4i venkatesh attender sales 15000' "$INPUT"

echo
echo "9. Replace attender with Attender only from lines 4 to 6"
sed '4,6s/attender/Attender/' "$INPUT"

echo
echo "10. Search for attender"
sed -n '/attender/p' "$INPUT"

echo
echo "11. Search for attender or director"
sed -n '/attender/p; /director/p' "$INPUT"

echo
echo "12. Duplicate lines"
uniq -d "$DUPLICATES"

echo
echo "13. Unique lines"
uniq -u "$DUPLICATES"

echo
echo "14. Remove adjacent duplicate lines"
uniq -i "$DUPLICATES"

echo
echo "15. Unique designations"
awk '{ print $2 }' "$INPUT" | sort | uniq

echo
echo "16. Unique departments"
awk '{ print $3 }' "$INPUT" | sort | uniq
