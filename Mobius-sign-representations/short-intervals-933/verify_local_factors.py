from fractions import Fraction
from math import comb, factorial
from itertools import product
from collections import Counter

def cyclic(k,M,allowed):
    counts=[1]+[0]*(M-1)
    for _ in range(k): counts=[sum(counts[(i-j)%M] for j in allowed) for i in range(M)]
    return counts

def factor(k,q,n):
    return Fraction((q-1)**k+(-1)**k*(q*(n%q==0)-1),q**k)

def stars(k,H,r):
    def B(t): return comb(t+k-1,k-1) if t>=0 else 0
    return sum((-1)**j*comb(k,j)*B(r-k-j*H) for j in range(k+1))

def mu(n):
    v=1;p=2
    while p*p<=n:
        if n%p==0:
            n//=p;v=-v
            if n%p==0:return 0
        p+=1
    return -v if n>1 else v

def main():
    local=crt=slices=binary=0
    for k in range(2,8):
        for q in [4,9,25,49]:
            vals=cyclic(k,q,range(1,q))
            for n,v in enumerate(vals):
                assert Fraction(v,q**(k-1))==factor(k,q,n)
                local+=1
        for M,mods in [(36,[4,9]),(100,[4,25])]:
            vals=cyclic(k,M,[i for i in range(M) if all(i%q for q in mods)])
            for n,v in enumerate(vals):
                f=Fraction(1)
                for q in mods:f*=factor(k,q,n)
                assert Fraction(v,M**(k-1))==f
                crt+=1
        for H in range(2,7):
            hist=Counter(map(sum,product(range(1,H+1),repeat=k)))
            for r in range(k*H+1):
                assert hist[r]==stars(k,H,r)
                slices+=1
    for X,H in [(0,100),(100,65),(997,101)]:
        m={i:mu(i) for i in range(X+1,X+H+1)}
        for n in range(2*X,2*(X+H)+1):
            rows=[(v,m[n-i]) for i,v in m.items() if n-i in m]
            sf=sum(u*u*v*v for u,v in rows);e=sum(u*u*v for u,v in rows);C=sum(u*v for u,v in rows)
            for a,b in product([1,-1],repeat=2):
                assert 4*rows.count((a,b))==sf+(a+b)*e+a*b*C
                binary+=1
    for H in range(2,100,2):
        r=3*H//2
        vol=Fraction(sum((-1)**j*comb(3,j)*max(0,r-j*H)**2 for j in range(4)),2)
        assert vol==Fraction(3*H**2,4)
    print('local residue counts',local,'CRT counts',crt,'integer slices',slices,'binary sign identities',binary,'centered ternary volumes',49)

if __name__=='__main__': main()
