"""Exact graph-distance diagnostics for literal and corrected MSR reductions."""
from itertools import combinations,product
from collections import deque
from heapq import heappush,heappop
import random
class G:
    def __init__(self):self.e={};self.serial=0
    def edge(self,u,v,w=1):
        assert u!=v and v not in self.e.get(u,{})
        self.e.setdefault(u,{})[v]=w; self.e.setdefault(v,{})[u]=w
    def path(self,u,v,L):
        for _ in range(L-1):
            z=('fresh',self.serial);self.serial+=1;self.edge(u,z);u=z
        self.edge(u,v)
    def dist(self,x):
        if all(w==1 for d in self.e.values() for w in d.values()):
            q=deque([x]);d={x:0}
            while q:
                u=q.popleft()
                for v in self.e[u]:
                    if v not in d:d[v]=d[u]+1;q.append(v)
            return d
        q=[(0,0,x)];d={x:0};s=1
        while q:
            z,_,u=heappop(q)
            if z!=d[u]:continue
            for v,w in self.e[u].items():
                if z+w<d.get(v,10**20):
                    d[v]=z+w;heappush(q,(z+w,s,v));s+=1
        return d
    def cover(self,ds,rs):
        return all(any(d.get(v,10**20)<=r for d,r in zip(ds,rs)) for v in self.e)
def radii(t,B):
    if not t:yield []
    else:
        for x in range(B+1):
            for v in radii(t-1,B-x):yield [x]+v
def first_source():
    g=G();A=[('v',i,h) for i in range(2) for h in range(2)]
    for i in range(2):
        for h in range(2):
            u=('v',i,h);g.path(u,('x',i),2**i)
            for j in range(3):g.path(u,('private',i,j),2**(i+1))
    for i in range(2):g.path(('v',i,0),'w',2**(i+1))
    d={x:g.dist(x) for x in A};tests=0
    for t in (1,2):
        for cs in combinations(A,t):
            for rs in radii(t,6):
                assert not g.cover([d[x] for x in cs],rs);tests+=1
    return tests
def second_source(N,uw):
    g=G();A=[('a',i,s) for i in range(2) for s in (0,1)];B=[8,16,64,128]
    link=g.path if uw else g.edge
    for x,b in zip(A,B):
        for j in range(5):link(x,('private',x,j),b)
    for i in range(2):
        for h in (1,2):
            link(A[2*i],('v',i,h),B[2*i]+h)
            link(A[2*i+1],('v',i,h),B[2*i+1]+3-h)
    for idx,(i,h,j,l) in enumerate(N):
        for a,z in ((i,h),(j,l)):
            link(A[2*a],('w',idx),B[2*a]+z+1)
            link(A[2*a+1],('w',idx),B[2*a+1]+3-z)
    return g,A,B
def shared(k,n,N):
    g=G();A=[('v',i,h) for i in range(k) for h in range(n)];R=[2**(i+1) for i in range(k)]
    for i in range(k):
        V=[('v',i,h) for h in range(n)]
        for u,v in combinations(V,2):g.edge(u,v)
        for u in V:g.edge(u,('p',i))
        g.path(('p',i),('tip',i),R[i]-1)
    for idx,(i,h,j,l) in enumerate(N+[(i,-1,i+1,-1) for i in range(k-1)]):
        for a,z in ((i,h),(j,l)):
            q=('port',idx,a)
            for t in range(n):
                if t!=z:g.edge(('v',a,t),q)
            g.path(q,('w',idx),R[a]-1)
    return g,A,R
def balanced(k,n,N,uw):
    g=G();A=[('a',i,s) for i in range(k) for s in (0,1)];B=[2**(j+3)*(k*n+1) for j in range(2*k)]
    link=g.path if uw else g.edge
    for x,b in zip(A,B):
        for j in range(1 if uw else 2*k+1):link(x,('priv',x,j),b)
    for i in range(k):
        for h in range(n):
            link(A[2*i],('v',i,h),B[2*i]+h)
            link(A[2*i+1],('v',i,h),B[2*i+1]+n-h)
    for idx,(i,h,j,l) in enumerate(N+[(i,0,i+1,0) for i in range(k-1)]):
        dummy=idx>=len(N);w=('w',idx)
        for a,z in ((i,h),(j,l)):
            if uw:link(A[2*a],w,B[2*a]+z);link(A[2*a+1],w,B[2*a+1]+n-1-z)
            elif dummy:link(A[2*a],w,B[2*a]);link(A[2*a+1],w,B[2*a+1])
            else:link(A[2*a],w,B[2*a]+z+1);link(A[2*a+1],w,B[2*a+1]+n-z)
        if uw and not dummy:g.edge(w,('tip',idx))
    return g,A,B
def clique(L,N): return all(not(L[i]==h and L[j]==l) for i,h,j,l in N)
print('PASS literal first subdivision, all allowed center/radius choices:',first_source())
N=[(0,h,1,l) for h,l in product((1,2),repeat=2)]
g,A,B=second_source(N,False)
assert g.cover([g.dist(x) for x in A],[b+(2 if i%2 else 0) for i,b in enumerate(B)])
print('PASS literal weighted second no-instance with zero sentinel')
g,A,B=second_source([e for e in N if (e[1],e[3])!=(1,1)],True)
d=[g.dist(x) for x in A]
for a,c in product(range(3),repeat=2):
    assert not g.cover(d,[B[0]+a,B[1]+2-a,B[2]+c,B[3]+2-c])
print('PASS literal second subdivision, all 9 forced excess assignments')
rng=random.Random(20261230);cases=c1=full=wgt=unw=0
for k in (2,3):
    n=2;P=[(i,h,j,l) for i,j in combinations(range(k),2) for h,l in product(range(n),repeat=2)]
    masks=range(1<<len(P)) if k==2 else [rng.randrange(1<<len(P)) for _ in range(6)]
    for mask in masks:
        N=[e for t,e in enumerate(P) if mask>>t&1];cases+=1
        g,A,R=shared(k,n,N);d={x:g.dist(x) for x in A}
        for L in product(range(n),repeat=k):
            assert g.cover([d[('v',i,h)] for i,h in enumerate(L)],R)==clique(L,N);c1+=1
        if k==2:
            have=False
            for t in range(1,k+1):
                for cs in combinations(A,t):
                    for rs in radii(t,sum(R)):
                        have |= g.cover([d[x] for x in cs],rs);full+=1
            assert have==any(clique(L,N) for L in product(range(n),repeat=k))
        for uw in (False,True):
            g,A,B=balanced(k,n,N,uw);d=[g.dist(x) for x in A]
            for L in product(range(n),repeat=k):
                rs=[b+(L[i//2] if i%2==0 else n-1-L[i//2]) for i,b in enumerate(B)]
                assert g.cover(d,rs)==clique(L,N)
                if uw:unw+=1
                else:wgt+=1
print('PASS repaired instance cases:',cases)
print('PASS shared-tail canonical labels:',c1)
print('PASS shared-tail full allowed choices:',full)
print('PASS weighted repair canonical labels:',wgt)
print('PASS pendant repair canonical labels (every subdivided vertex tested):',unw)

