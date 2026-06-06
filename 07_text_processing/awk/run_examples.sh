#!/usr/bin/env bash
set -euo pipefail

INPUT="${1:-employee.txt}"

echo "1. Employee name and salary"
awk '{ print $1, $4 }' "$INPUT"

echo
echo "2. Lines containing manager"
awk '/manager/ { print }' "$INPUT"

echo
echo "3. Employees with salary >= 30000"
awk '{ if ($4 >= 30000) print $1, $4 }' "$INPUT"

echo
echo "4. Employees with salary >= 30000 with line number"
awk '{ if ($4 >= 30000) print NR, $1, $4 }' "$INPUT"

echo
echo "5. Count of employees with salary >= 30000"
awk '{ if ($4 >= 30000) count++ } END { print count }' "$INPUT"

echo
echo "6. First four letters of manager names"
awk '/manager/ { print substr($1, 1, 4) }' "$INPUT"

echo
echo "7. Manager names in uppercase"
awk '/manager/ { print toupper($1) }' "$INPUT"

echo
echo "8. Manager names in lowercase"
awk '/manager/ { print tolower($1) }' "$INPUT"

echo
echo "9. Manager names with first letter capitalized"
awk '/manager/ { print toupper(substr($1, 1, 1)) substr($1, 2) }' "$INPUT"

echo
echo "10. Number of lines"
awk 'END { print NR }' "$INPUT"

echo
echo "11. Number of fields in the last line"
awk 'BEGIN { FS = " " } END { print NF }' "$INPUT"

echo
echo "12. Managers with salary >= 30000"
awk '{ if ($4 >= 30000 && $2 == "manager") print $1, $2, $4 }' "$INPUT"

echo
echo "13. Non-managers with salary >= 30000"
awk '{ if ($4 >= 30000 && $2 != "manager") print $1, $2, $4 }' "$INPUT"

echo
echo "14. Employees with salary >= 30000 or designation manager"
awk '{ if ($4 >= 30000 || $2 == "manager") print $1, $2, $4 }' "$INPUT"

echo
echo "15. Salary after 10 percent increment for selected employees"
awk '{ if ($4 >= 30000 || $2 == "manager") print $1, $2, $4, $4 * 1.1 }' "$INPUT"
