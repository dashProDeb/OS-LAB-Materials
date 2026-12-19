# Shell Scripting Basics: Concepts in Hierarchical Order

Each level builds on the one before it. Learn them in this order. All programs at the end were tested with `bash`.

---

## 0. The map

```
Level 0  Writing and running a script
   │
Level 1  Variables and data types
   │
Level 2  Input and output (echo, read)
   │
Level 3  Arithmetic  $(( ))
   │
Level 4  Conditionals  (if / elif / else, case)
   │
Level 5  Loops  (for, while, until, break, continue)
   │
Level 6  Arrays
   │
Level 7  Functions
   │
Level 8  Arguments ($1 $@ $#) and exit status ($?)
   │
Level 9  Putting it together: programs (fibonacci, factorial, prime ...)
```

| Level | Needs from earlier levels |
|---|---|
| 4 Conditionals | variables, arithmetic |
| 5 Loops | variables, arithmetic, conditionals |
| 6 Arrays | variables, loops |
| 7 Functions | everything above |
| 9 Programs | combine levels 1 to 8 |

---

## Level 0: Writing and running a script

```bash
#!/bin/bash
# This is a comment
echo "Hello, Shell!"
```

Save it as `hello.sh`, then run it in either way:

```bash
bash hello.sh          # way 1: no permission needed
chmod +x hello.sh      # way 2: give execute permission once ...
./hello.sh             #        ... then run it directly
```

| Part | Meaning |
|---|---|
| `#!/bin/bash` | shebang: which interpreter runs the file (must be line 1) |
| `# text` | comment, ignored |
| `chmod +x` | needed to run with `./` (otherwise "Permission denied") |

---

## Level 1: Variables and data types

```bash
name="Sara"            # string
age=20                 # number (still stored as text, used as a number in $(( )))
country="Bangladesh"
echo "$name is $age years old and lives in $country"
```

Rules:

1. **No spaces around `=`**: `x=5` is right, `x = 5` is an error.
2. Read a variable with `$`: `$name` or `${name}`.
3. Use double quotes around text with spaces: `city="New York"`.
4. Variable names: letters, digits, `_`; cannot start with a digit.
5. Bash treats everything as text. It becomes a number only when used in arithmetic or with `-eq`, `-gt`, etc.

```bash
echo "Hello ${name}_Khan"     # braces mark where the name ends
readonly PI=3                 # constant (cannot be changed)
unset age                     # delete a variable
```

---

## Level 2: Input and output

```bash
echo "Plain text"
echo -e "Line1\nLine2"           # -e enables \n (new line) and \t (tab)
echo -n "No newline at the end"  # -n stays on the same line

read name                        # waits for the user to type
read -p "Enter your name: " name # shows a prompt, then reads
echo "Welcome, $name!"
```

Saving output to files:

```bash
echo "text" > out.txt       # overwrite
echo "more" >> out.txt      # append
```

Running a command and keeping its output:

```bash
today=$(date +%F)
echo "Today is $today"
```

---

## Level 3: Arithmetic

Use `$(( ))`. Integers only.

```bash
a=10
b=3
echo $((a + b))    # 13
echo $((a - b))    # 7
echo $((a * b))    # 30
echo $((a / b))    # 3     (decimals are dropped)
echo $((a % b))    # 1     (remainder)

count=$((count + 1))   # increase a counter
```

| Operator | Meaning |
|---|---|
| `+ - *` | add, subtract, multiply |
| `/` | integer division |
| `%` | remainder (used for even/odd, digits, divisibility) |

---

## Level 4: Conditionals

### 4.1 `if / elif / else`

```bash
read -p "Enter a number: " num
if [ $num -gt 0 ]; then
    echo "positive"
elif [ $num -lt 0 ]; then
    echo "negative"
else
    echo "zero"
fi
```

### 4.2 Test operators

| Numbers | Meaning | Text | Meaning |
|---|---|---|---|
| `-eq` | equal | `=` | equal |
| `-ne` | not equal | `!=` | not equal |
| `-gt` / `-ge` | greater / greater or equal | `-z "$s"` | string is empty |
| `-lt` / `-le` | less / less or equal | `-n "$s"` | string is not empty |

| File tests | Meaning |
|---|---|
| `-f name` | regular file exists |
| `-d name` | directory exists |
| `-e name` | anything exists |
| `-r` / `-w` / `-x` | readable / writable / executable |

Combine tests:

```bash
if [ $a -gt 0 ] && [ $a -lt 10 ]; then echo "between 1 and 9"; fi
if [ $a -lt 0 ] || [ $a -gt 100 ]; then echo "out of range"; fi
if [ ! -f data.txt ]; then echo "data.txt is missing"; fi
```

Common mistakes: spaces are required inside `[ ]`; do not forget `then` and `fi`; use `-gt` not `>` for numbers.

### 4.3 `case`

```bash
read -p "Enter a letter (a/b/c): " letter
case $letter in
    a) echo "You chose A" ;;
    b) echo "You chose B" ;;
    c) echo "You chose C" ;;
    *) echo "Invalid choice" ;;
esac
```

Several values in one branch: `Saturday|Sunday) echo "Weekend" ;;`

---

## Level 5: Loops

### 5.1 `for`

```bash
for i in 1 2 3 4 5
do
    echo "Number: $i"
done

for i in {1..10}; do echo $i; done        # range
for f in *.txt; do echo "File: $f"; done  # every .txt file
```

C-style loop (also works in bash):

```bash
for ((i = 1; i <= 5; i++)); do echo $i; done
```

### 5.2 `while` (runs while the condition is TRUE)

```bash
count=1
while [ $count -le 5 ]
do
    echo "Count = $count"
    count=$((count + 1))     # never forget this, or the loop never ends
done
```

### 5.3 `until` (runs until the condition becomes TRUE)

```bash
n=1
until [ $n -gt 5 ]
do
    echo "Number = $n"
    n=$((n + 1))
done
```

### 5.4 `break` and `continue`

```bash
for i in 1 2 3 4 5
do
    if [ $i -eq 3 ]; then continue; fi    # skip 3
    if [ $i -eq 5 ]; then break; fi       # stop the whole loop
    echo $i
done
# prints 1 2 4
```

| Loop | Use when |
|---|---|
| `for` | you know the list or range |
| `while` | repeat while something is true |
| `until` | repeat until something becomes true |

---

## Level 6: Arrays

```bash
fruits=("Apple" "Banana" "Mango" "Orange")

echo ${fruits[0]}         # Apple (index starts at 0)
echo ${fruits[-1]}        # Orange (last)
echo "${fruits[@]}"       # all elements
echo ${#fruits[@]}        # 4 (number of elements)

fruits+=("Pineapple")     # add to the end
fruits[1]="Strawberry"    # replace
unset fruits[2]           # remove

for fruit in "${fruits[@]}"
do
    echo "Fruit: $fruit"
done
```

Fill an array from a command:

```bash
files=($(find . -name "*.txt"))
```

---

## Level 7: Functions

```bash
greet() {
    echo "Hello, $1! Welcome."
}
greet "Shahil"
```

| Item | Meaning |
|---|---|
| `$1 $2 ...` | arguments given to the function |
| `local x=5` | variable that exists only inside the function |
| `return 0` | "success" (0 = true); `return 1` = "failure" |
| `echo` result + `$(func)` | the way to send a value back |

```bash
square() { echo $(($1 * $1)); }
result=$(square 6)
echo $result          # 36
```

Define a function **before** you call it.

---

## Level 8: Script arguments and exit status

Run as: `./args.sh apple "red cherry"`

| Symbol | Meaning |
|---|---|
| `$0` | script name |
| `$1 $2 ...` | first, second ... argument |
| `$#` | number of arguments |
| `$@` | all arguments (use `"$@"` in loops) |
| `$?` | exit status of the last command (`0` = success, anything else = failure) |

```bash
ls /home && echo "worked"
echo $?        # 0
ls /nowhere
echo $?        # non-zero (error)
```

---

## Level 9: Programs (easy to hard)

Each program uses only the levels above. Test inputs and outputs are shown.

### P1. Even or odd (Level 3 + 4)

```bash
#!/bin/bash
read -p "Enter a whole number: " num
if [ $((num % 2)) -eq 0 ]; then
    echo "$num is even"
else
    echo "$num is odd"
fi
```

### P2. Grade calculator (Level 4: if / elif)

```bash
#!/bin/bash
read -p "Enter marks (0-100): " marks
if [ $marks -ge 80 ]; then
    echo "Grade: A"
elif [ $marks -ge 60 ]; then
    echo "Grade: B"
elif [ $marks -ge 40 ]; then
    echo "Grade: C"
else
    echo "Grade: F"
fi
```

Input `72` gives `Grade: B`.

### P3. Simple calculator (Level 2 + 3 + 4: case)

```bash
#!/bin/bash
read -p "First number: " a
read -p "Operator (+ - * /): " op
read -p "Second number: " b
case $op in
    +) echo "Result: $((a + b))" ;;
    -) echo "Result: $((a - b))" ;;
    \*) echo "Result: $((a * b))" ;;
    /)
        if [ $b -eq 0 ]; then
            echo "Cannot divide by zero"
        else
            echo "Result: $((a / b))"
        fi
        ;;
    *) echo "Invalid operator" ;;
esac
```

`6 * 7` gives `Result: 42`. `6 / 0` gives `Cannot divide by zero`.

### P4. Multiplication table (Level 5: for)

```bash
#!/bin/bash
read -p "Table of which number? " n
for i in {1..10}
do
    echo "$n x $i = $((n * i))"
done
```

Input `7` gives `7 x 1 = 7`, `7 x 2 = 14`, ... up to `7 x 10 = 70`.

### P5. Fibonacci series (Level 3 + 5: while)

The series starts `0 1`, and each next number is the sum of the previous two.

```bash
#!/bin/bash
read -p "How many terms? " n
a=0
b=1
count=0
while [ $count -lt $n ]
do
    echo -n "$a "
    next=$((a + b))
    a=$b
    b=$next
    count=$((count + 1))
done
echo
```

Input `10` gives:
```
0 1 1 2 3 5 8 13 21 34
```

How it works (trace for the first steps):

| Step | `a` printed | `next = a + b` | new `a` | new `b` |
|---|---|---|---|---|
| 1 | 0 | 1 | 1 | 1 |
| 2 | 1 | 2 | 1 | 2 |
| 3 | 1 | 3 | 2 | 3 |
| 4 | 2 | 5 | 3 | 5 |

### P6. Factorial (Level 5: while)

```bash
#!/bin/bash
read -p "Enter a number: " n
fact=1
i=1
while [ $i -le $n ]
do
    fact=$((fact * i))
    i=$((i + 1))
done
echo "$n! = $fact"
```

Input `5` gives `5! = 120`.

Note: bash integers overflow for large `n` (around 21! and above), so use small numbers.

### P7. Prime number check (Level 4 + 5: while, break)

```bash
#!/bin/bash
read -p "Enter a number: " n
is_prime=1
if [ $n -lt 2 ]; then
    is_prime=0
fi
i=2
while [ $((i * i)) -le $n ]
do
    if [ $((n % i)) -eq 0 ]; then
        is_prime=0
        break
    fi
    i=$((i + 1))
done
if [ $is_prime -eq 1 ]; then
    echo "$n is prime"
else
    echo "$n is not prime"
fi
```

`29` gives `29 is prime`. `15` gives `15 is not prime`. `1` gives `1 is not prime`.

Idea: a number has no divisor up to its square root if it is prime, so the loop stops when `i * i > n`.

### P8. Sum and reverse of digits (Level 3 + 5)

```bash
#!/bin/bash
read -p "Enter a number: " n
sum=0
rev=0
while [ $n -gt 0 ]
do
    digit=$((n % 10))          # last digit
    sum=$((sum + digit))
    rev=$((rev * 10 + digit))
    n=$((n / 10))              # drop the last digit
done
echo "Sum of digits: $sum"
echo "Reversed: $rev"
```

Input `1234` gives `Sum of digits: 10` and `Reversed: 4321`.

### P9. Palindrome check (Level 2 + 4)

```bash
#!/bin/bash
read -p "Enter a word: " word
reversed=$(echo "$word" | rev)
if [ "$word" = "$reversed" ]; then
    echo "$word is a palindrome"
else
    echo "$word is not a palindrome"
fi
```

`level` gives `level is a palindrome`. `hello` gives `hello is not a palindrome`.

### P10. Largest, sum and average of an array (Level 6)

```bash
#!/bin/bash
nums=(12 45 7 89 23)
max=${nums[0]}
sum=0
for n in "${nums[@]}"
do
    sum=$((sum + n))
    if [ $n -gt $max ]; then
        max=$n
    fi
done
echo "Largest: $max"
echo "Sum: $sum"
echo "Average: $((sum / ${#nums[@]}))"
```

Output:
```
Largest: 89
Sum: 176
Average: 35
```
(The average is an integer because bash does integer division.)

### P11. Functions: fibonacci and even check (Level 7)

```bash
#!/bin/bash
fib() {
    local n=$1
    local a=0 b=1 i
    for ((i = 0; i < n; i++)); do
        echo -n "$a "
        local t=$((a + b))
        a=$b
        b=$t
    done
    echo
}

is_even() {
    if [ $(($1 % 2)) -eq 0 ]; then
        return 0
    else
        return 1
    fi
}

fib 8
if is_even 10; then echo "10 is even"; fi
if ! is_even 7; then echo "7 is odd"; fi
```

Output:
```
0 1 1 2 3 5 8 13
10 is even
7 is odd
```

### P12. Script arguments and exit status (Level 8)

```bash
#!/bin/bash
echo "Script name: $0"
echo "Number of arguments: $#"
echo "All arguments: $@"
for arg in "$@"
do
    echo "  -> $arg"
done
ls /nonexistent 2>/dev/null
echo "Exit status of last command: $?"
```

Run `./args.sh a "b c"`:
```
Script name: ./args.sh
Number of arguments: 2
All arguments: a b c
  -> a
  -> b c
Exit status of last command: 2
```

---

## Quick revision table

| Task | Syntax |
|---|---|
| Declare a variable | `x=5` |
| Read a variable | `$x` or `${x}` |
| Take input | `read -p "msg: " x` |
| Calculate | `$((a + b))` |
| Capture command output | `x=$(date)` |
| If | `if [ cond ]; then ... elif ... else ... fi` |
| Case | `case $x in a) ... ;; *) ... ;; esac` |
| For | `for i in 1 2 3; do ... done` |
| While | `while [ cond ]; do ... done` |
| Until | `until [ cond ]; do ... done` |
| Skip / stop loop | `continue` / `break` |
| Array | `arr=(a b c)`, `${arr[0]}`, `${arr[@]}`, `${#arr[@]}` |
| Function | `name() { ...; }` then `name arg` |
| Arguments | `$1 $2 $# $@ $0` |
| Last exit status | `$?` |

## Practice order suggestion

1. Re-type P1 to P4 without looking.
2. Trace P5 (fibonacci) by hand on paper for 6 terms.
3. Change P7 to print all primes from 1 to 30 (a loop around a loop).
4. Change P10 to find the smallest number instead of the largest.
5. Write your own: count vowels in a word, print a countdown from 10, sum of even numbers up to `n`.
