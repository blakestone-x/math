"""Degree-ten 14-vertex facet-minimal simplicial 4-polytope.
Exact certificate only, standard library.
"""
from itertools import combinations, permutations
P=[[0,0,0,100000],[0,0,0,0],[-7655,27553,-19321,58465],[31577,-44231,-7701,33801],[-41106,51362,46126,45547],[100000,0,0,0],[-16255,-1205,3464,37724],[-25847,1639,36959,44754],[37513,-19448,-18614,12591],[-11124,-13954,53802,22787],[0,100000,0,0],[-13961,11845,-12749,49871],[0,0,100000,0],[3486,-30735,10585,46825]]
C=[0,0,1,2,3,4,1,2,3,4,2,4,1,3]
BASE="0234 0235 0245 0349 0358 0368 036b 039c 03bc 0457 0467 046b 049c 04ab 04ac 0567 0568 0abc 1238 1239 1247 1249 1257 1258 138b 139c 13bc 1479 1578 1678 1679 1689 189a 18ac 18bc 19ac 2349 2358 2457 368b 4679 469a 46ab 49ac 5678 689a 68ab 8abc"
FINAL="0238 023b 024a 024b 0258 025a 0358 035c 03bd 03cd 045a 045c 047b 047c 067b 067d 06bd 079c 079d 09cd 128a 128b 12ab 136b 136d 138b 138c 139c 139d 1467 146b 1479 149c 14ab 14ac 158a 158c 15ac 1679 169d 238b 24ab 258a 358c 36bd 39cd 45ac 467b 479c 679d"
MOVES="139c|d 13c|bd 3bc|0d 3c|09d 046|7b 1bd|3c 8c|1ab 13b|8c 1b|8ac 56|078 14|279 28|135 138|5c 239|14 29|147 178|56 134|29 78|056 156|78 45|027 79|146 467|1b 4c|09a 34|029 0ab|4c 0a|49c 139|2d 39|02d 12d|39 024|79 129|34 89|16a 69|14a 04b|7c 46|1ab 6a|18b 08|356 9a|14c 567|08 4a|1bc 0bc|7d 057|28 1d|39c 123|45 2d|039 9d|03c 19|34c 13|45c 04|79c 18c|5a 15c|4a 07c|9d 57|128 07b|6d ab|18c 8bc|13 028|57 4b|17c 7bc|1d 47c|19 28|157 057|28 57|128 7b|16d 124|57 12|578 bc|13d 457|12 7c|19d 56|038 239|04 28|057 078|56 03d|bc 08|356 36b|08 36|058 09d|7c 0cd|7b 56|078 057|28 0d|67b 06|78b 47|129 125|47 79c|0d 12|479 457|12 17d|69 39|04c 7c|0bd 1cd|39 1bd|36 149|7c 29|047 1b|368 bc|03d 49|07c 17c|49 8a|15c 078|2b 027|4b 7bd|06 23|045 34|05c 145|2a 247|1b 124|ab 7c|049 57|128 27|18b 14a|bc 14b|7c 19c|34 08b|23 cd|039 9c|034 134|9c 245|0a 14|79c abc|14 34|09c 125|8a 039|cd 78|16b 68|13b 49|07c bc|147 17b|46 17c|49"
def face(s):return frozenset(int(x,16) for x in s)
def decode(s):return {face(t) for t in s.split()}
def move(T,word):
    a,b=map(face,word.split("|"))
    assert not (a&b) and len(a|b)==5 and 2<=len(a)<=4
    assert not any(b<=t for t in T)
    old={(a|b)-{x} for x in b}
    assert {t for t in T if a<=t}==old
    new={(a|b)-{x} for x in a}
    assert not (new&(T-old)) and all(len(t)==4 for t in new)
    return (T-old)|new
def oriented_degree(T):
    inc={}
    for t in T:
        for i,x in enumerate(sorted(t)):
            inc.setdefault(t-{x},[]).append((t,(-1)**i))
    assert all(len(L)==2 for L in inc.values())
    root=min(T,key=lambda t:tuple(sorted(t)))
    z={root:1}; queue=[root]
    for t in queue:
        for i,x in enumerate(sorted(t)):
            s,c=next(pair for pair in inc[t-{x}] if pair[0]!=t)
            v=-z[t]*(-1)**i*c
            if s in z:assert z[s]==v
            else:z[s]=v;queue.append(s)
    assert len(z)==len(T)
    plus=[0]*5;minus=[0]*5
    for t,s in z.items():
        colors=[C[i] for i in sorted(t)]
        assert len(set(colors))==4
        j,=set(range(5))-set(colors)
        sign=s*(-1)**(j+sum(colors[i]>colors[k] for i in range(4) for k in range(i+1,4)))
        (plus if sign>0 else minus)[j]+=1
    ds=[a-b for a,b in zip(plus,minus)]
    assert len(set(ds))==1
    return (plus,minus) if ds[0]>=0 else (minus,plus)
T=decode(BASE)
assert oriented_degree(T)==([10,8,8,10,8],[2,0,0,2,0])
for word in MOVES.split():
    T=move(T,word)
    oriented_degree(T)  # independent signs and closed orientability at every step
assert T==decode(FINAL) and len(T)==50 and len(set().union(*T))==14
assert len(MOVES.split())==130
assert oriented_degree(T)==([10]*5,[0]*5)
print("PASS",len(MOVES.split()),"Pachner moves; all-positive degree 10 on 14 vertices, 50 facets.")
perms=[(q,(-1)**sum(q[i]>q[j] for i in range(4) for j in range(i+1,4))) for q in permutations(range(4))]
def det(A):
    return sum(s*A[0][q[0]]*A[1][q[1]]*A[2][q[2]]*A[3][q[3]] for q,s in perms)
hull=set();count=0;mind=None;allmin=None;plus=[0]*5;minus=[0]*5
for t in combinations(range(len(P)),4):
    a=P[t[0]];A=[[x-y for x,y in zip(P[i],a)] for i in t[1:]]
    vals=[det(A+[[x-y for x,y in zip(P[u],a)]]) for u in range(len(P)) if u not in t]
    assert all(vals)
    count+=len(vals);m=min(map(abs,vals));allmin=m if allmin is None else min(allmin,m)
    if all(v>0 for v in vals) or all(v<0 for v in vals):
        hull.add(frozenset(t));mind=m if mind is None else min(mind,m)
        colors=[C[i] for i in t];assert len(set(colors))==4
        missing,=set(range(5))-set(colors)
        sign=(1 if vals[0]>0 else -1)*(-1)**(missing+sum(colors[i]>colors[j] for i in range(4) for j in range(i+1,4)))
        (plus if sign>0 else minus)[missing]+=1
assert hull==T and len(set().union(*hull))==14
assert (count,mind,allmin)==(10010,200147193107896955,10420802375612448)
assert (plus,minus)==([10]*5,[0]*5)
print("PASS exact 14-point hull",len(hull),"facets;",count,"orientation determinants;",mind,"supporting min abs;",allmin,"all min abs; plus",plus,"minus",minus)

