from itertools import product
from math import gcd
from collections import Counter
def field(p,n):
    Q=p**n
    digits=[tuple((a//p**i)%p for i in range(n)) for a in range(Q)]
    def add(a,b):return sum(((x+y)%p)*p**i for i,(x,y) in enumerate(zip(digits[a],digits[b])))
    for poly in product(range(p),repeat=n):
        if not poly[0]:continue
        def step(a):
            d=digits[a]; t=d[-1]
            return sum((((d[i-1] if i else 0)-t*poly[i])%p)*p**i for i in range(n))
        ex=[1];u=step(1)
        while u!=1 and len(ex)<Q-1 and u:
            ex.append(u);u=step(u)
        if len(ex)==Q-1 and u==1:
            log={a:i for i,a in enumerate(ex)}
            assert len(log)==Q-1
            return ex,log,add
    raise AssertionError("no primitive polynomial")
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def power(a,n):
    b=(1,0)
    for _ in range(n):b=mul(a,b)
    return b
I=[(1,0),(0,1),(-1,0),(0,-1)]
def jacobi(ex,log,add,one=1):
    r=s=0; Q=len(ex)+1
    for a in ex:
        b=add(one,ex[(log[a]+(Q-1)//2)%(Q-1)])
        if not b:continue
        c=(-1)**log[b];x,y=I[log[a]%4];r+=c*x;s+=c*y
    return r,s
for p,e in [(3,1),(5,1),(7,1),(3,2),(13,1),(17,1),(5,2),(7,2),(3,4),(13,2)]:
    q=p**e;Q=q*q;N=2*(q+1)
    ex,log,add=field(p,2*e)
    z0=(1+(Q-1)//2)%N
    us=[0]+[ex[(1+2*j*(q+1))%(Q-1)] for j in range(q-1)]
    chi=lambda x:0 if x==0 else (-1)**log[x]
    F=[(q+sum(chi(add(ex[z],v)) for v in us))//2 for z in range(N)]
    assert all(F[z]%2==((z%2==0)+(z==z0)) for z in range(N))
    assert all(F[z]+F[(z+q+1)%N]==(1 if z%(q+1)==z0%(q+1) else q+1) for z in range(N))
    assert sum(F)==q*q+q+1
    R=lambda a:(z0-a)%N
    assert all(R(R(a))==a and R(a)%2!=a%2 for a in range(N))
    # For q=1 mod4 quartic Fourier and positive branch.
    if q%4==1:
        J=jacobi(ex,log,add)
        H=tuple(sum(F[a]*I[a%4][k] for a in range(N)) for k in range(2))
        assert H==mul(tuple(-x for x in I[z0%4]),J)
        if p%4==3:
            assert J==(-q,0)
            lam=I[z0%4][1]
            w=[I[a%4][0]-lam*I[a%4][1] for a in range(N)]
            assert all(w[R(a)]==-w[a] for a in range(N))
            assert all(sum(F[(a+b)%N]*w[b] for b in range(N))==-q*w[a] for a in range(N))
        else:
            # Restriction to primitive subfield generator induced by K norm.
            xp=[ex[j*(Q-1)//(p-1)] for j in range(p-1)]
            lp={a:j for j,a in enumerate(xp)}
            J0=jacobi(xp,lp,add)
            A=power(J0,e)
            assert J==tuple(-x for x in mul(A,A))
            assert gcd(*A)==1 and A[0]**2+A[1]**2==q and A[1]!=0
            assert gcd(A[0]+A[1],A[0]-A[1])==1
    # Select every initial R-pair count in G/J for all even m.
    M=q+1; pairs=[(a,R(a)%M) for a in range(M) if a<R(a)%M]
    assert len(pairs)==M//2
    for count in range(len(pairs)+1):
        sel={a for pair in pairs[:count] for a in pair};X=[int(a%M in sel) for a in range(N)]
        m=2*count
        assert sum(X)==2*m
        assert all(sum(F[(a+b)%N]*X[b] for b in range(N))==(q+1)*m-q*X[a] for a in range(N))
    print('PASS q=%d, quotient %d, all %d even m, quartic %s'%(q,N,len(pairs)+1,str(J) if q%4==1 else 'not odd'))

