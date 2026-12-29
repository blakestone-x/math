from collections import Counter
from itertools import combinations
from math import gcd
def scan(m):
    n=2*m; full=(1<<n)-1
    counts=Counter()
    def rot(x,j):
        return ((x<<j)|(x>>(n-j))) & full if j else x
    def add(a,b):
        return ((a//n)^(b//n))*n+(a+b)%n
    def cos(a): return 2*(a//n)+(a%2)
    H=set(range(0,n,2))
    def visit(A,B,start,W):
        if len(W)==n-2:
            counts['total']+=1
            miss=[x for x in H if not (A>>x)&1]
            t=Counter(map(cos,W))
            ok=t[0]==0 and sum(t[i]%2 for i in range(1,4))==2
            cand=set()
            if ok:
                for x,y in combinations(W,2):
                    if cos(x)==cos(y):cand.add(add(x,y))
                for x,y,z in combinations(W,3):
                    if len({cos(x),cos(y),cos(z)})==3:cand.add(add(add(x,y),z))
                if m==2 and not cand:cand={2}
                ok=len(cand)==1 and all(h in H and gcd(h//2,m)==1 for h in cand)
            assert bool(miss)==ok,(m,W,miss,cand)
            if ok:
                h=next(iter(cand))
                assert miss==[(-h)%n],(m,W,miss,cand)
                counts['exceptions']+=1
                if B&1:counts['projection_zero']+=1
                if all(t[i] for i in range(1,4)):counts['all_three']+=1
            return
        for a in range(start,2*n):
            b,j=divmod(a,n)
            if (((B if b else A)>>((-j)%n))&1):continue
            x,y=rot(A,j),rot(B,j)
            if b:x,y=y,x
            visit(A|x,B|y,a,W+(a,))
    visit(1,0,1,())
    phi=sum(gcd(i,m)==1 for i in range(1,m+1))
    assert counts['exceptions']==phi*((18*m-27) if m%2 else (24*m-36))
    return counts
expected={2:(23,12,6,0),3:(306,54,46,18),4:(816,120,100,48),5:(1632,252,228,108),6:(1424,216,188,96),7:(3960,594,546,270),8:(4192,624,552,288)}
for m,want in expected.items():
    c=scan(m)
    row=tuple(c[k] for k in ('total','exceptions','projection_zero','all_three'))
    assert row==want,(m,row,want)
    print(m,*row,flush=True)
