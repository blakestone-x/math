"""Recompute the complete h15 four-diameter endpoint classification and verify receipt coverage."""
import re
from collections import Counter
from pathlib import Path
from generate import solve,n
assert n==15
R=solve(4); assert len(R)==631
split=Counter()
need=set()
for i,U in enumerate(R):
 v=set(sum(U,()))
 d=max(sum(x in e for e in U) for x in v)
 a=sum((x+1)%n in v for x in v)
 split[len(v)]+=1
 if len(v)==6:
  F='star+edge' if d==3 else 'separated degree two' if d==2 and a==0 else 'new degree two'
  assert d in (2,3)
  split[F]+=1
  if F=='new degree two': need.add(i)
  print(i,U,d,a,F)
assert split=={5:33,6:213,7:285,8:100,'star+edge':31,'separated degree two':13,'new degree two':169}
seen=set()
T=Counter()
for f,size in [('small.txt',154),('large.txt',10),('resume.txt',5)]:
 s=Path(__file__).with_name(f).read_text()
 U=set(map(int,re.findall(r'^PASS u(\d+):',s,re.M)))
 R=set(map(int,re.findall(r'^PASS u(\d+) forward:',s,re.M)))
 Z=set(map(int,re.findall(r'^PASS u(\d+): zero masks',s,re.M)))
 assert not seen&U and U==R|Z and len(U)==size, (f,len(U))
 if f=='resume.txt':assert U=={581,591,599,605,609}
 seen|=U
 for a in re.findall(r'^PASS u\d+: (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9',s,re.M):
  for k,v in zip('masks grouped rows terminals C9'.split(),a):T[k]+=int(v)
 for b in re.findall(r'^PASS u\d+ forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs',s,re.M):
  for k,v in zip('rank visits retry retryvisits'.split(),b):T[k]+=int(v)
assert seen==need and T['C9']+T['rank']==T['terminals']
print('PASS',dict(split),dict(T))
