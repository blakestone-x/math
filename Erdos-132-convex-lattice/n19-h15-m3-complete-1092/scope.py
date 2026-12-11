"""Recompute the three-diameter shape census and match the exact new receipt scopes."""
import sys,re
from pathlib import Path
from collections import Counter
h=int(sys.argv[1]); root=Path(__file__).resolve().parent/f'h{h}'
sys.path.insert(0,str(root))
from generate import n,solve
assert n==h
C=Counter()
new=set()
for i,U in enumerate(solve(3)):
 v=set(sum(U,()))
 d=sorted(sum(x in z for z in U) for x in v)
 a=sum((x+1)%h in v for x in v)
 family={(1,1,1,3):'star',(1,1,2,2):'path',(1,1,1,1,2):'path+edge',(1,1,1,1,1,1):'matching'}[tuple(d)]
 tag=family if family!='matching' else f'matching-{min(a,2)}'
 C[tag]+=1
 if family=='matching' and (a==1 if h==14 else a>=2):new.add(i)
 print(h,i,tag,U)
assert C=={14:{'star':6,'path':21,'path+edge':87,'matching-0':4,'matching-1':19,'matching-2':45},
           15:{'star':2,'path':11,'path+edge':55,'matching-0':7,'matching-1':19,'matching-2':29}}[h]
files=['pilot.txt','rest.txt'] if h==14 else ['small.txt','large.txt']
seen=set()
T=Counter()
for f in files:
 s=(root/f).read_text()
 U=set(map(int,re.findall(r'^PASS u(\d+):',s,re.M)))
 R=set(map(int,re.findall(r'^PASS u(\d+) forward:',s,re.M)))
 assert not seen&U and U==R and len(U)==int(re.search(r'PASS all (\d+) diameter types',s)[1])
 seen|=U
 for a in re.findall(r'^PASS u\d+: (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9',s,re.M):
  for k,v in zip('masks grouped rows terminals C9'.split(),a):T[k]+=int(v)
 for b in re.findall(r'^PASS u\d+ forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs',s,re.M):
  for k,v in zip('rank masks-init-visits retry retry-visits'.split(),b):T[k]+=int(v)
assert seen==new
assert T['rank']+T['C9']==T['terminals']
print('PASS',h,dict(C),dict(T))
