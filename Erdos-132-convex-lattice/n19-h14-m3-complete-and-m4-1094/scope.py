from pathlib import Path
from collections import Counter
import sys,re
from itertools import combinations
P=Path(__file__).resolve().parent/sys.argv[1]
sys.path.insert(0,str(P))
from generate import n,solve
m=int(P.name[-1]); rows=solve(m)
assert len(rows)=={(14,3):182,(14,4):932,(15,4):631}[n,m]
selected=set()
for i,U in enumerate(rows):
 V=set(sum(U,()))
 a=sum((v+1)%n in V for v in V)
 D=sorted(sum(v in e for e in U) for v in V)
 f=(len(V)==6 and a>=2) if m==3 else len(V)==5 if n==14 else len(V)==6 and max(D)==3
 if f:
  if n==15 and m==4:
   assert D==[1,1,1,1,1,3]
   x=next(v for v in V if sum(v in e for e in U)==3)
   star=set(sum((e for e in U if x in e),()))
   assert len(star)==4 and next(e for e in U if x not in e)==tuple(sorted(V-star))
  selected.add(i)
  print(i,U,D,a)
assert len(selected)=={(14,3):45,(14,4):88,(15,4):31}[n,m]
seen=set()
T=Counter()
for f in sorted(P.glob('*txt')):
 s=f.read_text()
 U=set(map(int,re.findall(r'^PASS u(\d+):',s,re.M)))
 R=set(map(int,re.findall(r'^PASS u(\d+) forward:',s,re.M)))
 empty=set(map(int,re.findall(r'^PASS u(\d+): zero masks',s,re.M)))
 assert not seen&U and U==R|empty and len(U)==int(re.search(r'PASS all (\d+) diameter types',s)[1])
 seen|=U
 for a in re.findall(r'^PASS u\d+: (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9',s,re.M):
  for k,v in zip('masks grouped rows terminals C9'.split(),a):T[k]+=int(v)
 for b in re.findall(r'^PASS u\d+ forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs',s,re.M):
  for k,v in zip('rank visits retry retry-visits'.split(),b):T[k]+=int(v)
assert seen==selected and T['C9']+T['rank']==T['terminals']
print('PASS',n,m,len(seen),dict(T))
