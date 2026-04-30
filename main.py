import mysql.connector
from config import db_config

# CONNECT: Open the gate to the DB.
db = mysql.connector.connect(**db_config)
print("Connected to database:", db.is_connected())

cur = db.cursor()

try:
    cur.execute('''
            SELECT s.studentID, s.firstName, s.lastName, s.grade, r.tuitionBal AS TuitionBalance
            FROM students s
            INNER JOIN registration r ON s.studentID = r.studentID
            WHERE s.grade = 12
            ORDER BY s.lastName, s.firstName
            '''
            )
    
    rows = cur.fetchall()

    for (studentID, first, last, grade, tuitionBal) in rows:
        print(f"ID: {studentID} | Name: {first} {last} | Grade: {grade} | Tuition Balance: ${tuitionBal}")

finally:
    cur.close()
    db.close()
