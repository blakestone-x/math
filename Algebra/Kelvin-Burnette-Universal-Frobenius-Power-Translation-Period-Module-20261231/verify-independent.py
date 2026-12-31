from itertools import product
from math import comb
from collections import Counter
def comp(m,s):
    if m==1:
        yield (s,)
    else:
        for a in range(s+1):
            for tail in comp(m-1,s-a):yield (a,)+tail
def coeff_poly_mul(A,B):
    C=Counter()
    for i,v in A.items():
        for j,w in B.items():C[i+j]+=v*w
    return C
def formula(p,m,a):
    r=p**a;A=comb(m+p-2,p-1)
    H=Counter()
    for j in range(a):
        low=Counter({0:1})
        for i in range(m):low=coeff_poly_mul(low,{s:1 for s in range(p**j)})
        column={s*p**j:comb(m+s-1,s) for s in range(p-1)}
        for d,c in coeff_poly_mul(low,column).items():
            H[d+r-p**(j+1)]+=A**(a-1-j)*c
    return H
cases=[(2,m,a) for m in range(1,6) for a in range(1,5) if 2**(m*a)<=20000]
cases += [(3,m,a) for m in range(1,5) for a in range(1,4) if 3**(m*a)<=20000]
cases += [(5,m,a) for m in range(1,4) for a in range(1,3) if 5**(m*a)<=20000]
# Direct generator divisibility with full scan (no use of lex criterion in scan).
checks=points=ngens=0
for p,m,a in cases:
    r=p**a
    col=list(comp(m,p-1))
    gens=[tuple(sum(columns[j][i]*p**j for j in range(a)) for i in range(m))
          for columns in product(col,repeat=a)]
    A=comb(m+p-2,p-1);B=comb(m+p-2,p-2)
    assert len(gens)==len(set(gens))==A**a
    ngens+=len(gens)
    H=Counter()
    for e in product(range(r),repeat=m):
        points+=1
        good=True
        for f in gens:
            checks+=1
            if all(x>=y for x,y in zip(e,f)):
                good=False
                break
        digits=tuple(sum((z//p**j)%p for z in e) for j in reversed(range(a)))
        assert good==(digits<(p-1,)*a),(p,m,a,e,digits)
        if good:H[sum(e)]+=1
    assert H==formula(p,m,a)
    assert sum(H.values())==sum(A**(a-1-j)*B*p**(m*j) for j in range(a))
    top=r-2 if m==1 else r+(m-2)*p**(a-1)-m
    assert max(H)==top
print("PASS",len(cases),"cases",points,"exponent vectors",ngens,"generator entries",checks,"direct divisibility tests")
