from itertools import combinations, product
from math import comb
def add(a,b,q): return a^b if q==4 else (a+b)%q
def neg(a,q): return a if q==4 else -a%q
def mul(a,b,q):
    if q!=4:return a*b%q
    z=0
    while b:
        if b&1:z^=a
        a<<=1
        if a&4:a^=7
        b>>=1
    return z
def dot(a,b,q):
    s=0
    for x,y in zip(a,b):s=add(s,mul(x,y,q),q)
    return s
def rank(M,q):
    if not M:return 0
    A=[list(r) for r in M];r=0
    for j in range(len(A[0])):
        pivot=next((i for i in range(r,len(A)) if A[i][j]),None)
        if pivot is None:continue
        A[r],A[pivot]=A[pivot],A[r];inv=next(i for i in range(1,q) if mul(i,A[r][j],q)==1)
        A[r]=[mul(inv,x,q) for x in A[r]]
        for i in range(r+1,len(A)):
            f=A[i][j]
            if f:A[i]=[add(x,neg(mul(f,y,q),q),q) for x,y in zip(A[i],A[r])]
        r+=1
        if r==len(A):break
    return r
def lcs(x,y):
    dp=[0]*(len(y)+1)
    for a in x:
        previous=0
        for j,b in enumerate(y,1):
            old=dp[j];dp[j]=previous+1 if a==b else max(dp[j],dp[j-1]);previous=old
    return dp[-1]
def rrefs(q,n,k):
    for pivots in combinations(range(n),k):
        free=[(i,j) for i,p in enumerate(pivots) for j in range(p+1,n) if j not in pivots]
        for values in product(range(q),repeat=len(free)):
            A=[[0]*n for _ in pivots]
            for i,p in enumerate(pivots):A[i][p]=1
            for (i,j),v in zip(free,values):A[i][j]=v
            yield A
num=good=exact=checks=0
def test(A,q):
    global num,good,exact,checks
    k,n=len(A),len(A[0]);G=list(zip(*A));msgs=list(product(range(q),repeat=k))
    C=[tuple(dot(x,g,q) for g in G) for x in msgs];assert len(set(C))==q**k
    eps=int((1,)*n in C);ell=max(lcs(x,y) for x,y in combinations(C,2));num+=1;checks+=comb(q**k,2)
    if ell>n-2:return None
    good+=1
    J=[];diff=[]
    for i in range(n-1):
        d=[add(x,neg(y,q),q) for x,y in zip(G[i],G[i+1])]
        if rank(diff+[d],q)>len(diff):J.append(i);diff.append(d)
    assert len(J)==k-eps
    W=[tuple(g)+tuple(neg(v,q) for v in h) for g,h in zip(G,G[1:])]
    image=set()
    for x,y in product(msgs,repeat=2):
        z=x+y
        if any(dot(z,W[i],q) for i in J):continue
        image.add(tuple(dot(z,w,q) for i,w in enumerate(W) if i not in J))
    assert len(image)==q**k
    dh=min(sum(v!=0 for v in z) for z in image if any(z))
    assert dh>=n-ell-1
    assert ell>=2*k-1-eps
    if ell==2*k-1-eps:
        exact+=1;assert dh==n-2*k+eps
    return(q,n,k,eps,ell,dh)
for q,nmax in [(2,7),(3,5)]:
    for n in range(4,nmax+1):
        for A in rrefs(q,n,2):test(A,q)
# Higher dimension exhaustive low-degree binary.
for n in (6,7):
    for A in rrefs(2,n,3):test(A,2)
# Source Example 11 F4, omega=2, omega²=3.
fixture=test([[1,0,0,1,2,1],[0,1,1,1,1,1]],4)
assert fixture==(4,6,2,0,3,2),fixture
print("PASS",num,"codes",checks,"LCS pairs",good,"positive transferred distances",exact,"MDS exact cases","F4 fixture",fixture)
