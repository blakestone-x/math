"""Enumerate partitions by (size, multiplicity) pairs, not by cycles."""
from collections import defaultdict
from pathlib import Path
import argparse
P=argparse.ArgumentParser(); P.add_argument('M',type=int,nargs='?',default=80)
P.add_argument('--tables',type=Path); args=P.parse_args(); M=args.M
names=('A098859','A114640','A403230')
C={k:[0]*(M+1) for k in names}
for k in names:C[k][0]=1
counts=defaultdict(int)
D={}
def rec(total,part,labels,mult):
 for p in range(part+1,M-total+1):
  for m in range(1,(M-total)//p+1):
   if mult>>m&1:continue
   t=total+p*m; L=labels|(1<<p); R=mult|(1<<m)
   D[p]=m; C['A098859'][t]+=1; counts[len(D)]+=1
   if L==R:
    C['A114640'][t]+=1
    u=p;k=0
    while True:
     u=D[u];k+=1
     if u==p:break
    if k==len(D):C['A403230'][t]+=1
   rec(t,p,L,R)
   del D[p]
rec(0,0,0,0)
for k in names:
 if args.tables:
  rows={}
  for line in (args.tables/('b'+k[1:]+'.txt')).read_text().splitlines():
   if line.strip() and not line.lstrip().startswith('#'):
    n,v=map(int,line.split()[:2]); rows[n]=v
  tested=[n for n in range(M+1) if n in rows]
  assert tested and all(C[k][n]==rows[n] for n in tested),[(n,C[k][n],rows[n]) for n in tested if C[k][n]!=rows[n]]
  print(k,'PASS canonical',len(tested),'values',min(tested),max(tested))
print('PASS independent size/multiplicity enumeration through',M,'by support',sorted(counts.items()))
