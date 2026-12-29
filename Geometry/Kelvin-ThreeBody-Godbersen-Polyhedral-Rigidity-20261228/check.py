
from fractions import Fraction as F
from itertools import combinations,product
def rank(rows):
    a=[list(map(F,r)) for r in rows];r=0
    if not a:return 0
    for i in range(len(a[0])):
        p=next((j for j in range(r,len(a)) if a[j][i]),None)
        if p is None:continue
        a[p],a[r]=a[r],a[p];x=a[r][i]
        a[r]=[z/x for z in a[r]]
        for j in range(r+1,len(a)):
            x=a[j][i];a[j]=[u-x*v for u,v in zip(a[j],a[r])]
        r+=1
        if r==len(a):break
    return r
def solve(A,b):
    a=[list(map(F,r))+[F(v)] for r,v in zip(A,b)];n=len(b)
    for i in range(n):
        p=next((j for j in range(i,n) if a[j][i]),None)
        if p is None:return None
        a[i],a[p]=a[p],a[i];x=a[i][i];a[i]=[z/x for z in a[i]]
        for j in range(n):
            if j==i:continue
            x=a[j][i];a[j]=[u-x*v for u,v in zip(a[j],a[i])]
    return tuple(r[-1] for r in a)
def dot(u,v):return sum(x*y for x,y in zip(u,v))
def vertices(n,b,c):
    A=[tuple(-int(i==j) for i in range(n)) for j in range(n)]+[(1,)*n,(1,)+(0,)*(n-1)]
    h=[0]*n+[b,c];out=set()
    for I in combinations(range(n+2),n):
        v=solve([A[i] for i in I],[h[i] for i in I])
        if v is not None and all(dot(a,v)<=r for a,r in zip(A,h)):out.add(v)
    return out
def face(V,u):
    h=max(dot(u,x) for x in V)
    S=[x for x in V if dot(u,x)==h]
    return h,rank([[a-b for a,b in zip(x,S[0])] for x in S]),set(S)
n=4; j=2;u=(1,0,1,1);v=(0,0,-1,-1);w=tuple(a+b for a,b in zip(u,v))
passed=0
for a in [F(1,5),F(1,2),F(4,5)]:
    K=vertices(n,1,a);hu,du,fu=face(K,u);hv,dv,fv=face(K,v);hw,dw,fw=face(K,w)
    assert hu+hv-hw==1-a and not fu&fv
    for b,c,b2,c2 in product([F(1,2),F(1),F(2)],repeat=4):
        L=vertices(n,b,c);M=vertices(n,b2,c2)
        assert face(L,u)[1]==j and face(M,v)[1]==n-j
        passed+=1
print("Exact rational H-polytope vertices / face dimensions:",passed,"support-gap/qualifying partner triples passed; truncated caps 1/5,1/2,4/5")

