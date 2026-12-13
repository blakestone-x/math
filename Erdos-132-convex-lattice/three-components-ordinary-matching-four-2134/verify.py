"""2134: exact diagnostics for the three-component hinge profiles.
No geometric realization, slot-weight, or unbounded cut enumeration claim.
"""
from itertools import product, combinations
from fractions import Fraction as F
from collections import Counter

def pair(x,y):
    assert x!=y
    return tuple(sorted((x,y)))

def dist(order,x,y):
    k=abs(order.index(x)-order.index(y))
    return min(k,len(order)-k)

def build(words):
    blocks=[[] for i in range(6)]
    edges=set()
    diagonals=set()
    for j,w in enumerate(words):
        X,Y=blocks[j],blocks[j+3]
        X.append((j,0))
        Y.append((j,1))
        edges.add(pair(X[-1],Y[-1]))
        for k,a in enumerate(w,2):
            (X if a=='X' else Y).append((j,k))
            edges.add(pair(X[-1],Y[-1]))
            if k>2 and a!=w[k-3]:
                diagonals.add(pair(X[-1],Y[-2]) if a=='X' else pair(X[-2],Y[-1]))
    return blocks,edges,diagonals

def check(words):
    blocks,D,diags=build(words)
    A=sum(blocks,[])
    assert len(A)==len(D)+3 and len(diags)==sum('X' in w and 'Y' in w for w in words)
    mates={x:{u for e in D if x in e for u in e if u!=x} for x in A}
    bar=[B if len(B)<3 else [B[0],B[-1]] for B in blocks]
    K=sum(bar,[])
    assert all(len(mates[x])==1 for x in set(A)-set(K))
    # Independent graph check by subsets of diameter edges.
    nu=rho=0
    for k in range(1,len(A)//2+1):
        for EE in combinations(D,k):
            ends=[x for e in EE for x in e]
            if len(set(ends))<2*k: continue
            nu=max(nu,k)
            for (a,b),(c,d) in combinations(EE,2):
                a,b=sorted((a,b),key=A.index)
                assert (A.index(a)<A.index(c)<A.index(b)) != (A.index(a)<A.index(d)<A.index(b))
            if sum(a in ends and b in ends for a,b in D)==k:
                rho=max(rho,k)
    assert nu==3+len(diags) and rho==3

    legs={pair(blocks[i][-1],blocks[(i+4)%6][0]) for i in range(6)}
    assert len(legs)==6 and not legs&diags
    high=D|legs|diags
    assert len(high)==len(D)+len(legs)+len(diags)
    # As a separate upper list, intersect the two one-step flank scans.
    def flanks(x):
        return {A[(A.index(y)+k)%len(A)] for y in mates[x] for k in (-1,1)}-mates[x]
    assert legs|diags=={pair(x,y) for x,y in combinations(A,2) if x in flanks(y) and y in flanks(x)}
    for row in (A,K):
        for x,y in high:
            if x in row and y in row:
                assert dist(row,x,y)>=3
    for B in blocks:
        for x,y in combinations(B,2):
            assert all(dist(A,t,y)>=3 for t in mates[x])
    for x in K:
        for y in mates[x]:
            if y not in K: continue
            # Opposing next contact to y across an ordinary jump is nonadjacent to x.
            for k in (-1,1):
                z=K[(K.index(y)+k)%len(K)]
                if z[0]!=y[0]:
                    assert dist(K,x,z)>=2

    count=Counter()
    for i in range(6):
        for s in (-1,1):
            def B(t):
                return bar[(i+t)%6][::s]
            T,Tp=B(-s)[-1],B(3-s)[-1]
            P,U=B(0)[0],B(3)[0]
            R,Rp=B(s)[0],B(3+s)[0]
            assert pair(P,U) in D and pair(T,Tp) in D and pair(R,Rp) in D
            if len(B(0))==len(B(3))==1:
                assert all(pair(x,y) not in high for x in (T,Tp) for y in (R,Rp))
                count['regular']+=1
                continue
            if len(mates[P])!=1: continue
            Q=B(0)[1]
            assert pair(Q,U) in D and pair(T,Q) not in high and pair(Tp,Q) not in high
            assert pair(Tp,R) not in high
            assert dist(K,T,U)>1 and dist(K,Tp,Q)>1
            if len(B(3))==1:
                assert pair(T,R) not in high and pair(T,Rp) not in high
                count['star']+=1
                continue
            V=B(3)[1]
            assert pair(Q,V) in D
            assert all(pair(x,y) not in high for x in (T,Tp) for y in (Q,V))
            assert pair(R,U) not in high
            # The long chord TR need not be short; UR cannot be a unit then either.
            if pair(T,R) in high: count['long-TR']+=1
            count['hinge']+=1
    return count

words=['','X','Y','XY','YX','XXY','XYY','YYX','YXX']
totals=Counter()
profiles=Counter()
for W in product(words,repeat=3):
    r=W.count('')
    k=sum(max(0,len(w)-2) for w in W)
    g=sum('X' in w and 'Y' in w for w in W)
    if g==0 or r<=k: continue
    for i in range(r-k):
        profiles[(r,g,k,i)]+=1
        totals.update(check(W))
assert totals['long-TR']>0
print('ordered profiles (edges, hinges, suppressed, unsupported):')
for p,c in sorted(profiles.items()):
    print(p,c)
print('total:',sum(profiles.values()))
print('oriented comparisons:',sorted(totals.items()))

# Concave tangent upper bound: c=2/sqrt(3)-1, so 2c+c^2=1/3.
# g(d)^2<=1+(1-d)/3 < 1+(1-d^2)/3.
assert F(4,3)-1==F(1,3)
for k in range(708,1000):
    x=F(k,1000)
    # sqrt(1-x^2/4)<= (4-x)/(2sqrt(3)) is the tangent step.
    assert (4-x)**2/12-(1-x*x/4)==(1-x)**2/3>0
    assert 1+(1-x)/3 < 1+(1-x*x)/3
print('local full-jump final inequalities checked:',292)
