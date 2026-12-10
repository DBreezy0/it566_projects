"""Saves and opens expenses in the MySQL database."""
from datetime import date
from mysql import connector
from mysql.connector.pooling import MySQLConnectionPool
from infrastructure_layer.expense import Expense


class MySQLStorage:
    """Saves and opens expenses in the database."""

    def __init__(self, config):
        """Connect to the database."""
        pool = MySQLConnectionPool(pool_name='expenses', pool_size=3,
                                   **config)
        self.connection = pool.get_connection()

    def save_expenses(self, expenses):
        """Replace the saved expenses with these expenses."""
        cursor = self.connection.cursor()
        cursor.execute('DELETE FROM expenses')
        for e in expenses:
            category_id = self.get_category_id(cursor, e.category)
            cursor.execute(
                'INSERT INTO expenses (expense_date, category_id, '
                'description, amount) VALUES (%s, %s, %s, %s)',
                ([str(e.expense_date), category_id, e.description,
                  str(e.amount)]))
        self.connection.commit()

    def open_expenses(self):
        """Get all the expenses from the database."""
        cursor = self.connection.cursor()
        cursor.execute('SELECT expense_date, name, description, amount '
                       'FROM expenses, categories '
                       'WHERE category_id = categories.id')
        expenses = []
        for row in cursor.fetchall():
            year, month, day = row[0].split('-')
            expenses.append(Expense(date(int(year), int(month), int(day)),
                                    row[1], row[2], float(row[3])))
        return expenses

    def get_category_id(self, cursor, name):
        """Find the id of a category. Add it if it is new."""
        cursor.execute('SELECT id FROM categories WHERE name = %s', ([name]))
        rows = cursor.fetchall()
        if len(rows) == 0:
            cursor.execute('INSERT INTO categories (name) VALUES (%s)',
                           ([name]))
            return cursor.lastrowid
        return rows[0][0]