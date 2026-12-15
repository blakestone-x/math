#!/usr/bin/env python3
"""Exact asymmetric long-shore, scalar and real vacancy coverage checks."""
from fractions import Fraction as F
from itertools import combinations, product
from pathlib import Path
from hashlib import sha256
import subprocess
import sys

x=F(11,49)**2
assert x/(1-x)<F(1,15)
assert x*F(16,15)<F(1,16)
assert min(F(1,2)-F(1,2)**3,F(49,50)-F(49,50)**3)>F(3,4)*x
assert 3<F(7,4)**2 and F(15,4)<F(49,25)**2
assert F(15,2)<F(11,4)**2
assert 1/(2*F(49,50))<F(3,4)**2
assert (F(11,4)+F(3,4))/4<1
assert F(16,15)<4 and F(2,3)**2<F(3,4)
assert 2*F(49,50)**2>1
assert x/2<F(4,25)**2
assert x*F(50,49)**2/2<F(1,6)**2
assert F(55,343)<F(1,6)
assert (F(49,25)+2)/6==F(33,50)
assert F(1,12)+F(1,3)==F(5,12)
assert F(33,50)**2+F(5,12)**2<1
max_arg=F(50,49)*F(4,25)/2
assert 1/(1-max_arg**2)<F(101,100)**2
assert F(101,100)*(1+F(50,49))/2==F(9999,9800)<F(11,10)
assert F(11,10)**2/(2*F(49,50))<F(2,3)
assert F(50,49)**3/2<F(2,3)
assert (F(1,3)+F(4,25))/2+2*F(1,6)/50<F(13,50)
assert F(1,2)-F(1,2)**3/6>F(13,50)
assert 3-F(4,25)**2-F(1,49)/2>F(29,10)
assert 2>F(50,49)**2
assert (4+F(1,49))*F(2,3)<3
assert F(11,12)*F(29,10)**2>7
assert (F(1,3)+F(1,6))/2==F(1,4)
assert F(74,25)**2/4>2*F(9999,9800)**2
print("Asymmetric scale, projection, strict m-tier and ell-tier scalar checks: PASS")

prefix_count=0
for lo,hi,start,end in ((1,9,0,9),(2,10,2,11)):
    assert hi-lo==8 and end-start==9
    for i,j in combinations(range(lo,hi+1),2):
        k=j-i
        assert start<=i<j<=end
        assert k+1+(end-start-k)==10
        assert k+1+(10-1-k)==10 # full open d
        prefix_count+=1
    assert F(1,15)<F(1,12)
print("Ten-open long rank-nine upper-chord tapes:",prefix_count)

rows=set()
for beta in range(1,6):
  for retained in product(range(3,12),repeat=beta):
    R=max(retained)
    if R<8:continue
    u=18-sum(retained)-2*(5-beta)
    if not 0<=u<=4:continue
    rest=list(retained);rest.remove(R)
    rows.add((R,tuple(sorted(rest)),u,beta))
assert rows=={(10,(),0,1),(9,(),1,1),(8,(),2,1),
              (9,(3,),0,2),(8,(4,),0,2),(8,(3,),1,2),(8,(3,3),0,3)}
local=sorted((R,T[0] if T else 0,u) for R,T,u,beta in rows if beta+u<=2)
assert local==[(8,4,0),(9,0,1),(9,3,0),(10,0,0)]
for n in (25,26):
 for R,T,u,beta in rows:
  for j,b,w,i in product(range(5),repeat=4):
   if j>4 or j+i>n-20 or j+1-beta-u-b-w-i<1:continue
   assert b<=3
   if w==2:
      assert beta+u<=2 and j>=3+b+i and i<=1
      if i:assert b<=1
   if beta>=2:assert b<=2
run_checks=0
for board in ("BBB","NBB","BNB","BBN"):
    attached=[False]*4
    for j,t in enumerate(board):
        if t=="B":
           attached[j]=attached[j+1]=True
    assert attached.count(False)<=1
    for k in (2,3,4):
      for full in combinations(range(4),k):
        assert any(attached[i] for i in full)
        run_checks+=1
print("Original profiles",len(rows),"w2 local",len(local),"bare-linked full-vacancy placements",run_checks)

source=Path(__file__).with_name("verify-3221.py").read_bytes()
assert sha256(source).hexdigest()=="3d2896558ad1a093c38ccbed76ac68827b9606e38cf10b0cf59043775b957c2d"
stdout=subprocess.run([sys.executable,"-IB","-"],input=source,check=True,stdout=subprocess.PIPE).stdout.decode()
found=[line for line in stdout.splitlines() if line.startswith(("profile 5 ","signed rows 5 "))]
assert {f"profile 5 {R} {T} {u} 2" for R,T,u in local}=={
    line for line in found if line.startswith("profile ") and line.endswith(" 2")}
expected=[
    "signed rows 5 25 total 3160 joint 744 supported layouts 191936 graph nodes 0 AA maximum 5",
    "signed rows 5 26 total 3160 joint 2388 supported layouts 6398976 graph nodes 479685 AA maximum 5",
]
assert [line for line in found if line.startswith("signed ")]==expected
assert stdout.splitlines()[-1]=="Exact H20 signed bounds and joint outside role limits: PASS"
for line in expected:
    print("3221 immutable replay:",line)
print("Exact five-component H20 8/10 third-rank attachment checks: PASS")
