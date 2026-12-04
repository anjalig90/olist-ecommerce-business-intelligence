import sqlite3,csv
from pathlib import Path
root=Path(__file__).resolve().parents[1]
with sqlite3.connect(root/'analytics.sqlite') as db:
 for n,q in enumerate((root/'sql/advanced_techniques.sql').read_text().split(';'),1):
  if not q.strip(): continue
  cur=db.execute(q); rows=cur.fetchall()
  with (root/'reports'/f'technique_{n}.csv').open('w') as f:
   w=csv.writer(f);w.writerow([x[0] for x in cur.description]);w.writerows(rows)
  print(n,len(rows))
