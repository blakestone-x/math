"""No live receipt access. Check two pending selections against immutable batch 1280."""
from pathlib import Path
import sys,hashlib,csv
P=Path(__file__).resolve().parent
q=Path(sys.argv[1])
assert hashlib.sha256(q.read_bytes()).hexdigest()=='38703a5dde05be22fbd6fadce5a64834ac3e164b5a6f50cc76f44f216d211937'
A={int(r['id']):int(r['raw_masks']) for r in csv.DictReader(q.read_text().splitlines(),delimiter='\t')}
bounds=[(0,200),(201,1000),(1001,2000),(2001,4000),(4001,8000),(8001,max(A.values()))]
sets=[{i for i,v in A.items() if lo<=v<=hi} for lo,hi in bounds]
prior=set.union(*sets[:4]); power,big=sets[-2:]
assert sum(map(len,(prior,power,big)))==len(A)==len(prior|power|big)==1246
assert [len(v) for v in sets]==[17,178,181,265,230,375]
S=[list(map(int,(P/f'big1126-{k}.ids').read_text().strip().split(','))) for k in range(4)]
ids=sum(S,[]);assert len(ids)==len(set(ids)) and set(ids)==big
for name,group in [('published',prior),('4001-8000',power),('over-8000',big)]+[(f'high-{i}',g) for i,g in enumerate(S)]:
 print(name,len(group),sum(A[i] for i in group))
