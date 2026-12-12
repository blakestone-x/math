"""Direct fixed points and transpositions in increasing order of least label."""
import argparse
from pathlib import Path
from math import isqrt
p=argparse.ArgumentParser()
p.add_argument('--max',type=int,default=100)
p.add_argument('--bfile',type=Path)
a=p.parse_args(); M=a.max
D=[0]*(M+1);D[0]=1
def rec(w,last,forbidden):
 for r in range(last+1,isqrt(M-w)+1):
  if forbidden>>r&1:continue
  z=w+r*r; D[z]+=1; rec(z,r,forbidden)
  for s in range(r+1,(M-w)//(2*r)+1):
   if forbidden>>s&1:continue
   z=w+2*r*s; D[z]+=1; rec(z,r,forbidden|(1<<s))
rec(0,0,0)
if a.bfile:
 vals={int(x[0]):int(x[1]) for l in a.bfile.read_text().splitlines() if l.strip() and not l.lstrip().startswith('#') for x in [l.split()]}
 common=[i for i in range(M+1) if i in vals]
 assert common and all(D[i]==vals[i] for i in common)
 print('PASS canonical values',len(common),min(common),max(common))
print('PASS independent fixed points and transpositions through',M)
print(D)
