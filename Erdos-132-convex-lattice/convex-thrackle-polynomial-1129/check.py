"""Check the exact bivariate closed form by a chord DFS and an independent recurrence."""
from collections import Counter
from itertools import combinations
from math import comb

def chord_poly(h):
    def crosses(e,f):
        a,b=e;c,d=f
        return a in f or b in f or (a<c<b)!=(a<d<b)
    P=Counter()
    def walk(A,m,V):
        P[m,len(V)]+=1
        for j,e in enumerate(A):
            walk([f for f in A[j+1:] if crosses(e,f)],m+1,V|set(e))
    walk(list(combinations(range(h),2)),0,set())
    return P

def mul(p,v):
    out=Counter()
    for (e,a),c in p.items():
        for (f,b),d in v.items():out[e+f,a+b]+=c*d
    return out
def formula(n):
    p=Counter({(0,0):1})
    for e in range(1,n+1):
        for m in range((e+1)//2,e+1):
            num=e*(comb(m,e-m)*2**(2*m-e)-(2*m if e==m else 0))
            den=2*m
            if num<0 or num%den:raise AssertionError((e,m))
            if num:p[m,e]=comb(n,e)*(num//den)
    return p

# Half trace of powers of the shifted matrix has first two terms
# 1, 1+xy and recurrence trace times B_(h-1) minus determinant times B_(h-2).
B=[Counter({(0,0):1}), Counter({(0,0):1,(1,1):1})]
tr={(0,0):2,(1,1):2}
det={(0,0):1,(1,1):2,(1,2):-1}
for h in range(2,81):
    V=mul(B[-1],tr)
    V.subtract(mul(B[-2],det))
    B.append(V)
for h,p in enumerate(B):
    c=p.copy()
    for e in range(1,h+1):c[e,e]-=e*comb(h,e)
    assert all(v>=0 for v in c.values())
    assert +c==formula(h)
    if h<=9:
        assert +c==chord_poly(h)
        print(h,sum(c.values()),[sum(v for (r,e),v in c.items() if r==m) for m in range(h+1)])
print('PASS literal bivariate chord census n=0..9, trace vs cut coefficients n=0..80')
