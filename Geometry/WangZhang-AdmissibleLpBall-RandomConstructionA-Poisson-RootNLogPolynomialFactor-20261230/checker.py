"""Small exact sanity checks of sign pairs, closed-ball cutoff, and rank moments."""
from itertools import product,combinations
from fractions import Fraction
from collections import Counter
from math import prod

def add(x,y,q):return tuple((a+b)%q for a,b in zip(x,y))
def mul(c,x,q):return tuple(c*a%q for a in x)
def span(rows,q,n):
    S={(0,)*n}
    for x in rows:S={add(y,mul(c,x,q),q) for y in S for c in range(q)}
    return frozenset(S)
def rank(rows,q,n):
    M=[list(x) for x in rows]; k=0
    for j in range(n):
        i=next((i for i in range(k,len(M)) if M[i][j]),None)
        if i is None:continue
        M[k],M[i]=M[i],M[k]
        inv=pow(M[k][j],-1,q)
        M[k]=[x*inv%q for x in M[k]]
        for i in range(k+1,len(M)):
            a=M[i][j]
            if a:M[i]=[(x-a*y)%q for x,y in zip(M[i],M[k])]
        k+=1
        if k==len(M):break
    return k
def projective(q,n):
    for j in range(n):
        for tail in product(range(q), repeat=n-j-1):
            yield (0,)*j+(1,)+tail
def rankprob(n,r,d,q):
    if d>r:return Fraction(0)
    return prod((Fraction(q**r-q**i,q**n-q**i) for i in range(d)),start=Fraction(1))

def trial(q,n,r,p):
    lines=list(projective(q,n))
    codes={span(rows,q,n) for rows in combinations(lines,r)}
    codes={co for co in codes if len(co)==q**r}
    expected=prod((Fraction(q**n-q**i,q**r-q**i) for i in range(r)),start=Fraction(1))
    assert len(codes)==expected
    pairs=[]
    for x in product(range(q),repeat=n):
        if not any(x):continue
        neg=mul(q-1,x,q)
        if x<neg and sum(min(a,q-a)**p for a in x)<=q**p:pairs.append(x)
    hist=Counter(sum(x in co for x in pairs) for co in codes)
    for k in (1,2,3):
        left=sum((Fraction(count,len(codes))*prod(range(v-k+1,v+1))
                  for v,count in hist.items()),Fraction(0))
        right=Fraction(0)
        for rows in combinations(pairs,k):
            d=rank(rows,q,n)
            right+=rankprob(n,r,d,q)
        from math import factorial
        right*=factorial(k)
        assert left==right
    print(f'q={q} n={n} r={r} p={p} codes={len(codes)} short_pairs={len(pairs)} histogram={sorted(hist.items())}')

if __name__=='__main__':
    for args in [(3,4,1,1),(3,4,2,1),(5,3,1,1),(5,3,2,1),(5,3,1,2),(5,3,2,2)]:
        trial(*args)
    print('PASS')
