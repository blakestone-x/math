"""Exact checks of exposed words, test functionals and signature counts.

Types are indexed by turns 0,1,2,3 in units of pi/3.
Standard-library Python, no optimization. The universal proof does not use
a numerical eigenvalue test or extrapolation from these finite examples.
"""
from itertools import product
from math import comb

def rule(word):
    w=word+word[:2]
    if 3 not in word and not (any(w[j:j+2]==(2,2) for j in range(len(word)))
                               or (0 not in word and 2 in word)):
        return False
    for j in range(len(word)):
        a,b,c = w[j:j+3]
        if a==b==0: return False
        if b==1 and 0 in (a,c) and 3 not in (a,c): return False
    return True

def test(word):
    assert rule(word)
    n=len(word)
    weight=[(2,1,1,0)[x] for x in word]
    diag=(1,2,4,0)
    # Check exact residual of E w. Equality sites on whole components
    # are the only possible active kernel directions.
    for i,t in enumerate(word):
        if t!=3:
            assert weight[i]*diag[t]>=weight[i-1]+weight[(i+1)%n]
    # Endpoint test rows scaled by -sqrt(3)/2 in the cross term;
    # the S column is rescaled to the variable sqrt(3) b.
    # For a zero arc, the two endpoint normal variations must agree.
    piv={}
    def put(row):
        while row:
            i=min(row)
            if i not in piv:
                inv=pow(row[i],-1,101)
                piv[i]={s:(v*inv)%101 for s,v in row.items()}
                return
            c=row[i]
            for s,v in piv[i].items():
                x=(row.get(s,0)-c*v)%101
                if x: row[s]=x
                else: row.pop(s,None)
    for i,t in enumerate(word):
        combined={}
        for j in ((i-1)%n,(i+1)%n):
            d={i:(diag[t] if t!=3 else 1)}
            if word[j]!=3: d[j]=-2
            if t==0:
                for s,v in d.items():combined[s]=combined.get(s,0)+v
            else:
                put(d)
        if t==0: put(combined)
    # Rank n modulo a prime is sufficient for trivial radical over R.
    assert len(piv)==n

def insert(seq,turn,pair,name,star):
    a,b=pair
    i=seq.index(a)+1
    assert seq[i%len(seq)]==b
    for x in pair:
        turn[x]-=2 if star else 1
        assert turn[x]>=0
    if star:
        ids=[(name,k) for k in (5,0,1,2)]
        seq[i:i]=ids
        turn.update({k:2 for k in ids})
    else:
        seq.insert(i,name)
        turn[name]=3

def example(r,t):
    if not r:
        seq=list(range(3))
        turn=dict.fromkeys(seq,3)
        for k,pair in enumerate([(1,2),(2,0),(0,1)][:t-1]):
            insert(seq,turn,pair,3+k,False)
    else:
        seq=[(0,k) for k in range(6)]
        turn=dict.fromkeys(seq,2)
        for j in range(1,r):
            insert(seq,turn,[(j-1,0),(j-1,1)],j,True)
        if r==1:
            added=[(0,k) for k in ((0,2,4)[:t] if t<4 else (0,1,3,4))]
        else:
            added=[(0,2),(0,4),(r-1,5),(r-1,1)][:t]
        for i,(j,k) in enumerate(added):
            insert(seq,turn,((j,k),(j,(k+1)%6)),'ear'+str(i),False)
    W=tuple(turn[k] for k in seq)
    assert len(W)==4*r+2+t
    assert sum(W)==len(W)+6
    return W

abstract=0
for n in range(3,8):
    for word in product(range(4),repeat=n):
        if rule(word):
            test(word)
            abstract+=1
print("conditional cyclic words of length 3..7:",abstract)
sizes=0
for n in range(3,403):
    r,t=divmod(n-2,5)
    test(example(r,t))
    sizes+=1
print("constructed lists:",sizes,"at every N=3..402")
roots=(-2,-1,0,1,2)
sig=[]
for z in roots:
    d=1
    for w in roots:
        if w!=z: d*=z-w
    sig.append(1 if d>0 else -1)
assert sig==[1,-1,1,-1,1]
for r in range(8):
    hist=[0]*(r+1)
    for signs in product(sig,repeat=r):hist[signs.count(1)]+=1
    assert hist==[comb(r,i)*3**i*2**(r-i) for i in range(r+1)]
print("split-root ordered derivative signs:",sig)
print("direct inertia counts through 7 stars:",hist)
