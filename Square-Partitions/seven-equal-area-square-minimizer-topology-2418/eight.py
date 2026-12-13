#!/usr/bin/env python3
"""Eight retained chambers: integer bounds for all mass and wall choices."""
from pathlib import Path
from math import isqrt
from itertools import combinations,combinations_with_replacement,product
from functools import lru_cache
import json,sys
from hashlib import sha256

HERE=Path(__file__).resolve().parent
NAME='seven-equal-area-square-bounds-and-connected-topology-2406'
BASE=HERE.parent/NAME
if not BASE.is_dir():BASE=HERE.parent.parent/'freeze_2406'/NAME
sys.path.insert(0,str(BASE))
from check import D,hull
from graphs import graphs,parts
from upper import pi,F

N=7000;A=1000;T=3280800
PI=314159265
assert D==10**6 and PI<pi.lo*10**8
BOX=tuple(product((273,500),(0,42),(0,14)))
FLOOR={4:(160,140,150,135),5:(206,188,195,183),6:(250,232,240,227)}

def rad(u):
 return isqrt(PI*u*D**2//(10**8*N))

def saving(t,e):
 assert 9*e*D%N==0
 return rad(t)//7+9*e*D//N

def direct(m,b,x,t,e):
 y=t+e
 if m==2:
  assert b!=3
  return rad([A-y,x,A-x-y][b])
 assert m==3
 u=x if b&1 else A-y
 v=A-x-y if b&2 else A-y
 return (rad(u)+rad(v)+rad(u+v))//2

def masks():
 for count in range(2,8):
  for ms in combinations_with_replacement(range(2,7),count):
   if sum(ms)!=7+count:continue
   for i,j in product(range(-1,count),repeat=2):
    flags=tuple(int(k==i)+2*int(k==j) for k in range(count))
    if any(m==2 and b==3 for m,b in zip(ms,flags)):continue
    yield ms,flags

def weak_words(k):
 def rep(c):return min(t[i:]+t[:i] for t in (c,c[::-1]) for i in range(k))
 return sorted({rep(c) for c in parts(k,4)})

def blocks():
 for m in range(4,9):
  for h in range(3):
   for c in weak_words(m-h):
    for bit in ((3,) if m==8 else range(4)):
     yield m,h,c,bit

def masses(m,bit,x,t,e):
 # Prefix-minimizing list. A singleton receives no negative error.
 y=t+e
 b=[]
 if bit&1:b.append(x)
 if bit&2:b.append(A-x)
 b.extend([A]*(m-len(b)-1))
 b.append(N-sum(b))
 b[int(bool(bit&1))]-=y
 b[-1]+=y
 assert min(b)>0 and sum(b)==N
 return sorted(b)

def target(m,bit,x,t,e):
 if m<7:return FLOOR[m][bit]*10000
 add=saving(t,e)
 if m==7:add+=min(direct(2,k,x,t,e) for k in (0,1,2) if not (bit&k))
 return T-add

def test(m,h,c,bit,bodies):
 K=[hull(P) for P in bodies]
 assert len(K)==m and len(c)==m-h and sum(c)==4
 wall=[[] for _ in range(4)];start=0
 for i,p in enumerate(c):
  for s in range(start,start+p+1):wall[s%4].extend((-y,x,y,-x)[s%4] for x,y in K[i])
  start+=p
 charge=sum(max(s) for s in wall)
 coeff=sorted([sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1])) for P in K],reverse=True)
 assert min(coeff)>=0
 gaps=[]
 for x,t,e in BOX:
  mass=masses(m,bit,x,t,e)
  value=sum(isqrt(2*b*w//N) for b,w in zip(mass,coeff))-charge
  gaps.append(value-target(m,bit,x,t,e))
 allowed=frozenset((i,j) for i,j in combinations(range(m),2)
            if all((x-u)**2+(y-v)**2<=D**2 for x,y in K[i] for u,v in K[j]))
 return min(gaps),allowed

def rowkey(m,h,c,bit):
 return str(m)+str(h)+str(bit)+':'+''.join(map(str,c))

@lru_cache(None)
def rooted(k,h):
 return tuple(map(frozenset,graphs(k,h)))

REPLACEMENTS=[
 [61,"700:0010111","8323e1d524aebd3846430a759843b97a37ee531fdd66652e9defb0e22a3397f6"],
 [73,"700:0011011","b3bd25354ede190da96563e7627a1d9e69ee69d2daf797a7d017e3d994f5da1b"],
 [77,"700:0101011","c2bacdd0788430cb91b2fef70e51843005ac6c8d2947c0a4d3d76c86b416bb2f"],
 [141,"710:011011","50037c642dbc6c898b24b7bdc44a925463157c6d2459d860d020263970d8136f"],
]

def check_replacements():
 rows=(HERE/'big7.jsonl').read_bytes().splitlines(keepends=True)
 assert len(rows)==184
 for line,key,digest in REPLACEMENTS:
  row=rows[line-1]
  k,sets=json.loads(row)
  assert k==key and len(sets)==1 and sha256(row).hexdigest()==digest
 print('PASS: four corrected seven-group list digests.')

def main():
 if not __debug__:raise RuntimeError('Enable assertions')
 check_replacements()
 nsum=0;lowest=10**10
 for ms,flags in masks():
  for x,t,e in BOX:
   value=saving(t,e)+sum(direct(m,b,x,t,e) if m<=3 else 10000*FLOOR[m][b]
                       for m,b in zip(ms,flags))
   assert value>=T
   nsum+=1;lowest=min(lowest,value)
 print('PASS: multiple-component sums without a seven-group component',nsum,'minimum',lowest)
 for m0 in range(4,9):
  n=0;nc=0;npoly=0;mingap=10**10
  rows=iter((HERE/('big%d.jsonl'%m0)).read_text().splitlines())
  for m,h,c,bit in blocks():
   if m!=m0:continue
   key,sets=json.loads(next(rows))
   assert key==rowkey(m,h,c,bit) and sets
   allowed=[]
   for body in sets:
    gap,E=test(m,h,c,bit,body)
    assert gap>=0,(key,gap)
    allowed.append(E)
    npoly+=1;mingap=min(mingap,gap)
   if m<8:assert any(len(E)==m*(m-1)//2 for E in allowed)
   else:
    for G in rooted(m-h,h):
     assert any(G<=E for E in allowed)
     nc+=1
   n+=1
  assert next(rows,None) is None
  print('groups',m0,'blocks',n,'body lists',npoly,'rooted graph checks',nc,'least margin',mingap)
 print('PASS: all large satellite cases.')
if __name__=='__main__':main()
