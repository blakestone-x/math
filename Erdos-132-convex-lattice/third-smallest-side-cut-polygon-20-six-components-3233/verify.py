#!/usr/bin/env python3
"""Exact scalar and original-shore checks; unchanged 3221 certificate replay."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
from hashlib import sha256
import subprocess
import sys

# Scale and mark bounds (the formula for the cosine is in the proof).
assert 2 > F(238,169)**2
assert (F(576,169)-2) == F(238,169)
assert (1-F(12,13))/2 == F(1,26)
assert F(1,26)/(1-F(1,26)) == F(1,25)
assert 3 < F(7,4)**2
assert F(15,4) < F(49,25)**2
assert min(F(1,2)-F(1,2)**3, F(49,50)-F(49,50)**3) > F(3,104)
assert F(3,104) == 6*F(1,26)/8
assert F(3,4) > ((F(2,3)*F(26,25))**2)

# Exact constants used in the two vacancy tiers and span comparison.
assert 2*F(49,50)**2>F(19,10)
assert 2*F(49,50)>F(19,10)
assert F(50,49)**2/52<F(29,200)**2
assert F(25,49*26)<F(29,200)**2
assert F(1,52)<F(7,50)**2
assert 2*F(29,200)==F(29,100)
assert 3*F(29,100)/2==F(87,200)
assert 4*(1-F(87,200)**2)>F(7,4)**2
assert 1+F(10,19)<F(7,4)
assert (F(29,100)+F(29,200))/2<F(9,40)
assert (F(29,100)+F(7,50))/2==F(43,200)
assert F(43,200)+2*F(29,200)/50<F(9,40)
assert 1-2*F(9,40)**2==F(719,800)
assert (2*F(719,800)-1)*F(19,10)+F(49,50)>2
print("Scale, support, reflection-tier and alternating-span scalar checks: PASS")

def contains(L,R,start):
    return L <= start and start+1 <= R

def one_end(L,R):
    return 0 <= L < R <= 10 and (L,R)!=(0,10)

rank_rows=0
for anchor in range(1,9):
  for L in range(11):
    for R in range(L+1,11):
      if not (one_end(L,R) and contains(L,R,anchor)):continue
      reach=(0,9) if R<=9 else (1,10)
      assert reach[0]<=L<R<=reach[1]
      lo=3+R-L-1
      hi=11-(9-(R-L))
      assert lo==hi==R-L+2
      rank_rows+=1

rotation_intervals=rotation_moves=0
for start in range(1,7):
    initial=set(range(start,start+3))
    agenda=[(start,start+3)]
    seen=set()
    while agenda:
      L,R=agenda.pop()
      if (L,R) in seen:continue
      seen.add((L,R))
      t=R-L
      if t==10:continue
      assert one_end(L,R) and t>=3
      if L>0:
        paths=[(L-1,R-2),(L-1,R-1),(L,R-1),(L,R)]
        assert [b-a for a,b in paths]==[t-1,t,t-1,t]
        assert all(one_end(a,b) and any(contains(a,b,q) for q in initial) for a,b in paths)
        agenda.append((L-1,R))
        rotation_moves+=1
      if R<10:
        paths=[(L+2,R+1),(L+1,R+1),(L+1,R),(L,R)]
        assert [b-a for a,b in paths]==[t-1,t,t-1,t]
        assert all(one_end(a,b) and any(contains(a,b,q) for q in initial) for a,b in paths)
        agenda.append((L,R+1))
        rotation_moves+=1
    assert (0,10) in seen
    rotation_intervals+=len(seen)
    for k in range(1,10):
       assert any(one_end(i,i+k) and any(contains(i,i+k,q) for q in initial) for i in range(11-k))

def steps(a,b):
    x=(a-b)%19
    return min(x,19-x)
for t in range(1,9):
    j=t+10
    assert [steps(t,j),steps(t+1,j)]==[9,9]
    left=[steps(i,j) for i in range(t)]
    right=[steps(i,j) for i in range(10,t+1,-1)]
    assert left==list(range(9-t,9))
    assert right==list(range(t,9))
    assert {7,8}<=set(left) or {7,8}<=set(right)
assert 19-15==4 and 19-17==2 and 0<2<4<F(19,2)
print(f"Original shore rank intervals {rank_rows}; rotations {rotation_intervals} / {rotation_moves}; all eight radial pivot indices: PASS")

tag_totals=[]
for split in range(6):
    # split is the number of vacancies before the sole nonbare component
    # in the path indexed from the occupied cut; 0,5 give one whole run.
    links={j for j in range(4) if j+1!=split}
    assert any(j in links and j+1 in links for j in range(3))
    count=0
    for tags in product((1,2,3),repeat=5): # 1,2,3 record tau shores A,B,AB.
        if any(tags[j]&tags[j+1] for j in links):continue
        assert any(j in links and j+1 in links and
                   (tags[j:j+3] in ((1,2,1),(2,1,2))) for j in range(3))
        for j in range(5):
           if tags[j]==3:
              assert j not in links and j-1 not in links
        count+=1
    tag_totals.append(count)
print("Five-vacancy ordered tau-tag masks by nonbare position:",*tag_totals)

# The byte-exact public verifier is intentionally neither edited nor
# rerun with weaker predicates. Its only h6 profile is the proved original
# P8+5-edge profile; the theorem checks the local transport of every gate.
source=Path(__file__).with_name("verify-3221.py").read_bytes()
assert sha256(source).hexdigest()=="3d2896558ad1a093c38ccbed76ac68827b9606e38cf10b0cf59043775b957c2d"
stdout=subprocess.run([sys.executable,"-IB","-"],input=source,check=True,stdout=subprocess.PIPE).stdout.decode()
expected=[
    "profile 6 8 0 0 2",
    "signed rows 6 25 total 3750 joint 1360 supported layouts 43520 graph nodes 320 AA maximum 7",
    "signed rows 6 26 total 4158 joint 3352 supported layouts 4945152 graph nodes 440768 AA maximum 7",
]
found=[line for line in stdout.splitlines() if line.startswith(("profile 6 ","signed rows 6 "))]
assert found==expected
assert stdout.splitlines()[-1]=="Exact H20 signed bounds and joint outside role limits: PASS"
for line in found:
    print("3221 immutable replay:",line)
print("Exact six-component rank-three, H20 attachment checks: PASS")
