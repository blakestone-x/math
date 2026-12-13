"""Construct every polynomial and check exact adjacent differences."""
from collections import Counter
from math import comb, gcd
from tenth import *

P = PERIOD
SCALE = P**9
BIN = [[comb(i,k) for i in range(k,10)] for k in range(10)]


def expand(w,b,a,r,L):
    # w_i coefficients scaled by P^(i-1), low degree first.
    # Multiply w_i by b_i + (h-r)*a_i/L, with final scale P^len(w).
    n = len(w)
    out = [0]*(n+1)
    for i,p in enumerate(w):
        k = P**(n-i)//L
        c = (L*b[i]-r*a[i])*k
        d = a[i]*k
        for t,x in enumerate(p):
            out[t] += c*x
            out[t+1] += d*x
    return tuple(out)


@cache
def old(r):
    j = model(r)
    w = [(1,)]
    for b,a in zip(basis(r),slope(j)):
        w.append(expand(w,b,a,r,period(j)))
    return w


def coeffs(r):
    j = model(r)
    w = old(r%oldperiod(j))
    return expand(w,base(r),E[j],r,period(j))


def least(v):
    n = len(v)
    p = n
    for a in (2,3,5):
        while p%a==0 and v[p//a:]==v[:-p//a]:
            p//=a
    require(n==2**5*3**4*5**3)
    return p


def signed(a,b):
    # Ascending coefficients of F(h)-F(h+1).
    diff = [a[k]-sum(c*x for c,x in zip(BIN[k],b[k:])) for k in range(10)]
    while diff and not diff[-1]:
        diff.pop()
    require(diff)
    s = 1 if diff[-1]>0 else -1
    v = 0
    for x in reversed(diff):
        v = v*START+s*x
        require(v>0,diff)
    return len(diff)-1,s


def main():
    polys = {}
    for j,e in E.items():
        L = period(j)
        require(P%L==0 and L%oldperiod(j)==0 and oldperiod(j)%600==0)
        for r in rays(j):
            a = polys[r] = coeffs(r)
            h = START+(r-START)%L
            x = 0
            for c in reversed(a):
                x = x*h+c
            require(x==SCALE*value(h))
    require(len(polys)==57000)
    rows = [polys[r%period(model(r))] for r in range(P)]
    print('rays',len(polys),'period check',len(rows))
    print('scale / common factor',SCALE//gcd(SCALE,*(gcd(*v) for v in polys.values())))
    print('degree periods 9 to 0',*(least([v[k] for v in rows]) for k in reversed(range(10))))
    print('least period',least(rows))
    print('leading',sorted((str(F(a,SCALE)),n) for a,n in Counter(v[-1] for v in rows).items()))
    signs = [signed(a,b) for a,b in zip(rows,rows[1:]+rows[:1])]
    print('degrees and signs',sorted(Counter(signs).items()))
    d = [s for k,s in signs]
    p = least(d)
    print('sign period',p,'decrease density',F(d.count(1),P))
    basic = {(r-1)%30 for r in S}
    require(all(s==1 for r,s in enumerate(d) if r%30 in basic))
    extra = [r for r,s in enumerate(d[:p]) if r%30 not in basic and s==1]
    print('main decrease residues mod 30',*sorted(basic))
    print('additional residues mod',p,*extra)


if __name__=='__main__':
    main()
