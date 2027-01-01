"""Exact finite certificate for 13-vertex degree-eight and 14-vertex degree-nine spheres.
Uses only Python standard library.
Base K6 and its polytopality are credited to Laughing Bear--Wang
arXiv:2612.47738v1 Appendix A; Pachner moves preserve PL homeomorphism.
"""
BASE = "0278 0279 0289 0368 0369 0389 0467 0469 0479 0567 0568 0578 1238 1239 1247 1249 1257 1258 1346 1349 1356 1358 1456 1457 2389 2479 2578 3469 3568 4567"
COLORS = [0,0,1,2,3,4,1,2,3,4,2,4,1,0]
MOVES = "0469|a 0467|b 049a|c 046|ab 68|035 057|68 05|368 34|169 17|245 79|024 03|689 456|17 678|05 78|025 289|03 069|8a 45|127 027|45 09a|8c 089|3c 06a|8b 08a|bc 35|168 028|35 36|189 156|78 146|79 058|36 7b|046 068|3b 389|1c 08|3bc 89c|1a 356|08 38c|1b 029|34"
FINAL = "0234 0235 0245 0349 0358 0368 036b 039c 03bc 0457 0467 046b 049c 04ab 04ac 0567 0568 0abc 1238 1239 1247 1249 1257 1258 138b 139c 13bc 1479 1578 1678 1679 1689 189a 18ac 18bc 19ac 2349 2358 2457 368b 4679 469a 46ab 49ac 5678 689a 68ab 8abc"
def face(s): return frozenset(int(x,16) for x in s)
def decode(s): return {face(x) for x in s.split()}
def move(T,word):
    a,b=map(face,word.split("|"))
    assert not (a&b) and len(a|b)==5 and 2<=len(a)<=4
    assert not any(b<=t for t in T)
    old={(a|b)-{x} for x in b}
    assert {t for t in T if a<=t}==old
    new={(a|b)-{x} for x in a}
    assert not (new&(T-old)) and all(len(t)==4 for t in new)
    return (T-old)|new
def orient(T):
    incidence={}
    for t in T:
        for i,x in enumerate(sorted(t)):
            incidence.setdefault(t-{x},[]).append((t,(-1)**i))
    assert all(len(L)==2 for L in incidence.values())
    start=min(T,key=lambda t: tuple(sorted(t)))
    z={start:1}; queue=[start]
    for t in queue:
        for i,x in enumerate(sorted(t)):
            s,c=next(pair for pair in incidence[t-{x}] if pair[0]!=t)
            v=-z[t]*(-1)**i*c
            if s in z: assert z[s]==v
            else: z[s]=v; queue.append(s)
    assert len(z)==len(T)
    return z
def degree(T):
    z=orient(T); plus=[0]*5; minus=[0]*5; neg=[]
    for t,s in z.items():
        c=[COLORS[x] for x in sorted(t)]
        assert len(set(c))==4
        j,=set(range(5))-set(c)
        sign=s*(-1)**(j+sum(c[i]>c[k] for i in range(4) for k in range(i+1,4)))
        if sign==1: plus[j]+=1
        else: minus[j]+=1; neg.append(t)
    ds=[a-b for a,b in zip(plus,minus)]
    assert len(set(ds))==1
    if ds[0]<0:
        plus,minus=minus,plus
        neg=[t for t in T if t not in neg]
    return abs(ds[0]),plus,minus,set(neg)
T=decode(BASE)
assert degree(T)[:3]==(6,[6]*5,[0]*5)
for step in MOVES.split():
    T=move(T,step)
    degree(T) # independent orientation and target counts at each step
assert T==decode(FINAL) and len(set().union(*T))==13
d,p,m,neg=degree(T)
assert (len(T),d,p,m)==(48,8,[10,8,8,10,8],[2,0,0,2,0])
assert neg==decode("469a 68ab 139c 03bc")
print("degree 8:", len(set().union(*T)), "vertices;",len(T),"facets;",p,m)
T=move(T,"469a|d")
assert len(set().union(*T))==14 and len(T)==51 and degree(T)[0]==9
print("degree 9:",len(set().union(*T)),"vertices;",len(T),"facets;",degree(T)[1:3])
print("PASS 37 Pachner moves, independent oriented target-facet degrees.")

# Exact rational-polytopal strengthening: these integer coordinates were
# suggested numerically but are used only through exact determinant tests.
from itertools import combinations, permutations
POINTS = [[0,0,0,100000],[0,0,0,0],[100000,0,0,0],[0,100000,0,0],[-21417,-59396,-58376,85392],[46957,-65111,69682,67044],[-62397,-31388,59191,60267],[-2445,-72333,13987,86775],[0,0,100000,0],[-42365,-11815,-70971,30098],[-57652,-8282,-59478,35491],[-87702,32038,605,41001],[-50947,9757,-59628,25574]]
PERMS = [(q,(-1)**sum(q[i]>q[j] for i in range(4) for j in range(i+1,4)))
         for q in permutations(range(4))]
def det(A):
    return sum(s*A[0][q[0]]*A[1][q[1]]*A[2][q[2]]*A[3][q[3]]
               for q,s in PERMS)
def hull(P):
    good=set(); minimum=None; count=0
    for t in combinations(range(len(P)),4):
        a=P[t[0]]
        A=[[x-y for x,y in zip(P[i],a)] for i in t[1:]]
        vals=[det(A+[[x-y for x,y in zip(P[u],a)]])
              for u in range(len(P)) if u not in t]
        count+=len(vals)
        assert all(vals)   # general position, checked for every candidate
        if all(v>0 for v in vals) or all(v<0 for v in vals):
            good.add(frozenset(t))
            m=min(map(abs,vals))
            minimum=m if minimum is None else min(minimum,m)
    return good, minimum, count
H,m,n=hull(POINTS)
assert H==decode(FINAL) and n==6435 and m==200984412210300000
assert set().union(*H)==set(range(13))
print("13 vertex exact integer hull:",len(H),"facets;",n,"determinants; minimum supporting absolute determinant",m)
# Stack beyond 469a: P_new=barycenter(F)+(barycenter(F)-centroid(P))/100.
# Multiply all 14 coordinates by common denominator 52*100.
S=face("469a"); q=100
NEW=[13*(q+1)*sum(POINTS[i][j] for i in S)-4*sum(row[j] for row in POINTS)
     for j in range(4)]
assert NEW==[-240658231,-145160633,-170189490,275242056]
P2=[[52*q*x for x in row] for row in POINTS]+[NEW]
H,m,n=hull(P2)
assert H==T and n==10010 and m==18051562459750815498434880000000
assert set().union(*H)==set(range(14))
print("14 vertex exact integer hull:",len(H),"facets;",n,"determinants; minimum supporting absolute determinant",m)
print("PASS both exact integral simplicial 4-polytope realizations.")

