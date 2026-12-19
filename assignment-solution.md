## Part A

### Q1

**Question:** Open the manual page for `cp`. Find the option that copies a folder AND preserves the original file permissions, timestamps, and ownership exactly. Write the flag and explain in one sentence what "preserving" actually protects.

**Solution:**

```bash
cp -a source dest
```

Preserving keeps the permissions, timestamps, and ownership identical, so the copy behaves exactly like the original.

\---

### Q2

**Question:** Open the manual page for `ls`. Find the option that shows file sizes in human-readable form (like 1.5K, 230M, 2G) instead of raw byte counts. Write the full command to list the contents of a folder called `reports` this way.

**Solution:**

```bash
ls -lh reports
```

\---

### Q3

**Question:** Open the manual page for `find`. Find the option that restricts a search to files modified within the last 2 days.

**Solution:**

```bash
find . -mtime -2
```

\---

### Q4

**Question:** Open the manual page for `du` (not covered in class at all). In one sentence, explain what `du` is used for, then write a command that shows the total disk space used by a folder called `projects` in human-readable form.

**Solution:**
`du` reports the disk space used by files and folders.

```bash
du -sh projects
```

\---

### Q5

**Question:** Open the manual page for `rm`. Find the option that deletes files without ever asking for confirmation, even for protected files. Write it, and explain in your own words one situation where using this option could go badly wrong.

**Solution:**

```bash
rm -f file
```

Bad situation: in a script, `rm -rf $DIR/` with `$DIR` empty becomes `rm -rf /`, which deletes the whole system with no warning.

\---

## Part B

### Q6

**Question:** You're setting up a new project called TaskManager. Inside it you need three folders: `src`, `tests`, and `docs` and inside `src` you also need a subfolder called `utils`. All of this needs to exist after ONE command. Write it.

**Solution:**

```bash
mkdir -p TaskManager/{src/utils,tests,docs}
```

\---

### Q7

**Question:** You have a file named `report\_draft.txt`. Before editing it, you want an exact backup copy named `report\_draft\_backup.txt` sitting right next to it. Write the command.

**Solution:**

```bash
cp report\_draft.txt report\_draft\_backup.txt
```

\---

### Q8

**Question:** Your current folder has a mix of `.log` and `.txt` files. Write a command that moves ONLY the `.log` files into a folder called `archive` (assume `archive` already exists).

**Solution:**

```bash
mv \*.log archive/
```

\---

### Q9

**Question:** You want to know how many plain files sit directly inside a folder called `uploads`, without counting anything inside its subfolders. Describe your reasoning, then write the command(s) you'd use.

**Solution:**
Reasoning: only plain files count, so use `-type f`. Subfolders must be ignored, so limit the depth to 1 with `-maxdepth 1`. Then count the output lines with `wc -l`.

```bash
find uploads -maxdepth 1 -type f | wc -l
```

\---

### Q10

**Question:** A teammate shows you this error: `bash: ./deploy.sh: Permission denied`. What is the most likely cause of this error, and what single command fixes it?

**Solution:**
Cause: the file does not have execute permission.

```bash
chmod +x deploy.sh
```

\---

### Q11

**Question:** You're about to write a script that should only continue running if a file called `config.yaml` exists in the current folder. What single-line condition would you put inside an `if` statement to test for this?

**Solution:**

```bash
if \[ -f config.yaml ]; then
```

\---

### Q12

**Question:** You need to merge three files `part1.txt`, `part2.txt`, and `part3.txt` into one new file called `full\_report.txt`, keeping them in that exact order. Write the command.

**Solution:**

```bash
cat part1.txt part2.txt part3.txt > full\_report.txt
```

\---

### Q13

**Question:** A senior developer wants a script called `backup.sh` to run using `./backup.sh` instead of typing `bash backup.sh` every time. Name the TWO separate things that must both be true for this to work.

**Solution:**

1. The file has execute permission (`chmod +x backup.sh`).
2. The first line is a shebang (`#!/bin/bash`).

\---

## Part C

### Q14

**Question:** Predict what this sequence of commands produces:

```bash
mkdir -p project/data/raw
cd project
touch data/file1.csv
touch data/raw/file2.csv
find . -type f
```

**Solution:**

```
./data/file1.csv
./data/raw/file2.csv
```

\---

### Q15

**Question:** Predict exactly what `cat data.txt` will print, and explain why some of the text disappears:

```bash
echo "Line1" > data.txt
echo "Line2" >> data.txt
echo "Line3" > data.txt
cat data.txt
```

**Solution:**

```
Line3
```

The third command uses `>`, which overwrites the whole file, so Line1 and Line2 are erased.

\---

### Q16

**Question:** Predict the output of this loop:

```bash
for i in 1 2 3 4 5
do
   if \[ $i -eq 3 ]; then
      continue
   fi
   echo "Value: $i"
done
```

**Solution:**

```
Value: 1
Value: 2
Value: 4
Value: 5
```

\---

### Q17

**Question:** Predict the complete output, including the final line:

```bash
count=0
while \[ $count -lt 3 ]
do
   echo "Iteration $count"
   count=$((count+1))
done
echo "Final count: $count"
```

**Solution:**

```
Iteration 0
Iteration 1
Iteration 2
Final count: 3
```

\---

## Part D

`ls -l` output:

```
-rwxr-x--- 1 sara staff 1200 Jul 20 09:15 deploy.sh
```

### Q18

**Question:** Looking at the `ls -l` output above:

* a) Who is allowed to execute `deploy.sh`?
* b) Can "others" read this file at all?
* c) Write the octal (numeric) equivalent of this permission set.

**Solution:**

* a) The owner (sara) and members of the group (staff).
* b) No.
* c) `750`

\---

### Q19

**Question:** A file's permissions are numerically (in octal) 640. Break this down: what exactly can the owner do, what can the group do, and what can others do?

**Solution:**

* Owner (6): read and write
* Group (4): read only
* Others (0): nothing

\---

### Q20

**Question:** A configuration file needs to be readable by everyone, writable only by its owner, and executable by no one. Write the `chmod` command using numbers, AND write an equivalent command using letters (u/g/o).

**Solution:**

```bash
chmod 644 config.conf
chmod u=rw,g=r,o=r config.conf
```

\---

### Q21

**Question:** A teammate accidentally ran `chmod 706 file.txt`. What permission does the group now have on this file, and why is that unusual compared to a typical permission setup?

**Solution:**
The group has no permissions (`---`). It is unusual because others get `rw-`, so the group is less permissive than everyone else.

\---

### Q22

**Question:** True or False, with a one-sentence explanation: running `chmod 777` on a script makes it "safer" because now anyone can use it without permission errors.

**Solution:**
False. `chmod 777` lets anyone read, modify, and run the script, which is a security risk.

\---

## Part E

You're monitoring a web server. There's a file called `access.log` where every line records a visitor's IP address and the page they requested, e.g.: `203.0.113.5 GET /login 404`

### Q23

**Question:** Write a pipeline that shows only the lines containing "404" (an error) AND counts how many such lines exist.

**Solution:**

```bash
grep "404" access.log | wc -l
```

\---

### Q24

**Question:** You want to find lines mentioning "admin" but exclude any of those lines that also mention "test" (e.g. a testing bot). Describe your approach and write the pipeline (two `grep` commands piped together will do it).

**Solution:**
Approach: the first `grep` keeps the lines with "admin", the second `grep -v` removes the lines containing "test".

```bash
grep "admin" access.log | grep -v "test"
```

\---

### Q25

**Question:** Look up the `uniq` command (not covered in class) using `man uniq`. Write a pipeline that counts how many UNIQUE IP addresses appear in `access.log`. Think carefully about what `uniq` requires from its input to work correctly.

**Solution:**
`uniq` only removes adjacent duplicates, so the input must be sorted first.

```bash
cut -d' ' -f1 access.log | sort | uniq | wc -l
```

\---

### Q26

**Question:** A coworker writes: `cat access.log | grep "404" | wc -l` and it works, but your manager says the `cat` is unnecessary. Rewrite the pipeline without `cat`, and explain in one sentence why `grep` can do that job alone.

**Solution:**

```bash
grep "404" access.log | wc -l
```

`grep` accepts a filename and reads the file itself, so `cat` is an extra step.

\---

## Part F

### Q27

**Question:** Inside a folder called `exams`, files are scattered across several subfolders. Write a command that finds every `.pdf` file anywhere inside `exams`, no matter how deep it is nested.

**Solution:**

```bash
find exams -type f -name "\*.pdf"
```

\---

### Q28

**Question:** Using `man find`, find the option that filters results by file size. Extend your command from the previous question so it only shows `.pdf` files larger than 5 megabytes.

**Solution:**

```bash
find exams -type f -name "\*.pdf" -size +5M
```

\---

### Q29

**Question:** You have a file `scores.txt` containing one number per line. Using `man sort`, write a command that sorts the numbers in ascending numerical order and saves the result into `sorted\_scores.txt`. (Careful: sorting numbers as plain text vs. as numbers is not the same thing. Which option handles that correctly?)

**Solution:**

```bash
sort -n scores.txt > sorted\_scores.txt
```

\---

### Q30

**Question:** Now write a command that sorts the same file in descending order instead, saving to a different output file.

**Solution:**

```bash
sort -nr scores.txt > sorted\_desc.txt
```

\---

### Q31

**Question:** You suspect `notes.txt` contains duplicate lines scattered throughout the file (not necessarily next to each other). Describe why running `uniq notes.txt` alone would NOT catch all the duplicates, and write a corrected command that would.

**Solution:**
`uniq` only removes duplicate lines that are next to each other, so the file must be sorted first.

```bash
sort notes.txt | uniq
```

\---

## Part G

### Q32

**Question:** Write a short script that asks the user to enter a whole number, then tells them whether it is even or odd. (Think about which arithmetic operator tells you the remainder.)

**Solution:**

```bash
#!/bin/bash
read -p "Enter a whole number: " num
if \[ $((num % 2)) -eq 0 ]; then
    echo "$num is even"
else
    echo "$num is odd"
fi
```

\---

### Q33

**Question:** Trace through this script by hand and write its exact output:

```bash
n=7
if \[ $n -gt 10 ]; then
   echo "Big"
elif \[ $n -gt 5 ]; then
   echo "Medium"
else
   echo "Small"
fi
```

**Solution:**

```
Medium
```

\---

### Q34

**Question:** Write a `for` loop that prints only the even numbers between 1 and 10 (not all of them, just the even ones).

**Solution:**

```bash
for i in {1..10}; do
    if \[ $((i % 2)) -eq 0 ]; then
        echo $i
    fi
done
```

\---

### Q35

**Question:** Trace through this script and write its exact final output:

```bash
total=0
for i in 1 2 3 4 5
do
   total=$((total + i))
done
echo "Total: $total"
```

**Solution:**

```
Total: 15
```

\---

### Q36

**Question:** Write a `case` statement that checks a variable called `day`: if it equals "Saturday" or "Sunday", print "Weekend"; for any other value, print "Weekday".

**Solution:**

```bash
case $day in
    Saturday|Sunday) echo "Weekend" ;;
    \*) echo "Weekday" ;;
esac
```

\---

## Part H: Script Logic: Arrays

### Q37

**Question:** Given `colors=("Red" "Green" "Blue" "Yellow")`, write a line that prints the LAST element WITHOUT typing its position as a literal number like 3. (Hint: think about `${#colors\[@]}` or negative indexing.)

**Solution:**

```bash
echo "${colors\[-1]}"
```

or

```bash
echo "${colors\[${#colors\[@]}-1]}"
```

\---

### Q38

**Question:** Trace through this script and write exactly what gets printed, line by line:

```bash
nums=(4 8 15 16 23 42)
for n in "${nums\[@]}"; do
  if \[ $((n % 2)) -eq 0 ]; then
     echo "$n is even"
  fi
done
```

**Solution:**

```
4 is even
8 is even
16 is even
42 is even
```

\---

### Q39

**Question:** Write a short script that loops through `nums=(3 7 2 9 4)` and prints the LARGEST number in the array.

**Solution:**

```bash
nums=(3 7 2 9 4)
max=${nums\[0]}
for n in "${nums\[@]}"; do
    if \[ $n -gt $max ]; then
        max=$n
    fi
done
echo "Largest: $max"
```

\---

### Q40

**Question:** Given an array `names=("Ayesha" "Bilal" "Chen")`, write the lines needed to add "David" to the end of the array, then print the full updated array.

**Solution:**

```bash
names+=("David")
echo "${names\[@]}"
```

Output:

```
Ayesha Bilal Chen David
```

\---

## Part I

Each script below is supposed to work but contains exactly one bug. Identify the bug and rewrite the corrected line.

### Q41

**Question:** This should print "Pass" for a score of 60 or above:

```bash
score=75
if \[ $score => 60 ]
then
     echo "Pass"
else
     echo "Fail"
fi
```

**Solution:**
Bug: `=>` is not a valid operator.

```bash
if \[ $score -ge 60 ]
```

\---

### Q42

**Question:** This should print Number 1, Number 2, Number 3:

```bash
for i in 1 2 3
     echo "Number $i"
done
```

**Solution:**
Bug: missing `do`.

```bash
for i in 1 2 3
do
    echo "Number $i"
done
```

\---

### Q43

**Question:** This should count from 1 to 5:

```bash
count=1
while \[ $count -le 5 ]
echo $count
count=$((count+1))
done
```

**Solution:**
Bug: missing `do`.

```bash
while \[ $count -le 5 ]
do
    echo $count
    count=$((count+1))
done
```

\---

## Part J

### d)

**Question:** Create a folder structure: `Orion/` with subfolders `src`, `tests`, and `logs`, all in one command.

**Solution:**

```bash
mkdir -p Orion/{src,tests,logs}
```

\---

### e)

**Question:** Inside `Orion/logs`, create an empty file called `deploy.log`.

**Solution:**

```bash
touch Orion/logs/deploy.log
```

\---

### f)

**Question:** Set permissions on `deploy.log` so the owner can read and write, the group can only read, and others have no access at all.

**Solution:**

```bash
chmod 640 Orion/logs/deploy.log
```

\---

### g)

**Question:** Write a one-line script snippet that checks whether `deploy.log` exists before continuing.

**Solution:**

```bash
\[ -f Orion/logs/deploy.log ] \&\& echo "exists"
```

\---

### h)

**Question:** Suppose `deploy.log` fills up with entries and some lines contain the word "FAILED". Write a pipeline that counts how many lines contain that word.

**Solution:**

```bash
grep "FAILED" Orion/logs/deploy.log | wc -l
```

