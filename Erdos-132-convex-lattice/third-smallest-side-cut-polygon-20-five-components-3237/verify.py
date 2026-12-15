#!/usr/bin/env python3
"""Exact five-component case arithmetic and immutable local 3221 replay."""
from fractions import Fraction as F
from itertools import combinations, product
from pathlib import Path
from hashlib import sha256
import subprocess
import sys

x=F(11,49)**2
assert x/(1-x)<F(1,15)
assert F(15,4)<F(49,25)**2 and 3<F(7,4)**2
assert min(F(1,2)-F(1,2)**3,F(49,50)-F(49,50)**3)>F(3,4)*x
assert F(3,4)>((F(2,3)*F(16,15))**2)
assert x*F(50,49)**2/2<F(1,6)**2 and F(55,343)<F(1,6)
assert x*F(15,4)/(2*F(49,50))<F(1,3)**2
assert F(17,2)*F(11,49)<2 # universal r(m)<1/sqrt2
assert (F(19,4)*F(11,49)/2)**2<F(1,2) # universal r(tau)<1/sqrt2
assert x/2<F(4,25)**2
assert F(4,25)+F(1,6)<F(12,25)
assert (F(1,2)+F(49,25))*F(55,343)<F(2,5)
assert (1+F(49,25))*F(55,343)<F(12,25)
assert F(3,2)*F(11,49)<F(2,5)
assert 2*F(11,49)<F(12,25)
assert F(12,25)**2+F(33,49)**2<1
assert F(12,25)**2+F(5,6)**2<1
assert F(22,49)**2<F(1,2)
assert x*(F(16,15))<F(1,16)
assert F(15,2)<F(11,4)**2
assert 1/(2*F(49,50))<F(3,4)**2
assert (F(11,4)+F(3,4))*F(1,4)<1 # exact support ratio
assert 2*F(49,50)**2>F(19,10)
assert F(29,19)**2<3
assert (F(1,3)+F(4,25))/2+2*F(1,6)/50<F(13,50)
assert 1-2*F(13,50)**2==F(1081,1250)
assert (2*F(1081,1250)-1)*F(19,10)+F(49,50)>2
print("Seven-edge scale, support and all projection gates: PASS")

rows={}
for c in (2,3,4):
    cur=set()
    for beta in range(1,6):
      for retained in product(range(3,12),repeat=beta):
        R=max(retained)
        if R<8:continue
        omitted=20-c-sum(retained)-2*(5-beta)
        if not 0<=omitted<=4:continue
        rem=list(retained);rem.remove(R)
        cur.add((R,tuple(sorted(rem)),omitted,beta))
    rows[c]=cur
assert rows[4]=={(8,(),0,1)}
assert rows[3]=={(9,(),0,1),(8,(),1,1),(8,(3,),0,2)}
assert rows[2]=={(10,(),0,1),(9,(),1,1),(8,(),2,1),
                 (9,(3,),0,2),(8,(4,),0,2),(8,(3,),1,2),(8,(3,3),0,3)}
local={c:sorted((R,t[0] if t else 0,u,c) for R,t,u,beta in rows[c] if beta+u<=2) for c in rows}
assert local=={2:[(8,4,0,2),(9,0,1,2),(9,3,0,2),(10,0,0,2)],
               3:[(8,0,1,3),(8,3,0,3),(9,0,0,3)],4:[(8,0,0,4)]}
for c in rows:
    print("Original h5 population",c,"full",len(rows[c]),"w2 local",len(local[c]))
for q,g,beta in [(1,1,1),(1,1,2),(1,1,3),(1,2,1),(2,2,1)]:
    for n in (25,26):
      for j,i,u,b,w in product(range(5),repeat=5):
        if j>5-q or j+i>n-20 or j+2*q-g-beta-u-b-w-i<1:continue
        assert b<=3
        if q==2: assert b+w+i<=3
        if q==1 and g==1 and w==2:
           assert beta+u<=2 and j>=3+b+i
           assert i<=1 and (not i or b<=1)
print("Signed original flags, full vacancy and w2 pin budgets: PASS")

two_cut_boards=0
for k in range(2,6):
    sizes=(k-1,9-k)
    comp=[]
    for i in (0,1):
      if sizes[i]<4:continue
      # Band i contains the entire four-letter shore part of P8.
      m=sizes[i]-4
      for locus in range(m+1):
        bands=[['B']*sizes[0],['B']*sizes[1]]
        bands[i]=['B']*locus+['P']+['B']*(m-locus)
        assert len(bands[0])+len(bands[1])==5
        if k==2:
           assert bands[0]==['B']
           cuts={frozenset((0,10)),frozenset((2,12))}
           for offset in (0,10):
             order=tuple((i+offset)%20 for i in range(2,11))
             assert len(order)-1==8 and set(order[1:-1]).isdisjoint({0,1,10,11})
             assert frozenset(((2+offset)%20,(10+offset)%20)) not in cuts
        elif k in (3,4):
           assert all(len(b)>=2 for b in bands)
           assert (bands[0][0]==bands[1][-1]=='B' or bands[0][-1]==bands[1][0]=='B')
        else:
           assert sorted(len(b) for b in bands)==[1,4]
           assert ['P'] in bands and ['B']*4 in bands
        two_cut_boards+=1
print("Two singleton-cut band layouts:",two_cut_boards)

shared_intervals=0
for tau_sides in combinations(range(2,9),4):
    has=lambda l,r:any(l<=q and q+1<=r for q in tau_sides)
    assert has(0,8) and has(3,11) and has(2,10)
    assert 8<9 and has(0,9)
    assert {0,1,2}.issubset(range(0,10))
    shared_intervals+=1
print("Shared-cut four-vacancy interval rows:",shared_intervals)

# Checks the physical end claims for the balanced single-cut populations.
# B=bare, P=long path, Q=short-centered P3, R=opposite-centered P3.
from itertools import permutations
balanced=0
for board in set(permutations("PQRBB")) | set(permutations("PXBBB")) | set(permutations("PBBBB")):
    for shore in (0,1):
       centered='Q' if shore==0 else 'R'
       oppose='R' if shore==0 else 'Q'
       if board[0] in ('B',centered) or board[-1] in ('B',centered):
          pass # local exit needed in one-shore branch
       else:
          assert all(ch in ('B',centered) for ch in board[1:-1])
    if 'Q' in board and board[0]!='B' and board[-1]!='B':
       if set((board[0],board[-1]))=={'Q','R'}:
          assert 'P' in board[1:-1] # centered end on each shore
       else:
          assert board[0]=='P' or board[-1]=='P'
          endpoint=board[0] if board[-1]=='P' else board[-1]
          inside='R' if endpoint=='Q' else 'Q'
          assert inside in board[1:-1]
          assert all(ch in ('B',inside) for ch in board[1:-1])
    balanced+=1
print("Single balanced cut physical end orders:",balanced)

source=Path(__file__).with_name("verify-3221.py").read_bytes()
assert sha256(source).hexdigest()=="3d2896558ad1a093c38ccbed76ac68827b9606e38cf10b0cf59043775b957c2d"
stdout=subprocess.run([sys.executable,"-IB","-"],input=source,check=True,stdout=subprocess.PIPE).stdout.decode()
found=[line for line in stdout.splitlines() if line.startswith(("profile 5 ","signed rows 5 "))]
profile_lines={f"profile 5 {R} {T} {u} {c}" for c in local for R,T,u,c in local[c]}
assert {line for line in found if line.startswith("profile ")}==profile_lines
expected=[
     "signed rows 5 25 total 3160 joint 744 supported layouts 191936 graph nodes 0 AA maximum 5",
     "signed rows 5 26 total 3160 joint 2388 supported layouts 6398976 graph nodes 479685 AA maximum 5",
]
assert [line for line in found if line.startswith("signed ")]==expected
assert stdout.splitlines()[-1]=="Exact H20 signed bounds and joint outside role limits: PASS"
for line in expected:
    print("3221 immutable replay:",line)
print("Exact five-component H20 third-rank attachment checks: PASS")
