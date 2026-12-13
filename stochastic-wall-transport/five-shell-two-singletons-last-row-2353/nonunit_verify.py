"""Exact integer checks for the nonunit shell-2466 branch only."""
from functools import lru_cache
from itertools import combinations, permutations, product
from math import isqrt
from collections import defaultdict, Counter


def add(x,y):
    return tuple(a+b for a,b in zip(x,y))


def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))


def neg(x):
    return tuple(-a for a in x)


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def norm(x):
    return dot(x,x)


def orbit(x, ix, signs):
    return tuple(x[i]*s for i,s in zip(ix,signs))


actions = list(product(permutations(range(3)),product((-1,1),repeat=3)))


@lru_cache(None)
def shell(t):
    out = set()
    for a in range(isqrt(t//3)+1):
        for b in range(a, isqrt((t-a*a)//2)+1):
            c2 = t-a*a-b*b
            c = isqrt(c2)
            if c*c == c2:
                out.update(orbit((a,b,c),*g) for g in actions)
    return frozenset(out)


def transverse(p,m):
    return {q for q in shell(m) if dot(q,p)==0}


P,D,A,Q = map(shell,(32,33,441,2466))
assert list(map(len,(P,D,A,Q))) == [12,48,270,720]
print('shell sizes:',len(P),len(D),len(A),len(Q))
e = (1,0,0)
p = (0,4,4)
r = (0,4,-4)
h = (16,33,-33)
dplus = {add(p,e),sub(p,e)}
H = {m:transverse(p,m-32) for m in (33,441,2466)}
assert H[33] == {e,neg(e)}
for t,k,j in [(441,12,11),(2466,33,16)]:
    assert H[t] == {(a,b,-b) for a in (j,-j) for b in (k,-k)}
all_h = {(s,v) for s in P for v in transverse(s,2434)}
assert all_h == {(orbit(p,*g),orbit(h,*g)) for g in actions}
print('signed (p,h) pairs in the one normalized orbit:',len(all_h))
X,Y = add(h,p),sub(h,p)
ends = [X,Y,neg(X),neg(Y)]
assert {q for q in Q if sub(add(h,h),q) in Q} == {X,Y}
assert not ({add(h,r),sub(h,r)} & Q)
assert {q for q in D if sub(add(p,p),q) in D} == dplus
for a in (e,neg(e)):
    y = add(h,a)
    assert {d for d in D if sub(y,d) in Q} == {add(a,p),sub(a,p)}
    assert [(q,b) for q in H[2466] for b in H[33] if add(q,b)==y] == [(h,a)]
rhs = {add(x,y) for x in H[2466] for y in H[33]}
contacts = defaultdict(set)
for d in D:
    row = tuple(j for j,q in enumerate(ends) if add(d,q) in rhs
                or any(sub(add(d,q),z) in Q for z in D if z!=d))
    contacts[row].add(d)
J = {(-5,2,2),(-2,5,2)}
K = {(2,2,5),(5,2,2)}
assert contacts[(1,2)] == dplus and contacts[(0,3)] == set(map(neg,dplus))
assert contacts[(1,)] == J and contacts[(2,)] == K
assert contacts[(3,)] == set(map(neg,J)) and contacts[(0,)] == set(map(neg,K))
assert len(contacts)==7 and len(contacts[()])==36
print('contacts for X,Y,bar X,bar Y:',sorted((key,len(S)) for key,S in contacts.items()))
U = dplus|J|K
diffs = Counter(sub(x,y) for x in U for y in U if x!=y)
assert len(diffs)==30 and set(diffs.values())=={1}
print('distinct ordered nonzero differences in the six-point list:',len(diffs))
assert not ({6,14,18,38} & {abs(x[0]) for x in Q})
assert not ({6,14,18,38} & {abs(x[0]) for x in H[2466]})
assert all(abs(h[0]+sign*2*t) in (6,14,18,38) for t in (1,11) for sign in (-1,1))
print('vertical projections forbidden on 2466 and 2434 transverse modes:',6,14,18,38)

# Rotated 441 carriers: record all possible signed unshifted positions.
def layouts(s):
    labels = defaultdict(set)
    for j,b in enumerate([p,neg(p),s,neg(s)]):
        for q in A:
            labels[sub(q,b)].add(j)
    for q in H[441]:
        labels[q].add(4)
    assert not any(add(q,add(e,e)) in labels for q in labels)
    return Counter(tuple(sorted(v)) for v in labels.values()), labels
hist,T = layouts(p)
assert set(hist)=={(0,2),(1,3),(0,1,2,3,4)}
assert {q for q in T if len(T[q])>2}==H[441]
print('441 shifts p,p:',sorted(hist.items()))
hist,T = layouts(r)
assert set(hist)=={(0,),(1,),(2,),(3,),(0,2),(0,3),(1,2),(1,3),(0,1,4),(2,3)}
assert {q for q in T if T[q]=={0,1,4}}==H[441]
assert {q for q in T if T[q]=={2,3}}==transverse(r,409)
assert all(abs(q[0])==11 for q in T if T[q]=={2,3})
print('441 shifts p,r:',sorted(hist.items()))

# Low-rank transfer, including alternate centers and the second transfer.
assert transverse(e,32)=={p,neg(p),r,neg(r)}
assert {s for s in P if dot(s,h)==0} == {p,neg(p)}
for v in H[441]:
    assert transverse(v,32)=={p,neg(p)}
    assert not any(add(q,add(v,v)) in H[2466] for q in H[2466])
for n in (441,2466):
    assert not any(add(q,add(e,e)) in H[n] for q in H[n])
    for b in (r,neg(r)):
        for q in H[n]:
            z=(0,q[1],q[2])
            checks=sorted(n-norm(add(z,s)) for s in (b,neg(b)))
            assert checks==({441:[-71,313],2466:[-272,784]})[n]
assert 28*28==784 and 28+1!=16+1 and isqrt(313)**2!=313
print('plane transfer: all centers, separated modes, off-axis degrees passed')
print('Nonunit branch exact checks passed.')
