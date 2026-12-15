#!/usr/bin/env python3
"""Exact shared-staircase, six-heading scalar and local role replay."""
from fractions import Fraction as Q
from itertools import combinations, product
from pathlib import Path
from hashlib import sha256
import subprocess
import sys

# (2-sqrt(3))/4<67/1000 is equivalent to sqrt(3)>433/250.
assert Q(433,250)**2<3
x=Q(67,1000)
assert 1/(1-x)<Q(27,25)
assert 3<Q(7,4)**2 and Q(15,4)<Q(97,50)**2
assert min(Q(1,2)-Q(1,2)**3,Q(97,100)-Q(97,100)**3)>3*x/4
assert 2*Q(97,100)**2>1
assert x/2<Q(23,125)**2
assert x*Q(100,97)**2/2<Q(19,100)**2
assert x/(2*Q(97,100))<Q(19,100)**2
assert (Q(97,50)+2)*Q(19,100)<Q(3,4)
assert Q(19,200)+Q(19,50)==Q(19,40)
assert Q(3,4)**2+Q(19,40)**2<1
a=Q(100,97)*Q(23,125)/2
assert 1/(1-a*a)<Q(101,100)**2
assert Q(101,100)*(1+Q(100,97))/2==Q(19897,19400)<Q(11,10)
assert Q(11,10)**2/(2*Q(97,100))<Q(2,3)
assert Q(100,97)**3/2<Q(2,3)
assert 3-Q(23,125)**2-Q(3,97)/2>Q(29,10)
assert (Q(19,50)+Q(23,125))/2+2*Q(19,100)*Q(3,100)<Q(3,10)
assert Q(1,2)-Q(1,2)**3/6>Q(3,10)
assert Q(100,97)**2<2
assert (4+Q(3,97))*Q(2,3)<3
assert Q(11,12)*Q(29,10)**2>7
assert (Q(19,50)+Q(19,100))/2<Q(3,10)
assert Q(147,50)**2/4>2*Q(19897,19400)**2
assert x*Q(27,25)<Q(11,40)**2
assert Q(15,2)<Q(11,4)**2 and 1/(2*Q(97,100))<Q(3,4)**2
assert (Q(11,4)+Q(3,4))*Q(11,40)<1
assert (Q(97,50)+2)*Q(19,100)<Q(3,4)
assert Q(19,200)+Q(19,50)==Q(19,40)
assert Q(3,4)**2+Q(19,40)**2<1
assert (Q(97,50)+Q(1,2))*Q(19,100)<Q(1,2)
assert Q(1,2)**2+Q(19,50)**2<1
print("Exact six-heading local support, exit rays and two-step tiers: PASS")


def paths(a,b,k,r=0,s=0):
    pos=(r,s)
    if pos==(a-1,b-1):
       yield (pos,)
       return
    for dr,ds in ((1,0),(0,1),(1,1)):
       i,j=r+dr,s+ds
       if i<a and j<b and k+j-i in (9,10):
          for tail in paths(a,b,k,i,j):yield (pos,)+tail

def forced(seq,a,b,k):
    roles=set(seq)
    for r,s in seq:
       cell=k+s-r
       needed=(((r-1,s),(r,s+1)) if cell==9 else ((r+1,s),(r,s-1)))
       for rr,ss in needed:
          if 0<=rr<a and 0<=ss<b and (rr,ss) not in roles:return False
    return True

valid=[]
candidates=0
for c in range(3,7):
 for a in range(1,c):
   b=c-a
   for k in (9,10):
    for seq in paths(a,b,k):
       candidates+=1
       if not forced(seq,a,b,k):continue
       assert len(seq)==c-1
       assert all(abs(r-R)+abs(s-S)==1 for (r,s),(R,S) in zip(seq,seq[1:]))
       spans=[k+s-r for r,s in seq]
       assert set(spans)=={9,10} and all(u!=v for u,v in zip(spans,spans[1:]))
       assert k-a>=4 and 20-k-b>=4
       if spans[0]==9:
          assert (19-k,18-k)==(10,9)
          assert all(k-r<9 for r in range(1,a)) # no repeated short prefix unit to Z_0
       else:
          assert seq[1]==(1,0)
          assert (k-1,k-2)==(9,8)
          long=[(k+i)%20 for i in range(1,11)]
          assert long[-2:]==[19,0] # first source near side W G_0 outside next 9-cut
       last=a-1; end=k+b-1
       if spans[-1]==9:
          assert (last-(end+1))%20==10 and (last-(end+2))%20==9
          assert all(k+s-last<9 for s in range(b-1))
       else:
          assert seq[-2]==(last,b-2)
          assert (end-a,end-(a+1))==(9,8)
          long=[(end-1+i)%20 for i in range(1,11)]
          assert long[:2]==[end,end+1] # last source near side Z_(b-1) S inside prior 9-cut long
       valid.append((c,a,b,k,tuple(spans)))
assert len(valid)==8
for c in range(3,7):assert len([s for s in valid if s[0]==c])==2
print("Ordered 9/10 cut paths",candidates,"actual forced staircases",len(valid))

links=0
for mid in ("BB","NB","BN"):
   attached=(mid[0]=="B", "B" in mid, mid[1]=="B")
   for j in (2,3):
      for full in combinations(range(3),j):
         assert any(attached[i] for i in full)
         links+=1
assert links==12
print("Real full-vacancy bare-link rows:",links)

source=Path(__file__).with_name("verify-3221.py").read_bytes()
assert sha256(source).hexdigest()=="3d2896558ad1a093c38ccbed76ac68827b9606e38cf10b0cf59043775b957c2d"
out=subprocess.run([sys.executable,"-IB","-"],input=source,check=True,stdout=subprocess.PIPE).stdout.decode()
assert {line for line in out.splitlines() if line.startswith("profile 4 ")}=={
      f"profile 4 {14-c} 0 0 {c}" for c in range(2,7)}
expected=[
    "signed rows 4 25 total 240 joint 40 supported layouts 33600 graph nodes 0 AA maximum 2",
    "signed rows 4 26 total 240 joint 168 supported layouts 863232 graph nodes 11183 AA maximum 2",
]
assert [line for line in out.splitlines() if line.startswith("signed rows 4 ")]==expected
assert out.splitlines()[-1]=="Exact H20 signed bounds and joint outside role limits: PASS"
for line in expected:print("3221 immutable replay:",line)
print("Exact four-component sole shared staircase tau attachment checks: PASS")
