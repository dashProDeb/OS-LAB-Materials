# Linux & Shell Scripting — 50+ MCQ Bank & Practice Set

**Scope:** Covers all topics from *Assignment 1 (Parts A–J)* plus bonus topics not in the original PDF (**Environment Variables & `export`**, **Quoting & Expansion**, **Exit Status & Logical Operators**).

---

## Section 1: Core Commands & Manual Pages (Part A)

### Q1. Copying Directories with Preserved Metadata (`cp`)
Which `cp` option copies a folder recursively while preserving original permissions, timestamps, and ownership?
* A) `-r`
* B) `-a`
* C) `-f`
* D) `-i`

**Correct Answer:** **B**
* *Why A is incorrect:* `-r` copies recursively but does not guarantee preserving ownership, timestamps, or special attributes.
* *Why C is incorrect:* `-f` forces overwriting existing files rather than archiving metadata.
* *Why D is incorrect:* `-i` prompts before overwriting and does not preserve metadata.

### Q2. Human-Readable Sizes (`ls`)
Which command lists the contents of `reports` with sizes formatted as `1.5K`, `230M`, or `2G`?
* A) `ls -s reports`
* B) `ls -lh reports`
* C) `ls -la reports`
* D) `ls -R reports`

**Correct Answer:** **B**
* *Why A is incorrect:* `-s` prints allocated block counts rather than human-readable byte units.
* *Why C is incorrect:* `-a` reveals hidden files without enabling human-readable size formatting.
* *Why D is incorrect:* `-R` lists subdirectories recursively without changing size units.

### Q3. Files Modified Within the Last 2 Days (`find`)
Which `find` option restricts results to files modified within the last 2 days?
* A) `-mtime +2`
* B) `-mtime -2`
* C) `-atime 2`
* D) `-newer 2`

**Correct Answer:** **B**
* *Why A is incorrect:* `-mtime +2` matches files modified *more* than 2 days ago.
* *Why C is incorrect:* `-atime 2` checks access time exactly 2 days ago, not modification time within 2 days.
* *Why D is incorrect:* `-newer` requires a reference file path rather than a numeric day count.

### Q4. Total Disk Usage of a Directory (`du`)
Which command displays the total disk space used by the `projects` directory in human-readable form?
* A) `du -sh projects`
* B) `df -h projects`
* C) `du -a projects`
* D) `ls -sh projects`

**Correct Answer:** **A**
* *Why B is incorrect:* `df` reports filesystem-level free/used space rather than a single folder's summed total.
* *Why C is incorrect:* `-a` lists every individual file and lacks `-h` human-readable scaling.
* *Why D is incorrect:* `ls -sh` does not recursively sum the size of everything inside `projects`.

### Q5. Force Deletion Without Confirmation (`rm`)
Which `rm` option deletes files without prompting for confirmation, even for write-protected files?
* A) `-i`
* B) `-f`
* C) `-v`
* D) `-d`

**Correct Answer:** **B**
* *Why A is incorrect:* `-i` does the opposite by prompting interactively before every removal.
* *Why C is incorrect:* `-v` enables verbose output showing what was removed, not silent forced deletion.
* *Why D is incorrect:* `-d` only allows removing empty directories.

### Q6. What Does "Preserving" Protect in `cp -a`?
When preserving file metadata during a copy, which of the following is protected?
* A) Original file permissions, timestamps, and ownership
* B) Network bandwidth during local copies
* C) The CPU temperature during I/O
* D) Automatic Git commit history

**Correct Answer:** **A**
* *Why B is incorrect:* Metadata preservation does not compress or throttle copy bandwidth.
* *Why C is incorrect:* `cp` options do not manage hardware thermal limits.
* *Why D is incorrect:* `cp` operates on the filesystem, not Git version control metadata.

### Q7. `du` vs. `df`
What is the primary purpose of the `du` command?
* A) Estimate and report disk space used by specific files and directories
* B) Format a new ext4 partition
* C) Delete unused temporary files automatically
* D) Download updates from package repositories

**Correct Answer:** **A**
* *Why B is incorrect:* Formatting partitions is handled by tools like `mkfs`, not `du`.
* *Why C is incorrect:* `du` is strictly read-only and never deletes files.
* *Why D is incorrect:* Package updates are handled by `apt`, `dnf`, or `pacman`, not `du`.

### Q8. Risk of `rm -rf`
Which statement best explains why `rm -rf` can go badly wrong?
* A) It sends deleted files to the recycle bin where they fill up disk space.
* B) It removes entire directory trees permanently with zero confirmation prompts.
* C) It locks the root account for 24 hours after execution.
* D) It only deletes hidden files starting with a dot.

**Correct Answer:** **B**
* *Why A is incorrect:* CLI `rm` unlinks files directly without using a recycle bin.
* *Why C is incorrect:* `rm` has no account-locking mechanism.
* *Why D is incorrect:* `rm -rf` deletes normal files and directories as well as matched paths.

---

## Section 2: File Operations, Globbing & Script Execution (Part B)

### Q9. Creating Nested Directories in One Command
Which single command creates `TaskManager` with subfolders `src/utils`, `tests`, and `docs`?
* A) `mkdir TaskManager/{src/utils,tests,docs}`
* B) `mkdir -p TaskManager/{src/utils,tests,docs}`
* C) `mkdir -m TaskManager/src/utils`
* D) `touch -p TaskManager/{src/utils,tests,docs}`

**Correct Answer:** **B**
* *Why A is incorrect:* Without `-p`, `mkdir` fails if parent directories (`TaskManager`, `src`) do not yet exist.
* *Why C is incorrect:* `-m` sets permission mode bits rather than creating parent directories.
* *Why D is incorrect:* `touch` creates or updates files, not directory trees.

### Q10. Exact Backup Copy
Which command creates a backup copy of `report_draft.txt` named `report_draft_backup.txt` in the same folder?
* A) `mv report_draft.txt report_draft_backup.txt`
* B) `cp report_draft.txt report_draft_backup.txt`
* C) `cp -r report_draft_backup.txt report_draft.txt`
* D) `rm report_draft.txt report_draft_backup.txt`

**Correct Answer:** **B**
* *Why A is incorrect:* `mv` renames/removes the original rather than keeping both files.
* *Why C is incorrect:* The source and destination arguments are reversed.
* *Why D is incorrect:* `rm` deletes files instead of copying them.

### Q11. Moving Only `.log` Files
Which command moves only `.log` files from the current folder into an existing `archive` folder?
* A) `cp *.log archive/`
* B) `mv *.log archive/`
* C) `mv .log archive/`
* D) `mv *.txt archive/`

**Correct Answer:** **B**
* *Why A is incorrect:* `cp` duplicates files instead of moving them.
* *Why C is incorrect:* `.log` matches only a literal file named `.log`, not all files ending in `.log`.
* *Why D is incorrect:* `*.txt` moves text files rather than log files.

### Q12. Counting Direct Plain Files Only
Which pipeline counts plain files directly inside `uploads` without descending into subfolders?
* A) `find uploads -type f | wc -l`
* B) `find uploads -maxdepth 1 -type f | wc -l`
* C) `ls -1 uploads | wc -l`
* D) `du -s uploads | wc -l`

**Correct Answer:** **B**
* *Why A is incorrect:* Without `-maxdepth 1`, `find` counts files in nested subdirectories too.
* *Why C is incorrect:* `ls -1` counts subdirectories and other non-regular entries along with files.
* *Why D is incorrect:* `du -s` emits one summary line per directory argument, not a file count.

### Q13. Fixing `bash: ./deploy.sh: Permission denied`
What is the most likely cause of `bash: ./deploy.sh: Permission denied`, and what single command fixes it?
* A) Missing execute permission; `chmod +x deploy.sh`
* B) Missing read permission; `chmod -r deploy.sh`
* C) The file is empty; `touch deploy.sh`
* D) Wrong file extension; `mv deploy.sh deploy.bin`

**Correct Answer:** **A**
* *Why B is incorrect:* `chmod -r` *removes* read permission rather than granting execution.
* *Why C is incorrect:* An empty file without `+x` still raises `Permission denied`.
* *Why D is incorrect:* Linux does not determine script executability from file extensions.

### Q14. Checking If a Regular File Exists
Which single-line condition checks whether `config.yaml` exists as a regular file?
* A) `if [ -d config.yaml ]`
* B) `if [ -f config.yaml ]`
* C) `if [ -z config.yaml ]`
* D) `if [ -n config.yaml ]`

**Correct Answer:** **B**
* *Why A is incorrect:* `-d` tests for a directory, not a regular file.
* *Why C is incorrect:* `-z` tests whether a string has zero length.
* *Why D is incorrect:* `-n` tests whether a string has non-zero length.

### Q15. Merging Files in Exact Order
Which command concatenates `part1.txt`, `part2.txt`, and `part3.txt` in that exact order into `full_report.txt`?
* A) `cat part1.txt part2.txt part3.txt > full_report.txt`
* B) `cat part1.txt part2.txt part3.txt < full_report.txt`
* C) `mv part1.txt part2.txt part3.txt full_report.txt`
* D) `cp part1.txt part2.txt part3.txt full_report.txt`

**Correct Answer:** **A**
* *Why B is incorrect:* `<` redirects standard *input* from `full_report.txt` instead of writing output to it.
* *Why C is incorrect:* `mv` cannot concatenate files; it expects a target directory when given multiple sources.
* *Why D is incorrect:* `cp` copies separate files into a directory and does not merge their contents.

### Q16. Running `./backup.sh` Instead of `bash backup.sh`
Which two things must both be true for `./backup.sh` to execute directly?
* A) It must end in `.sh` and sit in `/usr/bin`.
* B) It must have execute permission (`+x`) and a valid shebang (e.g., `#!/usr/bin/env bash`).
* C) It must be owned by `root` and have `777` permissions.
* D) It must be compressed with `gzip` and exported.

**Correct Answer:** **B**
* *Why A is incorrect:* Neither `.sh` nor `/usr/bin` is required when invoking `./backup.sh`.
* *Why C is incorrect:* `root` ownership and `777` permissions are unnecessary and insecure.
* *Why D is incorrect:* Compressing a script prevents the kernel/shell from executing it as text.

---

## Section 3: Output Prediction & Control Flow (Part C)

### Q17. `find -type f` After Nested `mkdir` and `touch`
After running:
```bash
mkdir -p project/data/raw
cd project
touch data/file1.csv
touch data/raw/file2.csv
find . -type f
```
What does `find . -type f` output?
* A) Only `./data/file1.csv`
* B) `./data/file1.csv` and `./data/raw/file2.csv`
* C) `./data`, `./data/raw`, `./data/file1.csv`, `./data/raw/file2.csv`
* D) Nothing, because `-type f` only checks the current directory

**Correct Answer:** **B**
* *Why A is incorrect:* `find` searches recursively by default, so it includes `./data/raw/file2.csv`.
* *Why C is incorrect:* `-type f` excludes directories (`./data` and `./data/raw`).
* *Why D is incorrect:* `-type f` filters by file type (regular file), not directory depth.

### Q18. Redirection Overwrite (`>`) vs. Append (`>>`)
What does `cat data.txt` print after:
```bash
echo "Line1" > data.txt
echo "Line2" >> data.txt
echo "Line3" > data.txt
cat data.txt
```
* A) `Line1`, `Line2`, `Line3`
* B) `Line2`, `Line3`
* C) `Line3`
* D) `Line1`, `Line3`

**Correct Answer:** **C**
* *Why A is incorrect:* The final `>` truncates `data.txt` before writing `Line3`.
* *Why B is incorrect:* `Line2` is erased when the final `>` overwrites the file.
* *Why D is incorrect:* `>` does not preserve previous lines when truncating a file.

### Q19. `continue` Inside a `for` Loop
In a loop over `1 2 3 4 5` that runs `continue` when `$i -eq 3` before `echo "Value: $i"`, what is printed?
* A) Values `1, 2` only
* B) Values `1, 2, 4, 5`
* C) Values `1, 2, 3, 4, 5`
* D) Values `3, 4, 5`

**Correct Answer:** **B**
* *Why A is incorrect:* `break` stops the entire loop, whereas `continue` only skips the current iteration.
* *Why C is incorrect:* `continue` jumps past `echo` when `$i` equals `3`.
* *Why D is incorrect:* Iterations `1` and `2` execute normally before `$i` reaches `3`.

### Q20. `while` Loop Final Count
Given `count=0`, `while [ $count -lt 3 ]` printing `Iteration $count` and incrementing `count=$((count+1))`, what is printed on the final line `echo "Final count: $count"`?
* A) `Final count: 2`
* B) `Final count: 3`
* C) `Final count: 4`
* D) `Final count: 0`

**Correct Answer:** **B**
* *Why A is incorrect:* The loop runs one more time when `count` is `2`, incrementing it to `3`.
* *Why C is incorrect:* When `count` is `3`, `[ 3 -lt 3 ]` is false, so the body does not run again.
* *Why D is incorrect:* `count` is incremented on each iteration inside the loop.

---

## Section 4: File Permissions & Octal Notation (Parts D & J)

### Q21. Who Can Execute `deploy.sh`?
Given `-rwxr-x--- 1 sara staff 1200 Jul 20 09:15 deploy.sh`, who is allowed to execute `deploy.sh`?
* A) Owner (`sara`) and group (`staff`) only
* B) Everyone (`u`, `g`, `o`)
* C) Only `sara`
* D) Only `others`

**Correct Answer:** **A**
* *Why B is incorrect:* The `others` triad is `---`, granting zero permissions.
* *Why C is incorrect:* The group triad is `r-x`, which includes execute (`x`).
* *Why D is incorrect:* `others` has no execute permission at all.

### Q22. Octal Equivalent of `-rwxr-x---`
What is the octal representation of `-rwxr-x---`?
* A) `755`
* B) `750`
* C) `640`
* D) `770`

**Correct Answer:** **B**
* *Why A is incorrect:* `755` gives `others` `r-x` (`5`), not `---` (`0`).
* *Why C is incorrect:* `640` gives the owner `rw-` (`6`), not `rwx` (`7`).
* *Why D is incorrect:* `770` gives the group `rwx` (`7`), not `r-x` (`5`).

### Q23. Breaking Down `chmod 640`
What permissions does octal `640` assign to owner, group, and others?
* A) Owner: `rw-`, Group: `r--`, Others: `---`
* B) Owner: `rwx`, Group: `r--`, Others: `---`
* C) Owner: `rw-`, Group: `rw-`, Others: `r--`
* D) Owner: `r--`, Group: `rw-`, Others: `---`

**Correct Answer:** **A**
* *Why B is incorrect:* `6` is `4+2` (`rw-`), not `4+2+1` (`rwx`).
* *Why C is incorrect:* `4` is `r--` (not `rw-`), and `0` is `---` (not `r--`).
* *Why D is incorrect:* The owner and group permissions are swapped.

### Q24. Numeric & Symbolic `chmod` for Config Files
A config file must be readable by everyone, writable only by its owner, and executable by no one. Which pair is equivalent?
* A) `chmod 644` and `chmod u=rw,go=r`
* B) `chmod 755` and `chmod u=rwx,go=rx`
* C) `chmod 666` and `chmod a=rw`
* D) `chmod 600` and `chmod u=rw,go=`

**Correct Answer:** **A**
* *Why B is incorrect:* `755` adds execute permissions for everyone.
* *Why C is incorrect:* `666` grants write access to group and others as well.
* *Why D is incorrect:* `600` denies read access to group and others.

### Q25. Why `chmod 706` Is Unusual
If a teammate runs `chmod 706 file.txt`, what permission does the group have, and why is it unusual?
* A) Group has no access (`---`), while strangers (`others`) have `rw-`.
* B) Group has `rwx`, while owner has no access.
* C) Group has read-only (`r--`), which is standard.
* D) Everyone has full execute access.

**Correct Answer:** **A**
* *Why B is incorrect:* Owner has `7` (`rwx`), and group has `0` (`---`).
* *Why C is incorrect:* Group has `0` (`---`), not `4` (`r--`).
* *Why D is incorrect:* Neither `0` nor `6` grants execute permission (`1`).

### Q26. Is `chmod 777` Safer?
True or False: Running `chmod 777` on a script makes it "safer" because anyone can run it without errors.
* A) True — removing permission errors eliminates security vulnerabilities.
* B) False — any user can modify, overwrite, or abuse the script.
* C) True — Linux blocks non-owners from writing to `777` files.
* D) False — `777` removes read permission from the owner.

**Correct Answer:** **B**
* *Why A is incorrect:* Eliminating permission checks increases attack surface rather than security.
* *Why C is incorrect:* `777` explicitly grants write (`w`) permission to everyone.
* *Why D is incorrect:* `7` grants read, write, and execute to the owner.

### Q27. Orion Setup: `deploy.log` Permissions
For `Orion/logs/deploy.log`, owner should read/write, group should only read, and others should have no access. Which command sets this?
* A) `chmod 640 Orion/logs/deploy.log`
* B) `chmod 740 Orion/logs/deploy.log`
* C) `chmod 644 Orion/logs/deploy.log`
* D) `chmod 600 Orion/logs/deploy.log`

**Correct Answer:** **A**
* *Why B is incorrect:* `7` grants unnecessary execute permission to the owner.
* *Why C is incorrect:* `644` gives `others` read access instead of no access.
* *Why D is incorrect:* `600` denies read access to the group.

---

## Section 5: Text Processing, Pipelines, `find`, `sort`, `uniq` (Parts E & F)

### Q28. Finding & Counting `404` Errors
Which pipeline counts how many lines in `access.log` contain `"404"`?
* A) `grep "404" access.log | wc -l`
* B) `grep "404" access.log | wc -w`
* C) `sort "404" access.log | uniq`
* D) `find access.log -name "404"`

**Correct Answer:** **A**
* *Why B is incorrect:* `wc -w` counts *words*, not matching lines.
* *Why C is incorrect:* `sort` treats `"404"` as a filename rather than a search pattern.
* *Why D is incorrect:* `find` searches filenames, not text lines inside `access.log`.

### Q29. Excluding `"test"` After Matching `"admin"`
Which pipeline finds lines mentioning `"admin"` while excluding lines that also mention `"test"`?
* A) `grep "admin" access.log | grep -v "test"`
* B) `grep "admin" access.log | grep "test"`
* C) `grep -v "admin" access.log | grep "test"`
* D) `grep "admin" access.log > "test"`

**Correct Answer:** **A**
* *Why B is incorrect:* Without `-v`, the second `grep` keeps only lines containing *both* `"admin"` and `"test"`.
* *Why C is incorrect:* `-v` on the first `grep` discards `"admin"` lines before filtering.
* *Why D is incorrect:* `> "test"` redirects output to a file literally named `test`.

### Q30. Counting Unique IP Addresses
Assuming the IP address is the first whitespace-separated field in `access.log`, which pipeline counts unique IP addresses?
* A) `awk '{print $1}' access.log | sort | uniq | wc -l`
* B) `awk '{print $1}' access.log | uniq | wc -l`
* C) `grep "IP" access.log | wc -c`
* D) `sort access.log | wc -w`

**Correct Answer:** **A**
* *Why B is incorrect:* Without `sort`, non-adjacent duplicate IPs are not collapsed by `uniq`.
* *Why C is incorrect:* `wc -c` counts bytes, not unique IPs.
* *Why D is incorrect:* `wc -w` counts total words across the whole file.

### Q31. Why Remove `cat` from `cat access.log | grep "404" | wc -l`?
Why is `cat` unnecessary in that pipeline?
* A) `grep` can open and read `access.log` directly as a filename argument.
* B) `cat` strips out lines containing numbers.
* C) `wc -l` can only read from `grep`, never from `cat`.
* D) `cat` converts uppercase letters to lowercase.

**Correct Answer:** **A**
* *Why B is incorrect:* `cat` outputs file contents verbatim without removing numeric lines.
* *Why C is incorrect:* `wc -l` reads standard input from any piped command, including `cat`.
* *Why D is incorrect:* `cat` does not change character casing.

### Q32. Finding `.pdf` Files Anywhere Inside `exams`
Which command finds every `.pdf` file inside `exams` regardless of nesting depth?
* A) `find exams -name "*.pdf"`
* B) `find exams -maxdepth 1 -name "*.pdf"`
* C) `ls exams/*.pdf`
* D) `grep "*.pdf" exams`

**Correct Answer:** **A**
* *Why B is incorrect:* `-maxdepth 1` prevents searching nested subfolders.
* *Why C is incorrect:* Shell glob `exams/*.pdf` matches only the top level of `exams`.
* *Why D is incorrect:* `grep` searches inside file contents, not directory listings.

### Q33. Filtering `.pdf` Files Larger Than 5 MB
Which command extends Q32 to match only `.pdf` files strictly larger than 5 megabytes?
* A) `find exams -name "*.pdf" -size +5M`
* B) `find exams -name "*.pdf" -size -5M`
* C) `find exams -name "*.pdf" -size 5M`
* D) `find exams -name "*.pdf" -gt 5M`

**Correct Answer:** **A**
* *Why B is incorrect:* `-5M` matches files *smaller* than 5 MB.
* *Why C is incorrect:* `5M` without `+` matches only files rounded to exactly 5 MB.
* *Why D is incorrect:* `-gt` is a test/numeric operator, not a `find` size predicate.

### Q34. Sorting Numbers in Ascending Order
Which command sorts `scores.txt` numerically in ascending order and saves to `sorted_scores.txt`?
* A) `sort -n scores.txt > sorted_scores.txt`
* B) `sort scores.txt > sorted_scores.txt`
* C) `sort -r scores.txt > sorted_scores.txt`
* D) `uniq -n scores.txt > sorted_scores.txt`

**Correct Answer:** **A**
* *Why B is incorrect:* Default `sort` orders lexicographically (e.g., `"10"` before `"2"`).
* *Why C is incorrect:* `-r` reverses the order without enabling numeric sorting.
* *Why D is incorrect:* `uniq` does not have a `-n` numeric sort flag.

### Q35. Sorting Numbers in Descending Order
Which command sorts `scores.txt` numerically in descending order into `desc_scores.txt`?
* A) `sort -nr scores.txt > desc_scores.txt`
* B) `sort -n scores.txt > desc_scores.txt`
* C) `sort -r scores.txt > desc_scores.txt`
* D) `uniq -r scores.txt > desc_scores.txt`

**Correct Answer:** **A**
* *Why B is incorrect:* `-n` alone sorts ascending, not descending.
* *Why C is incorrect:* `-r` alone sorts alphabetically/lexicographically instead of numerically.
* *Why D is incorrect:* `uniq` does not support `-r` descending numeric sorting.

### Q36. Why `uniq notes.txt` Misses Duplicates
Why does running `uniq notes.txt` alone fail to catch duplicate lines scattered throughout the file?
* A) `uniq` only removes *adjacent* duplicate lines, so the file must be sorted first (`sort notes.txt | uniq`).
* B) `uniq` ignores lines longer than 80 characters.
* C) `uniq` only works on binary files.
* D) `uniq` requires root privileges to read duplicates.

**Correct Answer:** **A**
* *Why B is incorrect:* `uniq` compares full lines regardless of an 80-character threshold.
* *Why C is incorrect:* `uniq` is designed specifically for text lines.
* *Why D is incorrect:* Normal file read permissions are sufficient for `uniq`.

---

## Section 6: Scripting Logic, Arrays & Debugging (Parts G, H & I)

### Q37. Checking Even or Odd
Which arithmetic operator returns the remainder when dividing `num` by `2`?
* A) `%`
* B) `/`
* C) `*`
* D) `**`

**Correct Answer:** **A**
* *Why B is incorrect:* `/` performs integer division and returns the quotient, not the remainder.
* *Why C is incorrect:* `*` performs multiplication.
* *Why D is incorrect:* `**` performs exponentiation.

### Q38. `if / elif / else` Trace
Given `n=7`, what does this print?
```bash
if [ $n -gt 10 ]; then
    echo "Big"
elif [ $n -gt 5 ]; then
    echo "Medium"
else
    echo "Small"
fi
```
* A) `Medium`
* B) `Big`
* C) `Small`
* D) Both `Big` and `Medium`

**Correct Answer:** **A**
* *Why B is incorrect:* `7 -gt 10` is false.
* *Why C is incorrect:* The `elif` branch matches first (`7 -gt 5` is true), so `else` is skipped.
* *Why D is incorrect:* Only the first matching branch in an `if/elif/else` chain executes.

### Q39. Printing Even Numbers Between 1 and 10
Which loop prints only the even numbers between 1 and 10?
* A) `for i in 2 4 6 8 10; do echo "$i"; done`
* B) `for i in 1 3 5 7 9; do echo "$i"; done`
* C) `for i in 1..10; do echo "$i"; done`
* D) `for i in 2 4 6 8 10; then echo "$i"; fi`

**Correct Answer:** **A**
* *Why B is incorrect:* `1 3 5 7 9` are odd numbers.
* *Why C is incorrect:* `1..10` without braces `{1..10}` is treated as a literal string.
* *Why D is incorrect:* `then`/`fi` belong to `if` statements, not `for` loops.

### Q40. Accumulator Loop Trace
What is the final output of summing `1` through `5` starting from `total=0`?
* A) `Total: 15`
* B) `Total: 10`
* C) `Total: 5`
* D) `Total: 0`

**Correct Answer:** **A**
* *Why B is incorrect:* `1+2+3+4` is `10`, missing the final `5`.
* *Why C is incorrect:* That reflects only the last loop value, not the cumulative sum.
* *Why D is incorrect:* `total` is updated on every iteration inside the loop.

### Q41. `case` Statement Alternation
Which `case` pattern matches either `"Saturday"` or `"Sunday"`?
* A) `Saturday|Sunday)`
* B) `Saturday,Sunday)`
* C) `Saturday&&Sunday)`
* D) `Saturday;Sunday)`

**Correct Answer:** **A**
* *Why B is incorrect:* Commas are treated as literal characters in `case` patterns.
* *Why C is incorrect:* `&&` is a command list operator, not `case` pattern alternation.
* *Why D is incorrect:* `;` separates commands, not pattern alternatives.

### Q42. Last Element of an Array Without Hardcoding `3`
Given `colors=("Red" "Green" "Blue" "Yellow")`, which prints `"Yellow"` without typing `3`?
* A) `echo "${colors[-1]}"`
* B) `echo "${colors[#]}"`
* C) `echo "${colors[last]}"`
* D) `echo "$colors"`

**Correct Answer:** **A**
* *Why B is incorrect:* `${colors[#]}` is invalid Bash array syntax.
* *Why C is incorrect:* In indexed arrays, non-numeric `last` evaluates to index `0` (`"Red"`).
* *Why D is incorrect:* `$colors` without an index prints only the first element (`"Red"`).

### Q43. Array Even-Number Filter Trace
For `nums=(4 8 15 16 23 42)`, which values satisfy `$((n % 2)) -eq 0`?
* A) `4, 8, 16, 42`
* B) `15, 23`
* C) `4, 8, 15, 16, 23, 42`
* D) `8, 16, 42`

**Correct Answer:** **A**
* *Why B is incorrect:* `15` and `23` are odd (remainder `1`).
* *Why C is incorrect:* Odd numbers fail `-eq 0` when divided by `2`.
* *Why D is incorrect:* `4` is even and must be included.

### Q44. Appending to a Bash Array
Given `names=("Ayesha" "Bilal" "Chen")`, which line appends `"David"` to the end?
* A) `names+=("David")`
* B) `names="David"`
* C) `append names "David"`
* D) `names[0]="David"`

**Correct Answer:** **A**
* *Why B is incorrect:* That overwrites element `0` or replaces the array with a single value.
* *Why C is incorrect:* `append` is not a Bash builtin command.
* *Why D is incorrect:* Index `0` replaces `"Ayesha"` instead of appending.

### Q45. Bug Fix: `if [ $score => 60 ]`
What is the correct replacement for `if [ $score => 60 ]`?
* A) `if [ $score -ge 60 ]`
* B) `if [ $score >= 60 ]`
* C) `if [ $score == 60 ]`
* D) `if [ $score -lt 60 ]`

**Correct Answer:** **A**
* *Why B is incorrect:* `>=` is not valid inside POSIX `[ ... ]` (it works inside `(( ... ))`).
* *Why C is incorrect:* `==` checks equality only, not "60 or above".
* *Why D is incorrect:* `-lt` checks strictly less than `60`.

### Q46. Bug Fix: Missing `do` in `for` and `while`
In both `for i in 1 2 3` and `while [ $count -le 5 ]`, which keyword is missing before the loop body?
* A) `do`
* B) `then`
* C) `begin`
* D) `fi`

**Correct Answer:** **A**
* *Why B is incorrect:* `then` is used with `if`/`elif`, not loops.
* *Why C is incorrect:* `begin` is not a Bash loop keyword.
* *Why D is incorrect:* `fi` closes an `if` statement.

---

## Section 7: Bonus Topics NOT in the PDF (Environment Variables, Quoting & Exit Codes)

### Q47. Exporting Variables to Child Processes
If you set `API_MODE=staging` in your shell *without* `export`, what does a child script `./run.sh` see for `$API_MODE`?
* A) Empty/unset, because non-exported shell variables stay local to the parent shell.
* B) `staging`, because every variable is automatically global across all processes.
* C) `API_MODE`, because Bash prints the variable name when unexported.
* D) A `Permission denied` error.

**Correct Answer:** **A**
* *Why B is incorrect:* Only exported environment variables are inherited by child processes.
* *Why C is incorrect:* Unset variables expand to empty strings, not their own names.
* *Why D is incorrect:* Reading an unset variable never causes a permission error.

### Q48. Single Quotes vs. Double Quotes
What is the output of:
```bash
user="Sadia"
echo '$user'
```
* A) `$user`
* B) `Sadia`
* C) Empty string
* D) Syntax error

**Correct Answer:** **A**
* *Why B is incorrect:* Variable expansion occurs in double quotes (`"$user"`), not single quotes.
* *Why C is incorrect:* Single quotes preserve characters literally rather than expanding to empty.
* *Why D is incorrect:* `echo '$user'` is completely valid shell syntax.

### Q49. Checking Exit Status (`$?`)
What exit code indicates that the most recently executed command succeeded without errors?
* A) `0`
* B) `1`
* C) `-1`
* D) `255`

**Correct Answer:** **A**
* *Why B is incorrect:* `1` (or any non-zero value) indicates a general error or failure.
* *Why C is incorrect:* Standard POSIX exit codes are non-negative integers `0–255`.
* *Why D is incorrect:* `255` indicates an out-of-range exit status or failure (e.g., SSH error).

### Q50. Conditional Chaining (`&&` vs. `||`)
In `mkdir build && cd build`, when does `cd build` execute?
* A) Only if `mkdir build` succeeds (exits with `0`).
* B) Only if `mkdir build` fails (non-zero exit).
* C) Always, regardless of whether `mkdir build` succeeded.
* D) In parallel in a background subshell.

**Correct Answer:** **A**
* *Why B is incorrect:* Running on failure is the behavior of `||`, not `&&`.
* *Why C is incorrect:* Unconditional sequential execution uses `;`, not `&&`.
* *Why D is incorrect:* Background execution uses a single `&`, not `&&`.

### Q51. Viewing Exported Environment Variables
Which command specifically prints the exported environment variables inherited by commands?
* A) `printenv`
* B) `chmod`
* C) `basename`
* D) `mktemp`

**Correct Answer:** **A**
* *Why B is incorrect:* `chmod` modifies file permissions.
* *Why C is incorrect:* `basename` extracts the filename portion of a path string.
* *Why D is incorrect:* `mktemp` creates temporary files or directories safely.

---

## Section 8: Extra Practice Questions (Without Answers)

Use these for timed self-testing or lab review:

1. **Command Selection:** Write a single `find` command that locates all `.log` files inside `/var/log` modified more than 7 days ago and larger than `10M`.
2. **Permissions:** Convert `-rwsr-xr--` conceptually: what do the `r`, `w`, `x`, and `s` bits mean for the owner?
3. **Pipeline Optimization:** Rewrite `cat server.log | grep "TIMEOUT" | grep -v "healthcheck" | wc -l` without using `cat`.
4. **Loop Logic:** Write a `while` loop that starts at `10` and counts down by `2` until it prints `0`, then prints `"Lift off!"`.
5. **Array Manipulation:** Given `servers=("web1" "web2" "db1")`, write a Bash snippet that replaces `"db1"` with `"db2"` and prints the total number of elements.
6. **Redirection Debugging:** Explain the difference between `command > out.txt 2>&1` and `command > out.txt` when `command` prints an error to `stderr`.
7. **Quoting Trap:** Explain why `rm -rf $TARGET_DIR/*` is dangerous if `TARGET_DIR` is unset, and how parameter expansion (`${TARGET_DIR:?}`) prevents disaster.
8. **Sorting & Uniqueness:** Given a CSV file `users.csv` where column 2 is a department name, write a pipeline that lists each unique department along with its occurrence count, sorted from highest count to lowest.
9. **Case Statement:** Write a `case` statement that checks a filename `$file`: print `"Shell Script"` for `*.sh`, `"Text File"` for `*.txt`, `"Log File"` for `*.log`, and `"Unknown"` for anything else.
10. **Exit Codes:** Write a one-line command that checks if `config.env` exists and prints `"Found"` if it does, or `"Missing"` if it does not, using `&&` and `||`.