#!/bin/bash
# =====================================================================
# brackets_demo.sh - when to use $var, ${var}, $(...), $((...)), {..}, (..), [ ]
# Run:  ./brackets_demo.sh Sara      (the name is optional)
# =====================================================================

# ---------------------------------------------------------------------
# 1. $var and ${var}   (variables)
# ---------------------------------------------------------------------
name="${1:-World}"        # ${1:-World} = use $1, or "World" if $1 is empty
echo "1) Hello $name"
echo "   Hello ${name}_Khan"   # braces mark where the variable name ENDS
# CAREFUL: "$name_Khan" would look for a variable called name_Khan (empty!)

# ---------------------------------------------------------------------
# 2. $(...)   (run a command, use its output)
# ---------------------------------------------------------------------
today=$(date +%F)
echo "2) Today is $today"
# CAREFUL: no spaces around = in an assignment.  today = $(date) is an error.
# $( ) is preferred over old backticks `date` because it can be nested.

# ---------------------------------------------------------------------
# 3. $((...))   (integer arithmetic only)
# ---------------------------------------------------------------------
a=10
b=3
echo "3) a+b=$((a + b))  a/b=$((a / b))  a%b=$((a % b))"
# CAREFUL: division drops decimals (10/3 = 3). Inside $(( )) you may
# write a and b without the $ sign.

# ---------------------------------------------------------------------
# 4. Arrays:  ( )  to create,  ${arr[...]}  to read
# ---------------------------------------------------------------------
fruits=("Apple" "Banana" "Mango")
fruits+=("Orange")
echo "4) first=${fruits[0]}  last=${fruits[-1]}  count=${#fruits[@]}"
for f in "${fruits[@]}"; do        # quotes keep each element intact
    echo "   fruit: $f"
done
# CAREFUL: $fruits alone gives ONLY the first element.
# CAREFUL: always quote "${fruits[@]}" or items with spaces get split.

# ---------------------------------------------------------------------
# 5. Brace expansion { }   (the shell generates words BEFORE the command runs)
# ---------------------------------------------------------------------
tmp=$(mktemp -d)                       # a safe throw-away folder
mkdir -p "$tmp"/{src,tests,logs}       # creates 3 folders in one go
echo "5) numbers: " {1..5}
echo "   files:   " file{A,B,C}.txt
# CAREFUL: no spaces inside {a,b,c}.  {a, b} does NOT expand.
# CAREFUL: {1..5} is brace expansion, it cannot contain a variable: {1..$n} fails.

# ---------------------------------------------------------------------
# 6. [ ] tests  (spaces are REQUIRED)
# ---------------------------------------------------------------------
if [ -d "$tmp/src" ] && [ "$a" -gt 5 ]; then
    echo "6) src folder exists and a is greater than 5"
fi
# CAREFUL: [ $a -gt 5 ] needs a space after [ and before ].
# CAREFUL: [$a -gt 5] is an error. Use -gt -lt -eq for numbers, = for text.
# CAREFUL: quote variables inside [ ]. If $x is empty, [ $x = "a" ] breaks.

# ---------------------------------------------------------------------
# 7. ( ) subshell   vs   { } group
# ---------------------------------------------------------------------
start=$(pwd)
( cd "$tmp" && echo "7) inside subshell I am in: $(basename "$tmp")" )
[ "$(pwd)" = "$start" ] && echo "   after the subshell I am still in my original folder"
{ echo "   group line 1"; echo "   group line 2"; }
# CAREFUL: ( ) runs in a COPY of the shell, so cd and variable changes vanish.
# CAREFUL: { } needs a space after { and a ; (or newline) before }.

# ---------------------------------------------------------------------
# 8. Safe delete: ${var:?}
# ---------------------------------------------------------------------
echo "8) cleaning up $tmp"
rm -rf "${tmp:?}"
# CAREFUL: if tmp were empty, "rm -rf $tmp/" becomes "rm -rf /".
# ${tmp:?} stops the script with an error when tmp is empty or unset.
