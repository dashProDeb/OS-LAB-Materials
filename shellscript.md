#!/bin/bash 

echo -e "1. Basic Shell Scripting \n" #basic shellscript 

echo "Hello $1 $2 $3 $4" echo "Today is " `date` echo -e "\nenter the path to directory" ################################################### 

echo -e "\n\n\n2. User Input abd running shell commands\n" #user input read the_path echo -e "\n you path has the following files and folders: " ls $the_path ################################################## 

echo -e "\n\n\n3. Data Types\n" #data types string and int _country="Bangladesh" _population=166303498 echo "The country is $_country" echo "The population is $_population" ################################################# echo -e "\n\n\n4. Arithmetic Operations\n" #arithmetic operations a=10 b=5 echo "Addition: $((a + b))" echo "Subtraction: $((a - b))" echo "Multiplication: $((a * b))" echo "Division: $((a / b))" echo "Modulus: $((a % b))" c=$((a + b + $4)) echo "Combined value of a and b is: $c" 

# ################################################## 

echo -e "\n\n\n5. Conditional Statements\n" #conditional statements echo "Please enter a number: " read num if [ $num -gt 0 ]; then echo "$num is positive" elif [ $num -lt 0 ]; then echo "$num is negative" else echo "$num is zero" fi echo "Enter a letter (a/b/c):" read letter case $letter in a) echo "You chose A" ;; b) echo "You chose B" ;; c) echo "You chose C" ;; *) echo "Invalid choice" ;; esac 

################################################## 

echo -e "\n\n\n6. Loops\n" #loops for i in 1 2 3 4 5 do echo "Number: $i" done 

################################################## 

echo -e "\n\n\n7. Arrays\n" #arrays fruits=("Apple" "Banana" "Mango" "Orange") echo "First fruit: ${fruits[0]}" echo "Second fruit: ${fruits[1]}" 

echo "All fruits: ${fruits[@]}" 

echo "Number of fruits: ${#fruits[@]}" 

echo "Looping through fruits:" for fruit in "${fruits[@]}"; do echo "Fruit: $fruit" done fruits+=("Pineapple") echo "After adding new fruit: ${fruits[@]}" 

fruits[1]="Strawberry" echo "After updating: ${fruits[@]}" 

unset fruits[2] echo "After removing Mango: ${fruits[@]}" 

################################################## 

echo -e "\n\n\n8. More loops and arrays with commands\n" #More loops and arrays with commands 

array=($(find . -name "*.txt" )) 

for file in "${array[@]}"; do echo "Found text file: $file" done for i in {10..20}; do echo $i done 

count=1 while [ $count -le 5 ] do echo "Count = $count" count=$((count + 1)) done 

n=1 until [ $n -gt 5 ] do echo "Number = $n" n=$((n+1)) done ############################################################################ ### 

echo -e "\n\n\n9. Functions\n" #functions greet() { echo "Hello, $1! Welcome to Shell Scripting." } greet "Shahil" reader() { echo "Reading file: $1" while read line do echo $line done < $1 } 

reader "files.txt" 

# ############################################################################ ####### 

echo -e "\n\n\n10. More Commands\n" #more commands 

echo "This is some text." > output.txt echo "More text." >> output.txt ls > files.txt cat output.txt >> files.txt 

cat output.txt 

