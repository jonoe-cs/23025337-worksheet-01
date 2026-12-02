Operating Systems - Worksheet 1
Jonathan Elves - 23025337

Introduction

This worksheet introduced me to Assembly programming. I completed tasks involving calculations, registers, user input, loops and arrays.

Collaboration

This project is an individual submission, all code, testing and documentation were completed by me.

Development environment

- Languages: x86 Assembly and C
- Assembler: NASM
- Compiler: GCC

Project files

- task1.asm: Adds two numbers.
- task1_2.asm: Adds two numbers and displays register information.
- task2_1.asm: Displays a welcome message.
- task2_2.asm: Adds numbers from an array.
- task2_3.asm: Adds a selected range of numbers.
- driver.c: Starts the Assembly programs.
- asm_io.asm and asm_io.inc: Help with input and output.
- Makefile: Builds the programs.

Tasks

Task 1 – Adding numbers

The program takes two numbers, adds them together and displays the answer. I also used a register dump to display information stored inside the CPU's registers.

Task 2.1 – Welcome message

The program asks the user for their name and how many times they want a welcome message displayed. It then uses a loop to repeat the message.

Task 2.2 – Adding an array

The program adds all the numbers from 1 to 100 together. It uses a loop to go through each number and calculate the total.

The expected answer is 5050.

Task 2.3 – Adding a number range

The program asks the user for a starting and ending number. It then adds all the numbers between them. The program also checks that the numbers entered are valid.

Building and running

Build from the src folder - make

Run the programs:
./task1
./task1_2
./task2_1
./task2_2
./task2_3

Clean the project - make clean

Testing

Adding two numbers      -
Displaying registers    -
Welcome message         -
Adding numbers 1-100    -
Adding a selected range -
Checking invalid input  -

Evidence



What I learned

This worksheet helped me understand how Assembly works. I learned how to perform calculations, use registers, work with arrays and repeat instructions using loops.

Improvements