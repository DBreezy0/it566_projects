# Expense Tracker

This program keeps track of what you spend. You can type in an expense, see your expenses on the screen, and save them in a file. You can also open a saved file later, or make a file that opens in Excel.


## How To Run

Open a terminal in the "expense_app" folder. Then do these steps:

1. Start MAMP.
2. Type "./build.sh --install" and press Return.
3. Copy "config/app_config_sample.yaml" to "config/app_config.yaml".
4. Type "./build.sh --initdb" and press Return.
5. Type "./build.sh --runmain" and press Return.


## What It Does

**Add an expense.** You type the date, the kind of expense, what it was for, and how much it cost.

**Print all expenses.** Shows all of your expenses on the screen.

**Save expenses.** Saves all of your expenses in a JSON file, the database or both.

**Open expenses.** Opens expenses from a JSON file or the database

**Filter expenses.** Shows only the expenses in one category between two dates or both.

**Export expenses to a CSV file.** Makes a file you can open in Excel.

**Exit.** Closes the program.