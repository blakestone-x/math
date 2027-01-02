from itertools import product
from collections import Counter
from math import lcm
import random

def counts(w): return Counter(zip(w,w[1:]))
def strip_cycle(w):
    for l in range(1,len(w)):
        for s in range(len(w)-l):
            if w[s]==w[s+l]:
                assert len(set(w[s:s+l]))==l
                return s,l
    raise AssertionError("no cycle")
def linear_counters(a,b,ka,kb):
    return {e:ka*a[e]+kb*b[e] for e in a.keys()|b.keys()}

tested=0
for n in range(1,6):
    pos=set(range(n))|set(range(n+n//2+1,2*n+1))
    for w in product(range(n),repeat=n+1):
        a=counts(w); s,l=strip_cycle(w); b=n//l
        low=w[:s]+w[s+l:]
        high=w[:s]+w[s:s+l]*b+w[s:]
        assert len(low)-1==n-l in pos and len(high)-1==n+b*l in pos
        assert (low[0],low[-1])==(w[0],w[-1])==(high[0],high[-1])
        assert linear_counters(counts(low),counts(high),b,1)=={e:(b+1)*x for e,x in a.items()}
        tested+=1
    for l in range(1,n+1):
        r=n-l
        edges=[(i,i+1) for i in range(n-1)]+[(n-1,r)]
        reachable={0}
        for k in range(2*n+1):
            assert (r in reachable)==(k>=r and (k-r)%l==0)
            reachable={v for u,v in edges if u in reachable}
print("PASS all first-degree walks",tested)

def loop_erase(w):
    p=[]
    for v in w:
        if v in p:p=p[:p.index(v)+1]
        else:p.append(v)
    return p
def decompose(w,n):
    A=counts(w)
    R=A-counts(loop_erase(w)); out=[]
    while R:
        p=[next(iter(R))[0]]
        while True:
            v=next(v for u,v in R if u==p[-1])
            if v in p:
                c=counts(p[p.index(v):]+[v]); break
            p.append(v)
        k=min(R[e] for e in c)
        for e in c:R[e]-=k
        R=+R; out.append((c,k))
    assert len(out)<=n*n
    return A,out
def euler(C,i,j):
    R=C.copy()
    st=[i]; rev=[]
    while st:
        u=st[-1]
        if any(a==u for a,b in R):
            e=next(e for e in R if e[0]==u)
            R[e]-=1
            if R[e]==0:del R[e]
            st.append(e[1])
        else:rev.append(st.pop())
    w=rev[::-1]
    assert not R and w[0]==i and w[-1]==j and counts(w)==C
    return w
rng=random.Random(123456)
tested=0
for n in range(2,8):
    L=lcm(*range(1,n+1)); D=2*L
    M=n*n*D+n
    for rep in range(12):
        w=[rng.randrange(n) for _ in range(M+1)]
        # Also force pure loops and periodic supports.
        if rep==0:w=[0]*(M+1)
        if rep==1:w=[j%n for j in range(M+1)]
        A,types=decompose(w,n)
        c,b=next((c,b) for c,b in types if b*sum(c.values())>D)
        l=sum(c.values()); h=D//l; k=L//l
        assert D%l==L%l==0 and h<b
        lo=A.copy(); hi=A.copy()
        for e,x in c.items():lo[e]-=h*x;hi[e]+=k*x
        assert set(lo)==set(A)==set(hi) and min(lo.values())>0
        assert sum(lo.values())==M-D and sum(hi.values())==M+L
        assert linear_counters(lo,hi,k,h)=={e:(h+k)*x for e,x in A.items()}
        euler(lo,w[0],w[-1]);euler(hi,w[0],w[-1])
        tested+=1
print("PASS shifted Euler-count witnesses",tested)
