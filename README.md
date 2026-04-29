# Learning Journey: Python-to-SQL Integration

This repository is a record of my progress in bridging the gap between SQL database management and Python automation. Instead of just running queries in a workbench, I wanted to understand how data actually travels across a connection.

## What I learned

This was my first time working with Python and mySQL. Moving from manual SQL commands to a Python script helped me see how Data Engineers might manage data flow in a real application.


### The System I Built

* **Databases in SQL,** Created a relational schema with mock data for use in this exercise.
* **Data Integrity, Types, and best practice,** I looked into why we use certain types. i.e. why `DECIMAL` is used for tuition balances in SQL instead of `FLOAT` (avoid rounding errors when the data hits Python logic).
* **Python Script** Wrote a script that executes a join, unpacks the results into specific variables, and formats them.

### Concepts I struggled through

* **The Cursor Object,** I researched how Python talks to MySQL. I learned that the `cursor` acts as the middleman—executing the SQL string and then holding the results in a tray until I explicitly go and fetch them.
* **DB to Python,** I worked through the logic of opening a connection using a cursor and then closing the connection to prevent memory leaks.

