"""Literal oriented cycles, start fixed at the smallest label."""
from math import isqrt
from collections import Counter
import argparse
p=argparse.ArgumentParser(); p.add_argument('--max',type=int,default=90); p.add_argument('--bfile'); a=p.parse_args()
M=a.max
out=[0]*(M+1);out[0]=1
counts=Counter()
for low in range(1,isqrt(M)+1):
 out[low*low]+=1
 def visit(last,mask,partial,k):
  for v in range(low+1,(M-partial)//(last+low)+1):
   if mask>>v&1: continue
   s=partial+v*last
   if s+v*low>M:continue
   out[s+v*low]+=1
   counts[k+1]+=1
   visit(v,mask|(1<<v),s,k+1)
 visit(low,1<<low,0,1)
for n in range(1,M+1,2): assert out[n]%2==(isqrt(n)**2==n)
if a.bfile:
 rows={}
 for l in open(a.bfile):
  if l.strip() and not l.startswith('#'):
   i,n=map(int,l.split()[:2]);rows[i]=n
 common=[i for i in range(M+1) if i in rows]
 assert common and all(out[i]==rows[i] for i in common),[(i,out[i],rows[i]) for i in common if out[i]!=rows[i]]
 print('PASS canonical values:',len(common),min(common),max(common))
print('PASS literal oriented cycles through',M,'by lengths',sorted(counts.items()))
print(out)
