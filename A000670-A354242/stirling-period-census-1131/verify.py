"""Exact tests for the census; Python 3.9+, no dependencies."""
from collections import Counter
from itertools import product
from math import gcd, lcm, factorial
def v(x,p):
    assert x
    j=0
    while x%p==0: j+=1; x//=p
    return j
def f(k,p): return v(factorial(k),p)
def fac(m):
    ans=[]
    for p in range(2,m+1):
        if m%p==0:
            e=v(m,p); ans.append((p,e)); m//=p**e
        if m==1: break
    return ans
def lam(p,e): return (p-1)*p**(e-1)//(2 if p==2 and e>=3 else 1)
def divs(t): return [i for i in range(1,t+1) if not t%i]
def cost(p,e,special=0,s=0):
    return sum(max(0,e-i-f(i+special,p)-s-(special>0)) for i in range(e))
def zero(p,e,L):
    if L==0: return cost(p,e)
    # digit recursion; stream at depth 0 is the merge of p-1 unit children
    # and the recursively weighted zero child. All entries capped at e.
    u=[i+f(i,p) for i in range(e) for _ in range(p-1)]
    deep=[e]*e
    for _ in range(e):
        deep=[min(e,L+i+b) for i,b in enumerate(sorted(u+deep)[:e])]
    return sum(e-b for b in deep)
def expcount(p,e,L,T):
    a=cost(p,e)
    b=cost(p,e,2 if p==2 and T%2==0 else 1,v(T,p))
    return a-zero(p,e,L)+gcd(T,p-1)*(a-b)
def census(m):
    F=fac(m)
    R=max((e for p,e in F),default=0)
    H=lcm(*(lam(p,e) for p,e in F))
    W={}
    for L in range(R+1):
        for T in divs(H):
            k=1
            for p,e in F: k*=p**expcount(p,e,L,T)
            W[L,T]=k-sum(x for (u,t),x in W.items() if u<=L and T%t==0)
    return {j:k for j,k in W.items() if k}
def length(m):
    k=0
    while factorial(k)%m:k+=1
    return k
def literal(m):
    # Generate the actual EGF coefficients by S(n,j)=j S(n-1,j)+S(n-1,j-1).
    # Detect eventual periodicity from the finite orbit of all Stirling columns,
    # without using lambda or the claimed onset bound.
    D=length(m)
    row=tuple(int(j==0) for j in range(D))
    states={}
    while row not in states:
        states[row]=len(states)
        row=tuple((j*row[j]+(row[j-1] if j else 0))%m for j in range(D))
    start=states[row]; h=len(states)-start
    rows=list(states)
    counts=Counter()
    for weights in product(*(range(0,m,gcd(factorial(j),m)) for j in range(D))):
        a=[sum(x*y for x,y in zip(r,weights))%m for r in rows]
        t=next(d for d in divs(h) if a[start:]==a[start:start+d]*(h//d))
        u=start
        while u and a[u-1]==a[u+t-1]:u-=1
        counts[u,t]+=1
    return counts
def image(p,e,L,T):
    # Independent: diagonalize h(x)x^j over Z/p^e by least-valuation pivots.
    m=p**e; D=length(m)
    A=[[(pow(x,L+j,m)*(pow(x,T,m)-1))%m for j in range(D)] for x in range(D)]
    score=0
    while A:
        k,i,j=min(((v(z,p),i,j) for i,row in enumerate(A)
                  for j,z in enumerate(row) if z),default=(e,0,0))
        if k==e: break
        score+=e-k
        b=A.pop(i)
        inv=pow(b[j]//p**k,-1,m)
        for i,r in enumerate(A):
            c=(r[j]//p**k)*inv%m
            A[i]=[(y-c*x)%m for y,x in zip(r,b)]
    return score
if __name__=='__main__':
    for m in (1,2,3,4,5,6,8,9,10,12,16):
        w=census(m)
        assert literal(m)==w
        print('literal',m,'sequences',sum(w.values()),'cells',len(w))
        if m==16: print('mod 16:', w)
    tests=0
    for p,E in [(2,13),(3,8),(5,6),(7,4),(11,3)]:
        for e in range(1,E+1):
            D=length(p**e)
            total=sum(e-f(i,p) for i in range(D))
            assert total==p*cost(p,e)
            for L in range(e+1):
                for T in divs(lam(p,e)):
                    assert expcount(p,e,L,T)==total-image(p,e,L,T),(p,e,L,T)
                    tests+=1
            for j in range(e//2+1):
                a=sum(max(0,j-i-i//(p-1)-f(i//(p-1),p)) for i in range(j))
                assert zero(p,e,e-j)==a
            for j in range(max(0,e-2) if p==2 else e):
                t=lam(p,e)//p**j
                b=sum(max(0,j+(p==2)-i-f(i+(2 if p==2 else 1),p)) for i in range(j+1))
                assert total-expcount(p,e,e,t)==(p-1)*b
    print('independent modular matrix checks:',tests)
    for e in range(3,14):
        m=2**e
        for T in divs(lam(2,e)):
            u=pow(5,lam(2,e)//T,m)
            assert next(t for t in divs(lam(2,e)) if pow(u,t,m)==1)==T
            for L in range(e+1):
                a=[(pow(u,n,m)+pow(2,e-L+n,m))%m for n in range(e+2*T)]
                assert a[L:-T]==a[L+T:] and (not L or a[L-1]!=a[L-1+T])
    print('2-adic witnesses e=3..13 pass')
