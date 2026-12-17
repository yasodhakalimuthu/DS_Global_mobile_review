

import mysql.connector

try:
    mydb = mysql.connector.connect(
        host="localhost",
        user="root",
        password="root123",
        database="sales_management"
    )

    if mydb.is_connected():
        print("MySQL Database Connected Successfully!")

except mysql.connector.Error as err:
    print("Connection Error:", err)

finally:
    if 'mydb' in locals() and mydb.is_connected():
        mydb.close()
        print("Database Connection Closed")
        
