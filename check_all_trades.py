import sqlite3
import os
import glob

db_files = glob.glob(r'c:\Users\gparc\freqtrade\*.sqlite')

for db_path in db_files:
    print(f"\nChecking database: {os.path.basename(db_path)}")
    try:
        conn = sqlite3.connect(db_path)
        cursor = conn.cursor()
        
        # Check trades
        cursor.execute("SELECT count(*) FROM trades")
        count = cursor.fetchone()[0]
        print(f"Total trades: {count}")
        
        if count > 0:
            cursor.execute("SELECT id, pair, is_open, open_date, close_date, amount, stake_amount, fee_open, fee_close, strategy FROM trades ORDER BY open_date DESC LIMIT 5")
            trades = cursor.fetchall()
            for t in trades:
                print(t)
        
        conn.close()
    except Exception as e:
        print(f"Error checking {db_path}: {e}")
