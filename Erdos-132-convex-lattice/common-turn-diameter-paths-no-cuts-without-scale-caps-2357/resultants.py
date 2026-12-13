"""Independent exact check for 2357. Requires SymPy."""
from itertools import combinations
from collections import Counter
from sympy import symbols, Poly, Rational, resultant, chebyshevt, ZZ
assert __debug__
x, y = symbols("x y")
quadratic = (1-y)**2+(3+x)*(y-x**2)

def chords(L):
    # Divide squared distances by rho^2, not D^2. Keep both copies
    # quadratic until eliminating the radius ratio with the resultant.
    def active(j):
        return (2-2*chebyshevt(j,-(1+x)/2)).expand()
    S = [active(j) for j in range(L)]
    assert S[1] == x+3
    for j in range(2,L):
        if j!=3:
            yield ('A',j,S[j])
    for j in range(2,L-1):
        yield ('M',j,(1-y)**2+y*S[j])
    for j in range(1,L-2):
        yield ('C',j,y**2*S[j])

def polynomial(L):
    last=L-1-((L-1)%2)
    norms=[]
    for (i,j,v),(k,m,w) in combinations(list(chords(L)),2):
        if i==k or j%2==m%2:
            continue
        if min(j,m)==1:
            if max(j,m)!=last:
                continue
        elif not L<=j+m<=L+5:
            continue
        r=Poly(resultant(quadratic,v-w,y),x,domain=ZZ)
        assert not r.is_zero
        norms.append(r)
    gcds=Counter()
    for a,b in combinations(norms,2):
        g=a.gcd(b)
        gcds[g]+=1
    # No modular arithmetic and no pre-stripping of roots.
    for g in gcds:
        assert not g.is_zero
        assert g.count_roots(Rational(4,5),1)==0
    return len(norms),sum(gcds.values()),len(gcds),max(g.degree() for g in gcds)

if __name__=="__main__":
    print("L resultants pairs distinct_gcds max_gcd_degree")
    for L in range(6,14):
        print(L,*polynomial(L))
