|**Command**|**Description**|
|---|---|
|Ctrl+Alt+T|Open the terminal.|
|pwd|Print current working directory.|
|mkdir students|Create a folder namedstudents.|
|mkdir students/dir1|Create subfolderdir1inside<br>students.|
|mkdir teachers/dir2|Createdir2insideteachers(if it<br>exists).|
|mkdir -p teachers/dir2|Createdir2and parent folder<br>teachersif not existing.|
|mkdir -p teachers/{dir3,dir4}|Create bothdir3anddir4inside<br>teachers.|
|mkdir abc|Create folderabc.|
|rmdir abc|Remove empty folderabc.|
|mkdir x/y/z|Create nested folders (fails if parents<br>don’t exist).|
|ls -R|List contents recursively including<br>subdirectories.|
|rmdir x/y/z|Remove last folderz(if empty).|
|rmdir -p x/y/z|Removez, theny, thenxif all are<br>empty.|
|rmdir -pv x/y/z|Same as above with messages for each<br>removal.|
|rm -rv x/y/z|Remove folderzand all contents with<br>output.|
|rm -r x|Remove folderxand all its contents.|



||**Command**|**Description**|
|---|---|---|
|ls||List files in current directory.|
|ls|Documents/|List contents ofDocuments.|
|ls|/orls ~|List root (/) or home (~) directory.|
|ls|..|List contents of parent directory.|
|ls|../..|List two directories up.|
|cl|ear|Clear terminal screen.|
|ls|-l|List in long format.|
|ls|-a|List all, including hidden files.|
|ls|-al|Long list with hidden files.|
|ls|-lS|Sort list by file size.|
|ls|-lS > out.txt|Save sorted list toout.txt.|
|ls|Documents/*html|List.htmlfiles in Documents.|
|ls|-d */|List only directories.|
|ma|n ls|Show manual forlscommand.|



||**Command**|**Description**|
|---|---|---|
|cd|/|Go to root directory.|
|cd|~|Go to home directory.|
|cd|..|Go one directory up.|
|cd|Documents|EnterDocumentsfolder.|
|cd|/home/account/Documents/|Go to full path.|
|cd|My\ Books|Enter folder with space (escaped).|
|cd|"My Books"orcd 'My Books'|Enter folder using quotes.|



|**Command**|**Description**|
|---|---|
|cat|Start typing content (Ctrl+D to stop).|
|Ctrl+D|End input incat.|
|cat file1.txt file2.txt|Show content of both files.|
|cat -b file1.txt|Show file with numbered non-blank lines.|
|cat -n file1.txt|Show file with numbered lines.|
|cat -s file1.txt|Suppress extra blank lines.|
|cat -E file1.txt|Show$at line ends.|
|cat > file3.txt|Create new file or overwrite existing.|
|cat >> file3.txt|Append to file.|
|cat file1.txt file2.txt > out.txt|Combine and save toout.txt.|



|**Command**<br>**Description**|
|---|
|cp file1.txt file2.txt<br>Copyfile1.txtto<br>file2.txt.|
|cp file1.txt dir1<br>Copy file to directory.|
|cp file1.txt file2.txt dir2<br>Copy both files todir2.|
|cp -i file1.txt dir1<br>Copy with prompt before<br>overwrite.|
|cd dir1/<br>Enterdir1folder.|
|cp ../file1.txt .<br>Copy file from parent to<br>current folder.|
|cp ../file1.txt /home/student/Desktop/dir1/<br>Copy to full path.|
|cp dir2 dir3<br>Invalid unless using-r.|
|cp -R dir1 dir4<br>Copy folder and contents<br>recursively.|
|cp -r dir9 dir10<br>Same as above.|



|**Command**|**Description**|
|---|---|
|mv file1.txt|Rename file.|
|file2.txt||
|mv file1.txt<br>dir1/|Move file into folder.|
|mv -i file1.txt<br>dir1/|Move with confirmation.|
|mv dir3 dir4|Movedir3intodir4if<br>exists.|
|mv dir5 dir6|Renamedir5todir6.|



|**Command**|**Description**|
|---|---|
|pushd<br>dir1/dir2|Save current location and go to new<br>one.|
|pushd +0|Show current stack.|
|dirs -v|View directory stack.|
|pushd +2|Switch to second saved directory.|
|pushd -0|Swap top directory.|
|popd +2|Remove second saved directory.|
|popd -0|Remove top directory.|



|**Command**|**Description**|
|---|---|
|find /home/student -name file1.txt|Search for specific file.|
|find /home/student -type d|Search for directories.|
|find /home/student -type f|Search for files.|



|**Command**|**Description**|
|---|---|
|wc file1.txt|Show line, word, byte count.|
|wc -l file1.txt|Line count.|
|wc -w file1.txt|Word count.|
|wc -c file1.txt|Byte/character count.|



|**Command**|**Description**|
|---|---|
|head -n3 file1.txt|Show first 3 lines.|
|tail -3 file1.txt|Show last 3 lines.|



|**Command**|**Description**|
|---|---|
|grep "word" file1.txt|Find lines withword.|
|grep -i "word" file1.txt|Case-insensitive search.|
|grep -n "word" file1.txt|Show line numbers.|
|grep "word" file1.txt file2.txt|Search multiple files.|
|grep "word" *|Search all files.|
|grep -v "word"|Show lines**without** word.|
|grep --help|Show grep help.|



|**Command**|**Description**|
|---|---|
|more file1.txt|View file page-by-page.|
|less file1.txt|Better pager, allows scrolling.|



|**Command**|**Description**|
|---|---|
|file file1.txt|Show file type.|
|touch file1.txt|Create empty file.|
|nano file1.txt|Open file in Nano editor.|
|Ctrl+O|Save in Nano.|
|sudo|Run command as admin (superuser).|



