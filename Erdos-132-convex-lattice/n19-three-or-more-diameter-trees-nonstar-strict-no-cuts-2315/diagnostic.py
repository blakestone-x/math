"""Independent checks of 2315. Python 3, no author module or data dependency."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations as C, combinations_with_replacement as CR
from itertools import permutations, product

# For i <= 3, enumerate maximum simultaneous costs under independence
# of the unsupported vertices with three outside neighbors.
def cost(i):
    E=list(C(range(i),2))
    return max(sum(G)+2*i+sum(X) for G in product(range(2),repeat=len(E))
               for X in product(range(2),repeat=i)
               if all(not (on and X[x] and X[y]) for on,(x,y) in zip(G,E)))
ic=[cost(i) for i in range(4)]
assert ic==[0,3,6,10]

# Pivot profiles P. A star with at least two edges contributes one;
# a nonstar contributes at least two. No conditioning on L=3.
raw=0
ok=set();late=[];unit=0
for L in range(3,10):
    for P in CR(range(20-2*L),L):
        n=2*L+sum(P)
        if n>19 or P[-1]<2:continue
        shape=tuple(t+2 for t in P[::-1])
        marks=2*L+sum(max(0,h-1) for h in P)
        for a in range(max(n,9),20):
            raw+=1
            for b in range(20-a):
                i=19-a-b
                for s in range(b+1):
                    j=b-s
                    if j>n or marks+s+2*j<20:continue
                    unit+=1
                    if i>=4:
                        late.append((shape,a-n,i,j,b,marks))
                        continue
                    for md in range(min(j,sum(P))+1):
                        for ms in range(s+1):
                            q=md+ms
                            if q>a:continue
                            for eps in range(a-n+P.count(1)+1):
                                for edges in range(b):
                                    if edges+eps+q+ic[i]<20:continue
                                    ok.add((shape,a-n,i,j,b,q,eps,b-edges))
assert len(ok)==16 and raw==1237
assert late==[((5,2,2),0,4,6,6,8)]
print("size/excess, unit-compatible, joint i<=3, later",raw,unit,len(ok),late)
print("joint i<=3 by number of paths and shape",sorted(Counter((r[-1],r[0]) for r in ok).items()))

# Check overlap by explicitly measuring the index span from every
# possible matching position in one minimum path.
two=set()
for shape,u,i,j,b,q,eps,k in ok:
    a=sum(shape)+u
    edges=[]
    t=0
    for h in shape:
        edges.append([(z,z+1) for z in range(t,t+h-1)])
        t+=h
    four={edges[0][0],edges[0][-1],edges[1][0],edges[2][0]}
    U=set(sum(four,()))
    assert len(U)==8 and len(shape)==3
    extra={e for path in edges for e in path if e not in four and set(e)<=U}
    assert len(extra)==(shape[0]==4)
    if k==1:
        overlap=sum(any(abs(z-y)+1>8 for y in range(b)) for z in range(b))
        assert min(j+1,sum(shape))+q>a+overlap
    else:
        assert k==2 and j-b+q==3 and q-3==b-j
        two.add((shape,i,b,j,q,eps))
assert two=={((5,2,2),3,7,5,5,0),((4,3,2),3,7,6,4,1)}
print("two-path rows shape, i,b,j,q,eps",sorted(two))

# Seven supported positions in cyclic order; fix X1 at zero and
# X3 at the next position (reverse if necessary).
def reachable(x, E):
    A={x}
    for _ in range(7):
        A |= {t for e in E if A.intersection(e) for t in e}
    return A
cases=0
for x2 in range(2,7):
    for E in C([(t,(t+1)%7) for t in range(7)],5):
        if {0,1} & reachable(x2,E):continue
        assert (0,1) in E and 1 in reachable(0,E)
        cases+=1
assert cases>0
print("seven-cycle two-path placements forcing X1-X3",cases)
x=F(10,11)
assert (4*x**3-3*x)==F(370,1331)>0
assert (4*x**3-3*x)**2<1-((1+x)/2)**2
assert (8*(1/x**2-1))**2<3
assert (3-F(43,250))**2<8 and F(43,250)**2<F(3,100)
assert F(17,10)**2<3
print("strict angle, eight-step and 17m bounds: pass")

# Take the nine numbered sites in *fixed* polygon order. Put all
# labeled P5 + 2P2 forests in that order and keep exactly the ones
# with disjoint edges crossing. Distinct graphs under that filter
# must be among rotations/reflections of the displayed model.
V=tuple(range(9))
pair=lambda a,b: ''.join(sorted((str(a),str(b))))
univ={pair(*e) for e in C(V,2)}
def code(w):
    return frozenset(pair(w[i],w[j]) for i,j in ((0,5),(5,1),(1,6),(6,2),(3,7),(4,8)))
def crosses(e,f):
    a,b=e; x,y=f
    return len(set(e+f))<4 or ((a<x<b)!=(a<y<b))
G=code(V)
family=set()
for tail in permutations(V[1:]):
    g=code((0,)+tail)
    if all(crosses(x,y) for x,y in C(g,2)):family.add(g)
assert all(any(code(tuple((j+sign*x)%9 for x in V))==g
               for j in V for sign in (-1,1)) for g in family)
assert G in family
assert sum(1 for tail in permutations(V[1:]) if code((0,)+tail) in family)==16
def leg(e,f):
    if crosses(e,f):return True
    a,b,c,d=sorted(e+f)
    return {a+c,b+d}<=G
M={e for e in univ-G if all(leg(e,f) for f in G)}
assert M==set("04 06 25 27 36 38 47 58".split())
gaps={pair(i,(i+1)%9) for i in V}
assert not gaps & (M|G)
print("anchored labelings 16; graphs",len(family),"marks",sorted(M))

# Generate every cyclic six-letter reading directly, not from a table.
read={}
for six in C(V,6):
    for run in (six,six[::-1]):
        for start in range(6):
            z=run[start:]+run[:start]
            B,P,K,F0,Q,O=z
            if not {pair(B,F0),pair(P,Q),pair(K,O)}<=G:continue
            req={pair(B,P),pair(F0,Q),pair(P,K)}
            forbidden=M & {pair(B,Q),pair(P,F0)}
            if not req<=gaps or not forbidden:continue
            assert len(req)==3
            read[''.join(map(str,z))]=(req,forbidden)
assert len(read)==22
# Keep the largest trailing O for each five-letter prefix.
for z in sorted(read):
    if any(w>z and w[:5]==z[:5] for w in read):
        assert any(w>z and w[:5]==z[:5] and read[w]==read[z] for w in read)
        del read[z]
assert len(read)==18
print("readings",sorted(read))
freq=Counter()
for mask in C(sorted(gaps),6):
    witnesses=[]
    for w,(required,lost) in read.items():
        if required<=set(mask):
            # Exactly three of the six doubles are measured; all
            # six doubles and four other isolates form the ten.
            assert len(set(mask)-required)+4==7
            assert all(set(gap) <= set(w) for gap in required)
            witnesses.append(w)
    assert witnesses
    freq[len(witnesses)]+=1
assert sum(freq.values())==84
print("six-gap masks by number of valid readings",sorted(freq.items()))
