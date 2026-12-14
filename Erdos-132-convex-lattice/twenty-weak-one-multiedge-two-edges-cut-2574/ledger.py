"""Finite cross-check of the three-score argument, not a geometry solver."""
from itertools import product
from collections import Counter
if not __debug__:raise RuntimeError("keep assertions enabled")

# State: leading letter, selections, missing vacant legs, missing left/right near arms.
vacancies=[(kind,j,d,0,0) for d,kind in enumerate("FAB") for j in range(3)]
occupied=[("C",0,0,x,y) for x,y in product(range(3), repeat=2)]
def tag(J):return J[0]+str(sum(J[3:]) if J[0]=="C" else J[1])
def score(J):return J[1]-J[2]+(J[0]=="C")-sum(J[3:])
def compatible(P,Q):
    a,b=tag(P),tag(Q)
    if P[0]=="C" and Q[0]=="C":return True
    if P[0]=="C":return P[4]>0 or b not in {"A2","F1","F2"}
    if Q[0]=="C":return Q[3]>0 or a not in {"A2","F1","F2"}
    for U,V in ((P,Q),(Q,P)):
        if U[1]==2 and V[1]>=1 and U[2]!=2:return False
        if tag(U)=="F2" and V[2]<2:return False
        if tag(U)=="A2" and V[2]==0:return False
    return (a,b)!=("F1","F1")

rows=Counter();initial=adjacent=all_occupied=0; adjacent_tags=Counter()
for P,Q,R in product(vacancies+occupied,repeat=3):
    jumps=P,Q,R
    r=sum(v[0]=="C" for v in jumps)
    if r not in (1,2,3):continue
    excess=sum(map(score,jumps))-2
    if excess<0:continue
    if "F2" in (tag(P),tag(R)):continue
    if r==3:
        assert 0<=excess<=1
        all_occupied+=1
        continue
    initial+=1
    assert excess<=2 # u is at most this number
    if not compatible(P,Q) or not compatible(Q,R):continue
    assert excess==0
    if "F1" in (tag(P),tag(R)):continue
    assert r==2
    if Q[0]=="C":
        left,right=(P,Q) if P[0]=="C" else (Q,R)
        assert left[4]==right[3]==0 and "C0" in (tag(left),tag(right))
        adjacent+=1
        adjacent_tags[tuple(map(tag,jumps))]+=1
        continue
    if tag(Q)=="F2":assert (P[4],R[3])==(1,1)
    rows[tuple(map(tag,jumps))]+=1
assert rows==Counter({("C1","F2","C1"):1,("C0","A1","C0"):1,
                      ("C0","F0","C0"):1,("C0","B2","C0"):1})
print("two-or-fewer occupied initial words",initial,"adjacent-occupied candidates",adjacent)
print("all-occupied candidates before geometry",all_occupied)
for row in sorted(adjacent_tags):print("adjacent",*row,adjacent_tags[row])
for row in sorted(rows):print(*row)

assert 50<64 and 42**2<64*83 and 9*400>8*441
assert 63*25>8*14**2 and 2*7**2<10**2
print('Rational direction comparisons: PASS')
