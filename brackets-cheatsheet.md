# Shell Cheat Sheet: `$`, `{ }`, `( )`, `(( ))`, `[ ]`

Quick rule: **look at what comes right after the `$` or around the bracket.** That tells you what it does.

---

## 1. The big picture (one table)

| Syntax | Name | Use it when you want to... | Example | Result |
|---|---|---|---|---|
| `$var` | variable | read a variable | `echo $name` | value of `name` |
| `${var}` | variable (braced) | end the name clearly, or use extras | `echo ${name}_x` | value + `_x` |
| `$1 $2 ...` | arguments | read script arguments | `./s.sh Ali` | `$1` = Ali |
| `$(cmd)` | command substitution | use a command's **output** as a value | `d=$(date +%F)` | `2026-12-19` |
| `$((expr))` | arithmetic | calculate with **integers** | `echo $((a + b))` | `13` |
| `${arr[i]}` | array element | read one array item | `${fruits[0]}` | `Apple` |
| `${arr[@]}` | whole array | loop over / print all items | `"${fruits[@]}"` | all items |
| `${#arr[@]}` | array length | count items | `${#fruits[@]}` | `4` |
| `${#var}` | string length | count characters | `${#name}` | `4` |
| `arr=( )` | array create | make an array | `arr=("a" "b")` | array of 2 |
| `{a,b,c}` | brace expansion | generate many words/names | `mkdir -p d/{x,y}` | `d/x`, `d/y` |
| `{1..5}` | range expansion | generate a number/letter sequence | `for i in {1..5}` | 1 2 3 4 5 |
| `[ ... ]` | test | compare / check files in `if`, `while` | `[ -f a.txt ]` | true/false |
| `(( ... ))` | arithmetic test | compare numbers with math style | `(( a > 5 ))` | true/false |
| `( cmds )` | subshell | run commands in an isolated copy | `(cd /tmp; ls)` | `cd` does not stick |
| `{ cmds; }` | group | group commands in the **current** shell | `{ echo a; echo b; }` | runs both |

---

## 2. Which one do I use? (decision guide)

| I want to... | Use | Not this |
|---|---|---|
| Print a variable | `"$name"` | `$name` unquoted if it may have spaces |
| Print variable followed by text | `"${name}_Khan"` | `"$name_Khan"` (looks for `name_Khan`) |
| Store a command's output | `x=$(date)` | `x=date` (stores the word "date") |
| Add / subtract / multiply numbers | `$((a + b))` | `$a + $b` (just text) |
| Compare numbers | `[ "$a" -gt 5 ]` | `[ $a > 5 ]` (`>` writes to a file!) |
| Compare text | `[ "$a" = "yes" ]` | `-eq` (numbers only) |
| Check a file exists | `[ -f file ]` | `[ file ]` |
| Check a folder exists | `[ -d dir ]` | `[ -f dir ]` |
| Loop over array items | `for x in "${arr[@]}"` | `for x in $arr` (first item only) |
| Make many folders in one command | `mkdir -p a/{b,c,d}` | `mkdir a/b a/c a/d` (works, but longer) |
| Run `cd` without moving the script | `( cd dir && cmd )` | `cd dir && cmd` (moves you for good) |
| Use a default when empty | `${1:-World}` | `$1` (empty if missing) |
| Stop if a variable is empty | `${DIR:?}` | `$DIR` before `rm -rf` |

---

## 3. Each one in detail

### `$var` and `${var}`
```bash
name="Sara"
echo "Hi $name"          # Hi Sara
echo "Hi ${name}_Khan"   # Hi Sara_Khan
echo "Hi $name_Khan"     # Hi   (empty, looks for a variable called name_Khan)
```
Use `${ }` whenever letters, digits or `_` follow the variable name.

Handy forms (all use `${ }`):

| Form | Meaning |
|---|---|
| `${var:-default}` | use `default` if `var` is empty or unset |
| `${var:?}` | stop with an error if `var` is empty or unset |
| `${#var}` | length of the string |

### `$(command)`: command substitution
```bash
today=$(date +%F)
count=$(ls | wc -l)
files=($(find . -name "*.txt"))     # result stored as an array
```
- Same as the old backticks `` `date` ``, but easier to read and can be nested.
- No spaces around `=`: `x=$(date)` is correct, `x = $(date)` is an error.

### `$(( ))`: arithmetic
```bash
a=10; b=3
echo $((a + b))     # 13
echo $((a / b))     # 3   (integers only, decimals are dropped)
echo $((a % b))     # 1   (remainder, used for even/odd checks)
count=$((count + 1))
```
- Inside `$(( ))` you can skip the `$` on variable names.
- Integers only. 10/3 is 3, not 3.33.

### Arrays: `( )` to create, `${ }` to read
```bash
fruits=("Apple" "Banana" "Mango")
echo ${fruits[0]}        # Apple
echo ${fruits[-1]}       # Mango (last)
echo "${fruits[@]}"      # all items
echo ${#fruits[@]}       # 3
fruits+=("Kiwi")         # add
fruits[1]="Grape"        # replace
unset fruits[0]          # remove
```
- `$fruits` alone gives only the first item.
- Always write `"${fruits[@]}"` with quotes in loops.

### `{ }`: brace expansion (the shell makes the words first)
```bash
mkdir -p Orion/{src,tests,logs}     # 3 folders
echo file{A,B,C}.txt                # fileA.txt fileB.txt fileC.txt
echo {1..5}                         # 1 2 3 4 5
for i in {10..20}; do echo $i; done
```
- No spaces inside: `{a, b}` does not expand.
- Ranges cannot use variables: `{1..$n}` fails.
- `{ }` here is different from `${ }`.

### `[ ]`: test
```bash
[ -f file.txt ]          # file exists
[ -d folder ]            # folder exists
[ "$a" -gt 5 ]           # number comparison
[ "$s" = "yes" ]         # text comparison
```
| Numbers | Meaning |
|---|---|
| `-eq` | equal |
| `-ne` | not equal |
| `-gt` / `-ge` | greater / greater or equal |
| `-lt` / `-le` | less / less or equal |

- Spaces are required: `[ $a -gt 5 ]` good, `[$a -gt 5]` error.
- Always put `then` (after `;` or on a new line) and finish with `fi`.
- `[ ]` is a command, which is why it needs spaces.

### `(( ))`: arithmetic test (math style)
```bash
if (( a > 5 )); then echo "big"; fi
(( count++ ))
```
Same job as `[ "$a" -gt 5 ]`, but you can use `>`, `<`, `==` safely. Integers only.

### `( )`: subshell vs `{ }`: group

| | `( cmds )` | `{ cmds; }` |
|---|---|---|
| Runs in | a **copy** of the shell | the **current** shell |
| `cd` / variable changes | lost afterwards | kept |
| Syntax detail | no special spacing | space after `{`, and `;` before `}` |

```bash
( cd /tmp && pwd )     # prints /tmp, you stay where you were
{ echo one; echo two; }
```

---

## 4. Quotes: the partner of `$`

| Quote | Effect | Example |
|---|---|---|
| `"..."` | `$var`, `$( )`, `$(( ))` still work; spaces are kept | `"Hi $name"` |
| `'...'` | everything is literal, nothing expands | `'Hi $name'` prints `Hi $name` |

Rule of thumb: **put double quotes around every `$var`** unless you specifically want word splitting.

---

## 5. Top mistakes checklist

1. `x = 5` (spaces around `=`). Write `x=5`.
2. `[$a -gt 5]` (no spaces). Write `[ "$a" -gt 5 ]`.
3. `$name_Khan` when you mean `${name}_Khan`.
4. `[ $a > 5 ]` writes to a file called `5`. Use `-gt` or `(( ))`.
5. `for x in $arr` reads one item. Use `"${arr[@]}"`.
6. `{a, b}` or `{1..$n}` does not expand.
7. `$(( 10 / 3 ))` is 3, integers only.
8. `rm -rf $DIR/` with empty `DIR` becomes `rm -rf /`. Use `"${DIR:?}"`.
9. `( cd dir )` does not move your script. Use `cd dir` (or `{ }`) if you want it to stick.
10. Forgetting `do` / `then` / `done` / `fi`.

---

## 6. Example script with careful notes

Save as `brackets_demo.sh`, then run:
```bash
chmod +x brackets_demo.sh
./brackets_demo.sh Sara      # name is optional
```

```bash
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
```

### Expected output (`./brackets_demo.sh Sara`)
```
1) Hello Sara
   Hello Sara_Khan
2) Today is <today's date>
3) a+b=13  a/b=3  a%b=1
4) first=Apple  last=Orange  count=4
   fruit: Apple
   fruit: Banana
   fruit: Mango
   fruit: Orange
5) numbers:  1 2 3 4 5
   files:    fileA.txt fileB.txt fileC.txt
6) src folder exists and a is greater than 5
7) inside subshell I am in: <random temp folder name>
   after the subshell I am still in my original folder
   group line 1
   group line 2
8) cleaning up /tmp/<random temp folder name>
```
