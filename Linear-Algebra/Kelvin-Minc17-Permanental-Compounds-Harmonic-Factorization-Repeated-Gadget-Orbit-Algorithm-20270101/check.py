from itertools import combinations, permutations, product
from math import comb, factorial
from functools import lru_cache
import sympy as S
import random

z=S.symbols('z')
def occs(ns,k):
    return [a for a in product(*(range(n+1) for n in ns)) if sum(a)==k]
def permanent(M):
    n=len(M)
    return sum(__import__('math').prod(M[i][j] for i,j in enumerate(p)) for p in permutations(range(n)))
def charpoly(M):
    return S.Poly(S.Matrix(M).charpoly(z).as_expr(),z)
def check(ns,B,d,k):
    n=sum(ns); q=len(ns)
    labels=[g for g,v in enumerate(ns) for _ in range(v)]
    A=[[B[labels[i]][labels[j]]+(d[labels[i]] if i==j else 0) for j in range(n)] for i in range(n)]
    subs=list(combinations(range(n),k))
    P=[[permanent([[A[i][j] for j in J] for i in I]) for J in subs] for I in subs]
    direct=charpoly(P)
    @lru_cache(None)
    def T(a,b):
        # enumerate contingency tables by row, updating remaining column margins
        def rec(g,brem):
            if g==q: return 1 if not any(brem) else 0
            ans=0
            for row in occs(brem,a[g]):
                coeff=factorial(a[g])//__import__('math').prod(factorial(x) for x in row)
                # assign labeled remaining columns to this row block
                coeff*=__import__('math').prod(comb(brem[h],row[h])*factorial(row[h])*B[g][h]**row[h] for h in range(q))
                ans+=coeff*rec(g+1,tuple(brem[h]-row[h] for h in range(q)))
            return ans
        return rec(0,b)
    predicted=S.Poly(1,z); sectors=0
    for l in product(*(range(v//2+1) for v in ns)):
        L=sum(l)
        if L>min(k,n-k):continue
        nr=tuple(ns[g]-2*l[g] for g in range(q)); occ=occs(nr,k-L)
        mult=__import__('math').prod(comb(ns[g],l[g])-(comb(ns[g],l[g]-1) if l[g] else 0) for g in range(q))
        w=__import__('math').prod(d[g]**l[g] for g in range(q))
        M=[]
        for a in occ:
            row=[]
            for b in occ:
                val=0
                for t in product(*(range(min(a[g],b[g])+1) for g in range(q))):
                    v=__import__('math').prod(comb(a[g],t[g])*comb(nr[g]-t[g],b[g]-t[g])*d[g]**t[g] for g in range(q))
                    val+=v*T(tuple(a[g]-t[g] for g in range(q)),tuple(b[g]-t[g] for g in range(q)))
                row.append(w*val)
            M.append(row)
        predicted*=charpoly(M)**mult; sectors+=1
    assert direct==predicted,(ns,B,d,k,direct,predicted)
    return len(subs),sectors
if __name__=='__main__':
    rng=random.Random(20270101); cases=matdims=sects=0
    for ns in [(4,), (2,2), (3,2), (3,3),(2,2,2),(1,3,2),(4,3),(2,3,2)]:
        for t in range(3):
            q=len(ns); B=[[rng.randrange(-2,3) for h in range(q)] for g in range(q)]
            d=[rng.randrange(-2,3) for _ in range(q)]
            for k in range(sum(ns)+1):
                a,b=check(ns,B,d,k);cases+=1;matdims+=a;sects+=b
    print(f'PASS {cases} exact integer characteristic polynomials; {matdims} ambient dimensions in total, {sects} harmonic sectors.')

