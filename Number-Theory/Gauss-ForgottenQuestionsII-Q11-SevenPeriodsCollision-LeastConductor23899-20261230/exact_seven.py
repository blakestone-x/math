"""Exact exhaustive scan for e=7 up to n=23899; no probabilistic arithmetic."""
from math import isqrt
from verify import prime
from collections import Counter
def prime_factors(n):
    out=[]
    d=2
    while d*d<=n:
        if n%d==0:
            out.append(d)
            while n%d==0:n//=d
        d=3 if d==2 else d+2
    if n>1:out.append(n)
    return out
def root(n):
    qs=prime_factors(n-1)
    return next(g for g in range(2,n) if all(pow(g,(n-1)//q,n)!=1 for q in qs))
def det(a):
    a=[row[:] for row in a];s=1;p=1
    for i in range(len(a)-1):
        j=next((j for j in range(i,len(a)) if a[j][i]),None)
        if j is None:return 0
        if j!=i:a[i],a[j]=a[j],a[i];s=-s
        v=a[i][i]
        for j in range(i+1,len(a)):
            for k in range(i+1,len(a)):
                q=a[j][k]*v-a[j][i]*a[i][k]
                assert q%p==0;a[j][k]=q//p
            a[j][i]=0
        p=v
    return s*a[-1][-1]
def norms(n,e):
    g=root(n);m=(n-1)//e
    C=[[] for _ in range(e)];cls=[None]*n
    a=1
    for i in range(n-1):
        cls[a]=i%e;C[i%e].append(a);a=a*g%n
    assert a==1 and all(len(c)==m for c in C)
    M=[]
    for c in C:
        z=c[0];cnt=Counter(cls[(z-x)%n] for x in C[0] if x!=z)
        M.append([cnt[j]-m*(j==cls[n-1]) for j in range(e)])
    ans=[]
    for j in range(1,e//2+1):
        A=[[M[r][s]-M[(r-j)%e][(s-j)%e] for s in range(e)] for r in range(e)]
        a=abs(det(A));assert a and a%n==0;ans.append(a//n)
    return g,ans
e=7;count=0;num_norms=0;hits=[];largest=0
for n in range(3,23900):
    if (n-1)%e or not e<(n-1)/2 or not prime(n):continue
    count+=1;g,ns=norms(n,e)
    for j,a in enumerate(ns,1):
        largest=max(largest,a);num_norms+=1
        for p in prime_factors(a):
            if p%n==1:hits.append((n,e,p,j,a))
assert hits==[(23899,7,95597,2,229528397)]
print('exact exhaustive e=7',count,'prime conductors',num_norms,'norms','max norm/n',largest)
print('hits',hits)
print('PASS')
