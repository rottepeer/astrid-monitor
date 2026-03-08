import subprocess
import psycopg
import json
import os

url = os.environ.get('DB_URL')
rtl_cmd = 'rtl_fm -f 169625000 -s 22050'
mm_cmd = 'multimon-ng -t raw -a POCSAG2400 -f alpha --timestamp --iso8601 --json -e /dev/stdin'

rtl = subprocess.Popen(rtl_cmd.split(), stdout=subprocess.PIPE)

try:
    with psycopg.connect(url) as conn:
        print("Connected to database successfully", flush=True)
        with subprocess.Popen(mm_cmd.split(), stdin=rtl.stdout, stdout=subprocess.PIPE) as process:
            for line in process.stdout:
                m = json.loads(line.decode('utf8'))
                with conn.cursor() as cur:
                    cur.execute(
                        "INSERT INTO messages (time, address, message) VALUES (%s, %s, %s)",
                        (m['timestamp'], m['address'], m['alpha']))
                    conn.commit()
except Exception as e:
    print(f"Error {e}", flush=True)

