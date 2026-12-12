from pathlib import Path
from hashlib import sha256
import json
C=Path('census.txt').read_bytes()
G=Path('gate-rows.ndjson').read_bytes()
def digest(data):return sha256(data).hexdigest()
assert digest(C)=='7693fb79b00cbbb89c6518bd9d1010df62ad72bd2d695b0b0c6cfb993edbc9ba'
assert digest(G)=='47ced879de1945d8d0abf3c50c6285b4015eec6eff4a9f1ebfa1f0555222150f'
c={int(l.split()[1]):[a for p in l.split()[3:] for a in map(int,p.split('-'))] for l in C.decode().splitlines() if l.startswith('SEED ')}
R=[json.loads(l) for l in G.splitlines()]
assert len(R)==607 and {r[0] for r in R}==set(c)
scopes={'square':[r for r in R if r[1]==4],'small':[r for r in R if r[1]==5 and r[0]!=791],'g6':[r for r in R if r[0]==791]}
want={'square':(558,165279,'1390d76efd18ee4e949af392d2618db535409a50c0ae7831adccff3c839257c5'),'small':(48,4978,'43db5a998279285eb0cf501469b07f2bcb4bfe5650aedb750448557610d79051'),'g6':(1,2496144,'5cd99098c57df1cee1821e3bb66bf0a8a221ec057dd8a044657d76b94ad3260b')}
for j,rs in scopes.items():
 assert all(j=='square' or r[5]==0 for r in rs)
 s=''.join(' '.join(map(str,[r[0],r[8],*([r[5]] if j=='square' else []),*r[6],*c[r[0]]]))+'\n' for r in rs).encode()
 assert (len(rs),sum(r[8] for r in rs),digest(s))==want[j]
 Path(f'scope-{j}.txt').write_bytes(s)
