"""Extract complete paired scope receipts; leave incomplete lines out."""
import re,sys,csv
from pathlib import Path
p=Path(sys.argv[1])
rows={}
orphans=[]
for f in sorted(p.glob('*.txt')):
 if re.fullmatch(r'(?:small|medium|large|(?:resume|finish|tail|next|wake2027)-[0-9]+|wake2052-(?:rest|pentagon))\.txt',f.name) is None: continue
 s=f.read_text()
 X=re.findall(r'^PASS u(\d+): (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9$',s,re.M)
 F=re.findall(r'^PASS u(\d+) forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs$',s,re.M)
 Z=list(map(int,re.findall(r'^PASS u(\d+): zero masks',s,re.M)))
 assert len({a[0] for a in X})==len(X) and len({a[0] for a in F})==len(F)
 X={int(i):list(map(int,z)) for i,*z in X}
 F={int(i):list(map(int,z)) for i,*z in F}
 assert F.keys()<=X.keys()
 for i in X.keys()-F.keys(): orphans.append((f.name,i))
 Q={}
 for ii,jj in re.findall(r"^EXACT PENTAGON u(\d+) terminal (\d+): \[0, 2, 5, 8, 11\]$",s,re.M):
  u=int(ii);v=Q.setdefault(u,set());assert int(jj) not in v;v.add(int(jj))
 assert Q.keys()<=F.keys()
 for i,v in F.items():
  assert i not in rows
  rows[i]=[i,*X[i],*v,len(Q.get(i,()))]
 for i in Z:
  assert i not in rows
  rows[i]=[i]+[0]*10
assert all(i in rows for _,i in orphans)
print('Ignored raw-only rows:',orphans,file=sys.stderr)
w=csv.writer(sys.stdout,lineterminator='\n')
w.writerows(rows[i] for i in sorted(rows))
