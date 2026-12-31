"""Independent exact finite-field recurrence vs CRT orbit histogram."""
from itertools import product
from collections import Counter
from math import gcd, lcm
import hashlib

def digits(x,p,d):
    a=[]
    for _ in range(d):
        a.append(x%p); x//=p
    return a

def field(p,d):
    q=p**d
    if d==1:
        return q,lambda x,y:(x+y)%p,lambda x,y:x*y%p,lambda x:(-x)%p
    def rem(f,g):
        f=list(f)
        for i in range(len(f)-1,len(g)-2,-1):
            c=f[i]
            for j in range(len(g)):
                f[i-len(g)+1+j]=(f[i-len(g)+1+j]-c*g[j])%p
        return f[:len(g)-1]
    # Monic irreducible by trial division by all monic degrees <= d//2.
    f=next(list(a)+[1] for a in product(range(p),repeat=d)
           if a[0] and all(any(rem(list(a)+[1],list(b)+[1]))
               for k in range(1,d//2+1) for b in product(range(p),repeat=k)))
    dd=[digits(i,p,d) for i in range(q)]
    def pack(a):return sum(x*p**i for i,x in enumerate(a))
    def add(x,y):return pack([(a+b)%p for a,b in zip(dd[x],dd[y])])
    def neg(x):return pack([(-a)%p for a in dd[x]])
    def mul(x,y):
        a=[0]*(2*d-1)
        for i,xi in enumerate(dd[x]):
            for j,yj in enumerate(dd[y]):a[i+j]=(a[i+j]+xi*yj)%p
        return pack(rem(a,f))
    return q,add,mul,neg

def count(L, *eqs):
    ds=[]
    for a,b in eqs:
        d=gcd(a,L)
        if b%d:return 0
        mod=L//d
        r=0 if mod==1 else (b//d)*pow(a//d,-1,mod)%mod
        if any((r-s)%gcd(mod,t) for s,t in ds):return 0
        ds.append((r,mod))
    return L//lcm(*(t for _,t in ds))

def approx_count(q,m,n,h,j):
    L=q*q-1; a=L//m
    P=(q-1,0);Q=(q+1,a)
    p=pow(n,h,L);r=pow(n,j,L)
    R=(p*(r-1)%L,0);S=(p*(r+1)%L,a);U=(2,a)
    sets1=[((P,),1),((Q,),1),((P,Q),-1)]
    sets2=[((R,),1),((S,),1),((R,S),-1)]
    z=sum(i*k*(count(L,*X,*Y)+count(L,*X,*Y,U))
          for X,i in sets1 for Y,k in sets2)
    assert z%2==0
    return z//2

def census(f):
    out=Counter()
    for x in range(len(f)):
        seen={};j=0
        while x not in seen:
            seen[x]=j;j+=1;x=f[x]
        out[seen[x],j-seen[x]]+=1
    return out

def global_lift(q,m,n):
    L=q*q-1;pi=L//gcd(gcd(q-1,q+1),(q-1)//m)
    M=pi;h=0
    while gcd(M,n)>1:
        M//=gcd(M,n);h+=1
    k=1
    if M>1:
        x=n%M
        while x!=1:
            x=x*n%M;k+=1
    return h,k

def main():
    ncases=ncounts=0;branches=Counter();examples={}
    digest=hashlib.sha256()
    for p,d in [(2,1),(3,1),(2,2),(5,1),(7,1),(2,3),(3,2),(11,1),(13,1),(2,4),(17,1),(19,1),(23,1),(5,2),(3,3),(29,1),(31,1),(2,5),(37,1)]:
        q,add,mul,neg=field(p,d)
        a2=add(1,1)
        for alpha in range(1,q):
            m=1;x=alpha
            while x!=1:x=mul(x,alpha);m+=1
            prev=[a2]*q;cur=list(range(q))
            for n in range(1, min(q*q,101)):
                if (n-1)%m==0:
                    hist=census(cur);h,k=global_lift(q,m,n)
                    assert max(i for i,j in hist)==h,(q,alpha,n,h,hist)
                    kap=lcm(*(j for i,j in hist))
                    assert kap==(k//2 if k%2==0 and approx_count(q,m,n,0,k//2)==approx_count(q,m,n,0,k) else k)
                    ncases+=1
                    if gcd(n,q*q-1)>1 and k%2==0:
                        branches['half' if kap*2==k else 'full']+=1
                        examples.setdefault(('half' if kap*2==k else 'full',m>1),(q,m,n,h,k,kap))
                    # Compare all small j incl nondivisors + exact divisors of global period.
                    js=set(range(1,8))|{j for j in range(1,k+1) if k%j==0}
                    for i in range(h+2):
                        for j in js:
                            got=approx_count(q,m,n,i,j)
                            want=sum(v for (a,b),v in hist.items() if a<=i and j%b==0)
                            assert got==want,(q,alpha,m,n,i,j,got,want,hist)
                            ncounts+=1
                    digest.update(repr((q,alpha,n,sorted(hist.items()))).encode())
                prev,cur=cur,[add(mul(x,cur[x]),neg(mul(alpha,prev[x]))) for x in range(q)]
        print('q=',q,'cases=',ncases,'counts=',ncounts,flush=True)
    print('NONPERMUTATION EVEN-k BRANCHES',dict(branches))
    print('examples',examples)
    print('PASS',ncases,'maps',ncounts,'joint cumulative counts; histogram SHA256',digest.hexdigest())

if __name__=='__main__':main()
