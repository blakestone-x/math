"""Exact regression: linear recurrence versus all extreme tridiagonal precisions."""
from fractions import Fraction as F
from itertools import product, combinations

def rec(n,a,b,cx,r):
    s=r*a
    for k in range(2,n):
        candidates=[]
        for c in (a,b):
            d=s+c*(1-(r-1)/F(k-1))
            if d<=0: return -1
            candidates.append(c*(1+(r-1)/F(k))-c*c/d)
        s=min(candidates)
    v=s+cx*(1-(r-1)/F(n-1))
    return (v>0)-(v<0)

def det_tridiag(diags, offs):
    prev,cur=F(1), F(1)
    for i,x in enumerate(diags):
        prev,cur=cur,x*cur-(offs[i-1]**2)*prev if i else x
    return cur

def classify(c,r):
    n=len(c)
    diag=[c[k-1]*(1+(r-1)/F(k))+c[k]*(1-(r-1)/F(k)) for k in range(1,n)]
    off=[-c[k] for k in range(1,n-1)]
    # Principal submatrices of a tridiagonal split into consecutive intervals.
    # All principal minors nonnegative iff all consecutive block determinants nonnegative.
    signs=[det_tridiag(diag[i:j],off[i:j-1]) for i in range(n-1) for j in range(i+1,n)]
    if any(v<0 for v in signs): return -1
    if any(det_tridiag(diag[:j],off[:j-1])<=0 for j in range(1,n)): return 0
    return 1

def brute(n,a,b,cx,r):
    return min(classify(c+(cx,),r) for c in product((a,b),repeat=n-1))

num=0
zero=0
for n in range(2,9):
    for r in map(F,['11/10','3/2','2','5/2','3','4','5','7']):
        for b in map(F,['1','6/5','3/2','2','5/2','3','4','8']):
            for cx in (F(1),b,(1+b)/2):
                a=F(1)
                v=rec(n,a,b,cx,r)
                w=brute(n,a,b,cx,r)
                assert v==w,(n,r,b,cx,v,w)
                num+=1
                zero+=v==0
print(f'Exact sign recurrence matches all extreme precision matrices on {num} parameter grids ({zero} singular).')
