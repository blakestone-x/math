#!/usr/bin/env python3
"""Balanced one-tau-shore h3/h4 exact arithmetic and physical roles."""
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
assert (Q(97,50)+1)*Q(19,100)<Q(14,25)
assert Q(14,25)**2+Q(19,50)**2<1
print("Exact six-heading scales, support and strict two-step tier checks: PASS")

for h in (3,4):
    seen=set()
    w2=set()
    least=100
    for beta in range(1,h):
      for orders in product(range(3,16),repeat=beta):
        R=max(orders)
        if R<8:continue
        u=18-sum(orders)-2*(h-beta)
        if not 0<=u<=h-1-beta:continue
        ordered=tuple(sorted(orders,reverse=True))
        k=sum((r+1)//3 for r in orders)+h-beta
        assert k>=6
        least=min(least,k)
        seen.add((ordered,u))
        if beta+u+2<=h-1:
           w2.add((ordered,u))
    if h==3:assert not w2
    else:assert w2=={((12,),0)} and (12//2)+(h-1)==9
    print("Original population h",h,"candidate rows",len(seen),"minimum induced",least,"w2 symmetric rows",len(w2))
    tested=0
    for mid in product("BN",repeat=h-2):
        beta=2+mid.count("N")
        if beta>h-1:continue
        attached=[False]*(h-1)
        for j,s in enumerate(mid):
            if s=="B":attached[j]=attached[j+1]=True
        assert attached.count(False)<=1
        for k in range(2,h):
            for full in combinations(range(h-1),k):
                assert any(attached[j] for j in full)
                tested+=1
    print("Bare-linked physical case rows h",h,"count",tested)

rank_rows=0
for tau in range(1,9):
  for l,r in combinations(range(11),2):
    if (l,r)==(0,10) or not(l<=tau<tau+1<=r):continue
    k=r-l
    allow=(0,9) if r<=9 else (1,10)
    assert allow[0]<=l<r<=allow[1]
    assert 3+k-1==11-(9-k)==k+2
    rank_rows+=1
tau_boards=[]
for h in (3,4):
    k=0
    for tau in combinations(range(1,9),h-1):
       assert any(0<=t<t+1<=8 for t in tau)
       assert any(2<=t<t+1<=10 for t in tau)
       k+=1
    tau_boards.append(k)
assert tau_boards==[28,56]
print("Balanced shore ranks",rank_rows,"one-shore exit anchor choices",*tau_boards)

source=Path(__file__).with_name("verify-3221.py").read_bytes()
assert sha256(source).hexdigest()=="3d2896558ad1a093c38ccbed76ac68827b9606e38cf10b0cf59043775b957c2d"
out=subprocess.run([sys.executable,"-IB","-"],input=source,check=True,stdout=subprocess.PIPE).stdout.decode()
assert "profile 4 12 0 0 2" in out.splitlines()
expected=[
    "signed rows 4 25 total 240 joint 40 supported layouts 33600 graph nodes 0 AA maximum 2",
    "signed rows 4 26 total 240 joint 168 supported layouts 863232 graph nodes 11183 AA maximum 2",
]
assert [line for line in out.splitlines() if line.startswith("signed rows 4 ")]==expected
assert out.splitlines()[-1]=="Exact H20 signed bounds and joint outside role limits: PASS"
for line in expected:print("3221 immutable replay:",line)
print("Exact balanced single-tau-shore h3/h4 checks: PASS")
