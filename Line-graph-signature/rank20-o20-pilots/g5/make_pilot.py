import json,hashlib
from pathlib import Path
H=lambda b:hashlib.sha256(b).hexdigest()
C=Path('census.txt').read_bytes();R=Path('gate-rows.ndjson').read_bytes()
assert H(C)=='43fcb55e8353957f86d5d28b9c09e3b992fd793bfbe0a6eef8de8a4d9fe8a283'
assert H(R)=='3ce58c57439e4a81237c353988fdcd235ec0aaf18c7a4558863543f8f4cd3c77'
E={int(l.split()[1]):[int(a) for p in l.split()[3:] for a in p.split('-')] for l in C.decode().splitlines() if l.startswith('SEED ')}
B={r[0]:r for r in map(json.loads,R.splitlines())}
ids=[6,21,78,132,133,138,635,645,1764]
rows=[B[i] for i in ids];assert all(r[8]>0 and r[5]==0 for r in rows)
raw=''.join(' '.join(map(str,[o,r[0],r[8],*r[6],*E[r[0]]]))+'\n' for o,r in enumerate(rows)).encode()
assert sum(r[8] for r in rows)==878624 and H(raw)=='bc9d5305d2ea32cf4b3bb65bc3c46176f9d05c04145c85ba2dee6c648e97aa3b'
Path('scope-g5-pilot.txt').write_bytes(raw)
