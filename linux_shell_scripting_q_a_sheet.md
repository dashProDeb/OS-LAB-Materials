# **Linux & Shell Scripting** 

_Problem-Solving Assignment — Think Like a Sysadmin_ 

## **<u>Part A</u>** 

1. Open the manual page for cp. Find the option that copies a folder AND preserves the original file permissions, timestamps, and ownership exactly. Write the flag and explain in one sentence what "preserving" actually protects. 

**Answer:**
```bash
cp -a srcdir srccopy
```
* `cp -a` preserves permissions and timestamps (`cp -r` alone does NOT keep timestamps).

---

2. Open the manual page for ls. Find the option that shows file sizes in human-readable form (like 1.5K, 230M, 2G) instead of raw byte counts. Write the full command to list the contents of a folder called reports this way. 

**Answer:**
```bash
ls -lh reports
```

---

3. Open the manual page for find. Find the option that restricts a search to files modified within the last 2 days. 

**Answer:**
```bash
find . -type f -mtime -2
```
* *(Tweak: `-mtime +2` finds files older than 2 days.)*

---

4. Open the manual page for du (not covered in class at all). In one sentence, explain what du is used for, then write a command that shows the total disk space used by a folder called projects in human-readable form. 

**Answer:**
```bash
du -sh projects
```

---

5. Open the manual page for rm. Find the option that deletes files without ever asking for confirmation, even for protected files. Write it, and explain in your own words one situation where using this option could go badly wrong. 

**Answer:**
```bash
rm -f locked.txt
```
* `rm -f` deletes a protected (read-only) file without prompting.

---

## **<u>Part B</u>** 

6. You're setting up a new project called TaskManager. Inside it you need three folders: src, tests, and docs and inside src you also need a subfolder called utils. All of this needs to exist after ONE command. Write it. 

**Answer:**
```bash
mkdir -p TaskManager/{src/utils,tests,docs}
```

---

7. You have a file named report_draft.txt. Before editing it, you want an exact backup copy named report_draft_backup.txt sitting right next to it. Write the command. 

**Answer:**
```bash
cp report_draft.txt report_draft_backup.txt
```

---

8. Your current folder has a mix of .log and .txt files. Write a command that moves ONLY the .log files into a folder called archive (assume archive already exists). 

**Answer:**
```bash
mv *.log archive/
```
*(In `shell_lab.sh` from inside `mixed/`: `mv *.log ../archive/`)*

---

9. You want to know how many plain files sit directly inside a folder called uploads, without counting anything inside its subfolders. Describe your reasoning, then write the command(s) you'd use. 

**Answer:**
```bash
find uploads -maxdepth 1 -type f | wc -l
```
* *(Tweak: `find uploads -type f | wc -l` includes subfolders.)*

---

10. A teammate shows you this error: bash: ./deploy.sh: Permission denied. What is the most likely cause of this error, and what single command fixes it ? 

**Answer:**
```bash
chmod +x deploy.sh
```
* Cause: Missing execute permission (`Permission denied`).

---

11. You're about to write a script that should only continue running if a file called config.yaml exists in the current folder. What single-line condition would you put inside an if statement to test for this? 

**Answer:**
```bash
[ -f config.yaml ]
```

---

12. You need to merge three files part1.txt, part2.txt, and part3.txt into one new file called full_report.txt, keeping them in that exact order. Write the command. 

**Answer:**
```bash
cat part1.txt part2.txt part3.txt > full_report.txt
```

---

13. A senior developer wants a script called backup.sh to run using ./backup.sh instead of typing bash backup.sh every time. Name the TWO separate things that must both be true for this to work. 

**Answer:**
* Execute bit (`chmod +x`) AND shebang (`#!/bin/bash`).

---

## **<u>Part C</u>** 

14. Predict what this sequence of commands produces: 

```bash
mkdir -p project/data/raw
cd project
touch data/file1.csv
touch data/raw/file2.csv
find . -type f
```

**Answer:**
```text
./data/file1.csv
./data/raw/file2.csv
```

---

15. Predict exactly what cat data.txt will print, and explain why some of the text disappears: 

```bash
echo "Line1" > data.txt
echo "Line2" >> data.txt
echo "Line3" > data.txt
cat data.txt
```

**Answer:**
```text
Line3
```
* `>` overwrites the file.

---

### 16. Predict the output of this loop: 

```bash
for i in 1 2 3 4 5
do
  if [ $i -eq 3 ]; then
    continue
  fi
  echo "Value: $i"
done
```

**Answer:**
```text
Value: 1
Value: 2
Value: 4
Value: 5
```

---

### 17. Predict the complete output, including the final line: 

```bash
count=0
while [ $count -lt 3 ]
do
  echo "Iteration $count"
  count=$((count+1))
done
echo "Final count: $count"
```

**Answer:**
```text
Iteration 0
Iteration 1
Iteration 2
Final count: 3
```

---

## **<u>Part D</u>** 

**<mark>ls -l output -rwxr-x--- 1 sara staff 1200 Jul 20 09:15 deploy.sh</mark>** 

18. Looking at the ls -l output above: 

   - a) Who is allowed to execute deploy.sh? 

   - b) Can "others" read this file at all? 

   - c) Write the octal (numeric) equivalent of this permission set. 

**Answer:**
* `750 = -rwxr-x---`
* a) Owner (`sara`) and group (`staff`)
* b) No (`---`)
* c) `750`

---

19. A file's permissions are numerically (in octal) 640. Break this down: what exactly can the owner do, what can the group do, and what can others do? 

**Answer:**
* `640 = -rw-r-----` (owner: read & write, group: read only, others: no permissions)

---

20. A configuration file needs to be readable by everyone, writable only by its owner, and executable by no one. Write the chmod command using numbers, AND write an equivalent command using letters (u/g/o). 

**Answer:**
```bash
chmod 644 cfg_a.conf
chmod u=rw,g=r,o=r cfg_b.conf
```

---

21. A teammate accidentally ran chmod 706 file.txt. What permission does the group now have on this file, and why is that unusual compared to a typical permission setup? 

**Answer:**
* `706 = -rwx---rw-` (group has `---` / no permissions, while others have read & write `rw-`).

---

22. True or False, with a one-sentence explanation: running chmod 777 on a script makes it "safer" because now anyone can use it without permission errors. 

**Answer:**
* **False** — `777 = -rwxrwxrwx` (anyone can modify the script).

---

## **<u>Part E</u>** 

_<mark>You're monitoring a web server. There's a file called access.log where every line records a visitor's IP address and the page they requested, e.g.: 203.0.113.5 GET /login 404</mark>_ 

23. Write a pipeline that shows only the lines containing "404" (an error) AND counts how many such lines exist. 

**Answer:**
```bash
grep "404" access.log | wc -l
# or:
grep -c "404" access.log
```

---

24. You want to find lines mentioning "admin" but exclude any of those lines that also mention "test" (e.g. a testing bot). Describe your approach and write the pipeline (two grep commands piped together will do it). 

**Answer:**
```bash
grep "admin" access.log | grep -v "test"
```

---

25. Look up the uniq command (not covered in class) using man uniq. Write a pipeline that counts how many UNIQUE IP addresses appear in access.log. Think carefully about what uniq requires from its input to work correctly. 

**Answer:**
```bash
cut -d' ' -f1 access.log | sort | uniq | wc -l
# or:
awk '{print $1}' access.log | sort -u | wc -l
```
* Running `uniq` WITHOUT `sort` is wrong.

---

26. A coworker writes: cat access.log | grep "404" | wc -l and it works, but your manager says the cat is unnecessary. Rewrite the pipeline without cat, and explain in one sentence why grep can do that job alone. 

**Answer:**
```bash
grep "404" access.log | wc -l
```

---

## **<u>Part F</u>** 

27. Inside a folder called exams, files are scattered across several subfolders. Write a command that finds every .pdf file anywhere inside exams, no matter how deep it is nested. 

**Answer:**
```bash
find exams -type f -name "*.pdf"
```
* *(Tweak: `find exams -type f -iname "*.pdf"` finds `.PDF` too.)*

---

28. Using man find, find the option that filters results by file size. Extend your command from the previous question so it only shows .pdf files larger than 5 megabytes. 

**Answer:**
```bash
find exams -type f -name "*.pdf" -size +5M
```

---

29. You have a file scores.txt containing one number per line. Using man sort, write a command that sorts the numbers in ascending numerical order and saves the result into sorted_scores.txt. (Careful sorting numbers as plain text vs. as numbers is not the same thing. Which option handles that correctly?) 

**Answer:**
```bash
sort -n scores.txt > sorted_scores.txt
```
* *(Text `sort` is wrong for numbers; `-n` handles numerical sorting.)*

---

30. Now write a command that sorts the same file in descending order instead, saving to a different output file. 

**Answer:**
```bash
sort -nr scores.txt > sorted_desc.txt
```

---

31. You suspect notes.txt contains duplicate lines scattered throughout the file (not necessarily next to each other). Describe why running uniq notes.txt alone would NOT catch all the duplicates, and write a corrected command that would. 

**Answer:**
```bash
sort notes.txt | uniq
# or:
sort -u notes.txt
```
* `uniq` alone misses non-adjacent duplicates.

---

## **<u>Part G</u>** 

32. Write a short script that asks the user to enter a whole number, then tells them whether it is even or odd. (Think about which arithmetic operator tells you the remainder.) 

**Answer:**
```bash
#!/bin/bash
read -p "Enter a whole number: " num
if [ $((num % 2)) -eq 0 ]; then
    echo "$num is even"
else
    echo "$num is odd"
fi
```

---

33. Trace through this script by hand and write its exact output: 

```bash
n=7
if [ $n -gt 10 ]; then
  echo "Big"
elif [ $n -gt 5 ]; then
  echo "Medium"
else
  echo "Small"
fi
```

**Answer:**
```text
Medium
```

---

34. Write a for loop that prints only the even numbers between 1 and 10 (not all of them — just the even ones). 

**Answer:**
```bash
for i in {1..10}; do
    if [ $((i % 2)) -eq 0 ]; then echo $i; fi
done
```
*(Or using brace step:)*
```bash
for i in {2..10..2}; do echo $i; done
```

---

35. Trace through this script and write its exact final output: 

```bash
total=0
for i in 1 2 3 4 5
do
  total=$((total + i))
done
echo "Total: $total"
```

**Answer:**
```text
Total: 15
```

---

36. Write a case statement that checks a variable called day: if it equals "Saturday" or "Sunday", print "Weekend"; for any other value, print "Weekday". 

**Answer:**
```bash
case $day in
    Saturday|Sunday) echo "Weekend" ;;
    *) echo "Weekday" ;;
esac
```

---

## **<u>Part H — Script Logic: Arrays</u>** 

37. Given colors=("Red" "Green" "Blue" "Yellow"), write a line that prints the LAST element WITHOUT typing its position as a literal number like 3. (Hint: think about ${#colors[@]} or negative indexing.) 

**Answer:**
```bash
echo "${colors[-1]}"
# or:
echo "${colors[${#colors[@]}-1]}"
```

---

38. Trace through this script and write exactly what gets printed, line by line: 

```bash
nums=(4 8 15 16 23 42)
for n in "${nums[@]}"; do
  if [ $((n % 2)) -eq 0 ]; then
    echo "$n is even"
  fi
done
```

**Answer:**
```text
4 is even
8 is even
16 is even
42 is even
```

---

39. Write a short script that loops through nums=(3 7 2 9 4) and prints the LARGEST number in the array. 

**Answer:**
```bash
nums=(3 7 2 9 4)
max=${nums[0]}
for n in "${nums[@]}"; do
    if [ $n -gt $max ]; then max=$n; fi
done
echo "Largest: $max"
```

---

40. Given an array names=("Ayesha" "Bilal" "Chen"), write the lines needed to add "David" to the end of the array, then print the full updated array. 

**Answer:**
```bash
names=("Ayesha" "Bilal" "Chen")
names+=("David")
echo "${names[*]}"
```

---

## **<u>Part I</u>** 

_<mark>Each script below is supposed to work but contains exactly one bug. Identify the bug and rewrite the corrected line.</mark>_ 

41. This should print "Pass" for a score of 60 or above: 

```bash
score=75
if [ $score => 60 ]
then
    echo "Pass"
else
    echo "Fail"
fi
```

**Answer:**
* Bug: `=>` is not a valid operator in `[ ... ]`.
* Corrected line:
```bash
if [ $score -ge 60 ]
```

---

42. This should print Number 1, Number 2, Number 3: 

```bash
for i in 1 2 3
    echo "Number $i"
done
```

**Answer:**
* Bug: Missing `do`.
* Corrected:
```bash
for i in 1 2 3
do
    echo "Number $i"
done
```

---

43. This should count from 1 to 5: 

```bash
count=1
while [ $count -le 5 ]
echo $count
count=$((count+1))
done
```

**Answer:**
* Bug: Missing `do`.
* Corrected:
```bash
count=1
while [ $count -le 5 ]
do
    echo $count
    count=$((count+1))
done
```

---

## **<u>Part J</u>** 

d) Create a folder structure: Orion/ with subfolders src, tests, and logs — all in one command. 

**Answer:**
```bash
mkdir -p Orion/{src,tests,logs}
```

- e) Inside Orion/logs, create an empty file called deploy.log. 

**Answer:**
```bash
touch Orion/logs/deploy.log
```

> f) Set permissions on deploy.log so the owner can read and write, the group can only read, and others have no access at all. 

**Answer:**
```bash
chmod 640 Orion/logs/deploy.log
```

- <u>g)</u> Write a one-line script snippet that checks whether deploy.log exists before continuing 

**Answer:**
```bash
[ -f Orion/logs/deploy.log ] && echo exists
```

- h) Suppose deploy.log fills up with entries and some lines contain the word "FAILED". Write a pipeline that counts how many lines contain that word. 

**Answer:**
```bash
grep "FAILED" Orion/logs/deploy.log | wc -l
# or:
grep -c "FAILED" Orion/logs/deploy.log
```