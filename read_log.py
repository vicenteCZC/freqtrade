import os

log_path = r'c:\Users\gparc\freqtrade\user_data\logs\freqtrade.log'

if not os.path.exists(log_path):
    print(f"Log not found: {log_path}")
else:
    with open(log_path, 'rb') as f:
        # Read last 5000 bytes and decode safely
        f.seek(0, os.SEEK_END)
        size = f.tell()
        f.seek(max(0, size - 5000))
        data = f.read()
        print(data.decode('utf-8', errors='replace'))
