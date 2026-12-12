from pathlib import Path
from hashlib import sha256
from sys import argv
import json
H=lambda b:sha256(b).hexdigest()
assert len(argv) in (2,3)
P=Path(argv[1]).read_bytes()
assert H(P)=='75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084'
L=[l.split() for l in P.decode().splitlines() if l.startswith('g4 core ')]
assert len(L)==5646
s=''.join(' '.join(['SEED',l[2],'4',*l[4:]])+'\n' for l in L).encode()
assert H(s)=='3e998e146332aa2093d60d8f9381709df194332ae8fda66d015c70a9568bb7f3'
if len(argv)==2:
 Path('census.txt').write_bytes(s)
 raise SystemExit
G=Path('gate-rows.ndjson').read_bytes()
assert H(G)=='063a3eb0638d361a52cfd5f364f66f120b249c28c9ac955f0164c200be3242a2'
R=[json.loads(l) for l in G.splitlines()]
E={int(l[2]):[a for p in l[4:] for a in map(int,p.split('-'))] for l in L}
assert {r[0] for r in R}==set(E)==set(range(5646))
plan=Path('plan.json').read_bytes()
assert H(plan)=='22c87e00cf8e9eed5054ebd87558e6f14d2cc9e35cec8c1b335a1a52264a504f'
prev=0;total=0;active=0
for j,a,b,n,ac,q,h in json.loads(plan):
 assert a==prev and a<b and b-a==n and n<=600 and q<=900000
 prev=b;T=R[a:b]
 assert [r[0] for r in T]==list(range(a,b))
 z=''.join(' '.join(map(str,[r[0],r[8],r[5],*r[6],*E[r[0]]]))+'\n' for r in T).encode()
 assert H(z)==h and sum(r[8] for r in T)==q and sum(r[8]>0 for r in T)==ac
 Path(f'scope-{j}.txt').write_bytes(z)
 total+=q;active+=ac
 print(j,a,b,q,sep='\t')
assert prev==5646 and (total,active)==(8524084,727)
