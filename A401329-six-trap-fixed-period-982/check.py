#!/usr/bin/env python3
from fractions import Fraction as F
from math import prod,isqrt
from array import array
import json

def prime(n):
 return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def nextp(n):
 n+=2
 while not prime(n): n+=2
 return n

def bound(word):
 stack=[[(3,False)]*len(word)]; upper=F(0); leaves=states=maxp=0
 while stack:
  box=stack.pop(); states+=1
  ints=[]
  for t,(p,fixed) in zip(word,box):
   a=F(3,2)-F(1,p) if t=='E' else F(1,2)+F(1,p)
   ints.append((a,a) if fixed else ((a,F(3,2)) if t=='E' else (F(1,2),a)))
  lo=prod(v[0] for v in ints); hi=prod(v[1] for v in ints)
  if hi<1: leaves+=1;continue
  if lo>1:
   b=(F(3,2)**len(word)-1)/(lo-1);upper=max(upper,b);leaves+=1;continue
  assert not all(f for p,f in box), (word,box,lo,hi)
  i=max((i for i,(p,f) in enumerate(box) if not f),key=lambda i:ints[i][1]-ints[i][0]);p=box[i][0];maxp=max(maxp,p)
  b=box[:];b[i]=(p,True);stack.append(b)
  b=box[:];b[i]=(nextp(p),False);stack.append(b)
 return {'word':word,'states':states,'leaves':leaves,'max_split_prime':maxp,'bound':str(upper),'floor':int(upper)}

if __name__=='__main__':
 reports=[bound(w) for w in ['EEO','EOO']]
 print(json.dumps(reports,indent=2),flush=True)
 limit=max(x['floor'] for x in reports); N=(9*limit)//4+2
 # Independent direct dynamics: smallest-factor sieve; no affine branch logic.
 spf=array('I',[0])*(N+1)
 for p in range(2,N+1):
  if not spf[p]:
   spf[p]=p
   if p<=isqrt(N):
    for j in range(p*p,N+1,p):
     if not spf[j]:spf[j]=p
 def T(n):return n+n//spf[n]-(n+1)//spf[n+1]
 cycles=set()
 for a in range(4,limit+1,2):
  b=T(a);c=T(b)
  if T(c)==a and len({a,b,c})==3:
   z=(a,b,c);cycles.add(min(z[i:]+z[:i] for i in range(3)))
 print('DIRECT_BOUND',limit,'SIEVE',N,'PERIOD3',sorted(cycles),flush=True)
 assert cycles=={(5182,7700,8983)}
 for z in cycles:
  for a in z:
   def D(n):return max(d for d in range(1,n) if n%d==0)
   assert a+D(a)-D(a+1)==T(a)
 print('PASS: unique exact period-three cycle, independently checked by explicit divisor enumeration')
