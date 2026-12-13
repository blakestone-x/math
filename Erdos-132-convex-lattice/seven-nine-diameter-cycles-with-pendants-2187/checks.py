"""Reproduce short-core arithmetic and combinatorial projections.

Run with python3 checks.py; no imports outside the standard library.
This does not decide geometric realizability or replace the analytic proof.
"""
from fractions import Fraction as Q
from itertools import combinations

def c(x):
    return 1-x*x/2+x**4/24-x**6/720
def slo(x):
    return x-x**3/6
def shi(x):
    return slo(x)+x**5/120

pi = Q(355, 113)  # upper bound
D = Q("1.18")
assert 1/(2*c(pi/8)-1)<D
assert 1/(2*c(pi/10)-1)<Q("1.109")
assert 4>3*Q('1.109')**2
assert Q("2.16")**2*D*(D-1)<1
assert 3*D**2*(Q("1.5")-Q("1.08"))**2<1
assert pi/6 + (D-1)*(Q("1.5")-1/(2*D))<Q(".72")
assert c(Q(".72"))>Q(".75")
assert 3*(Q("1.125")-Q(".5"))**2>1
assert (4*(D-1))**2<3/4
assert shi(Q(".437")) < 1/(2*D) < slo(Q(".438"))
assert D**-2 > Q(".718")
assert c(Q(".75"))>Q(".731") and shi(Q(".75"))<Q(".682")
assert Q(".718")-Q(".682")**2 > (Q("1.23")-Q(".731"))**2
assert 4*shi(Q(".312")) < Q("1.23")
assert slo(2*Q(".437"))>Q(".76")
assert shi(pi/6+Q(".312"))<Q(".75")
assert 4*Q(".312")>pi/3
d9=Q("1.109")
assert d9+d9*d9-1<Q("1.34")
assert 4*(d9-1)*Q("1.34")<3
assert c((pi/10+pi/3)/2)>Q(".77")
assert 1+1/(2*Q(".77")**2)<Q("1.85")
assert c(pi/20)>Q(".985")
print("scalar guards: OK")

def subsets(a):
    for i in range(len(a)+1):
        yield from combinations(a, i)

def blocks(h, cuts):
    # A cut after i ends one path and starts the next at i+1.
    z = list(cuts)+[cuts[0]+h]
    return [tuple(v%h for v in range(i+1,j+1)) for i,j in zip(z,z[1:])]

def adj(i,h):
    return {(i-1)%h,(i+1)%h}

# Include every cyclic origin and every nonempty loaded subset of
# singleton blocks. These are words, not layouts.
seven = set()
shielded = set()
count = {7:0,9:0}
for h in (7,9):
    for cuts in subsets(range(h)):
        k=len(cuts)
        if k<3: continue
        bb=blocks(h,cuts)
        if k==3 and any(len(b)%2==0 for b in bb): continue
        if sum(max(0,len(b)-2) for b in bb)<2: continue
        for loaded in subsets([b[0] for b in bb if len(b)==1]):
            if not loaded: continue
            count[h]+=1
            # Equal-level necessary condition (the 9 bound also
            # trivially rules out all symmetric k>=4 words at 7).
            if k>=4:
                assert sum(max(0,len(b)-4) for b in bb)<2+len(loaded)
            if h==7:
                shape=tuple(sorted(map(len,bb),reverse=True))
                seven.add(shape)
                if k==3:
                    ends={i for b in bb if len(b)>=3 for i in (b[0],b[-1])}
                    assert all(adj(i,h)&ends for i in loaded)
                continue
            # Positive alternating blocks have odd length >=3;
            # W=0 means their neighbors cannot be loaded.
            options=[b for b in bb if len(b)>=3 and len(b)%2]
            for pos in subsets(options):
                if len(pos)<2: continue
                vertices=set().union(*pos)
                if any(adj(i,h)&vertices for i in loaded): continue
                assert len(pos)==2 and len(loaded)==1
                a=loaded[0]
                assert {((i-a)%h) for i in vertices}==set(range(2,8))
                assert sorted(map(len,bb))==[1,1,1,3,3]
                shielded.add((cuts,loaded))
assert seven=={(5,1,1),(3,3,1),(4,1,1,1)}
assert len(shielded)==9
print("labeled cut/load rows:",count)
print("7-cycle words:",sorted(seven))
print("9-cycle shielded orientations:",len(shielded))

# Test the n=19, strict hull H=9, seven-cycle branch separately.
# Here M denotes hull unit marks, not the first-pair deficit e.
# All ten nonvertices are isolates. With 1 leaf there is another
# isolate on the hull; with 2 leaves there is none. For the hull
# isolate the number of unit supports can be 0, 1 or 2.
for leaves in (1,2):
    rows=set()
    for marks in (5,6,7):
        for j in range(8):
            for singles in range(11-j):
                spokes=2*j+singles
                if marks+spokes!=20: continue
                for hull_supports in (range(3) if leaves==1 else [0]):
                    kappa=7+hull_supports-marks
                    if not 0<=kappa<=7: continue
                    if j+(hull_supports==2)>7: continue
                    rows.add((marks,spokes,j,singles,hull_supports,kappa))
    assert {(r[0],r[1]) for r in rows}=={(5,15),(6,14),(7,13)}
    print("n=19 H=9 leaves",leaves,"coarse count rows",len(rows),
          "mark/spoke pairs",sorted({r[:2] for r in rows}))
