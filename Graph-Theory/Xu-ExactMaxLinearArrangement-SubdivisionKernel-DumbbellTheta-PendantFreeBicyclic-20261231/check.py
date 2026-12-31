"""Exact integer replay of all parity cases and independent graph checks."""
from collections import Counter
from itertools import product

def hist(length,s,t):
    r=length-1
    if (s==t)!=(r%2==0): r-=1
    if r<0: return None
    return Counter({2*s:(r+1)//2,-2*s:r//2,0:length-1-r})

def score(H):
    assert sum(k*v for k,v in H.items())==0
    twice=sum((j-i)*H[i]*H[j] for i in H for j in H if j>i)
    assert twice%2==0
    return twice//2

def endpoint_hist(core,L,signs):
    H=Counter(); b=Counter()
    for (u,v),ell,s,t in zip(core,L,signs[::2],signs[1::2]):
        h=hist(ell,s,t)
        if h is None:return None
        H+=h; b[u]-=s;b[v]+=t
    H.update(b.values())
    return H

def cases(core,L):
    for sig in product((-1,1),repeat=2*len(core)):
        H=endpoint_hist(core,L,sig)
        if H is not None:yield sig,score(H)

D=[(0,0),(1,1),(0,1)]
T=[(0,1)]*3
F=[(0,0)]*2

def order(core,L):return len(set(v for e in core for v in e))+sum(ell-1 for ell in L)
def correction(typ,n,L):
    r=sum(x%2 for x in L[:2]) if typ in 'DF' else sum(x%2 for x in L)
    return ((1,3,3) if n%2==0 else (1,1,4))[r] if typ=='D' else ((2,3,1,1)[r] if typ=='T' else (1,2,3)[r])
def expected(typ,core,L):
    n=order(core,L)
    return n*n//2+n-correction(typ,n,L)

def verify_affine(typ,core,L):
    """The difference expected−score is affine in n across fixed parity.
       Thus nonnegative at minimum and nonnegative slope suffice."""
    i=next(i for i,x in enumerate(L) if x>1)
    L2=list(L);L2[i]+=2
    n=order(core,L)
    B=expected(typ,core,L)
    B2=expected(typ,core,L2)
    A=dict(cases(core,L));A2=dict(cases(core,L2))
    assert A.keys()==A2.keys()
    assert all(B-s>=0 and B2-A2[sig]>=B-s for sig,s in A.items())
    witnesses=[sig for sig,s in A.items() if s==B and A2[sig]==B2]
    assert witnesses
    return (len(A),n,correction(typ,n,L), B-max(A.values()), ''.join('+' if x>0 else '-' for x in witnesses[0]))

# Every core parity and unit-edge pattern exactly once up to path swaps.
nc=ns=0
for typ,core,mins in [('D',D,[(a,b,c) for a in(3,4) for b in(3,4) if a<=b for c in(1,2,3)]),('T',T,[L for L in product((1,2,3),repeat=3) if tuple(sorted(L))==L and L.count(1)<=1]),('F',F,[(a,b) for a in(3,4) for b in(3,4) if a<=b])]:
    for L in mins:
        row=verify_affine(typ,core,L)
        nc+=1;ns+=row[0]
        print(typ,L,*row)

def edges(core,L):
    n=len(set(v for e in core for v in e)); E=[]
    for (u,v),ell in zip(core,L):
        chain=[u]+list(range(n,n+ell-1))+[v]; n+=ell-1
        E.extend(zip(chain,chain[1:]))
    assert all(u!=v for u,v in E) and len(set(tuple(sorted(e)) for e in E))==len(E)
    return n,E

def subset_dp(n,E):
    # Independent recurrence: prefix cut sizes plus last-vertex deletion.
    adj=[0]*n
    for u,v in E:adj[u]|=1<<v;adj[v]|=1<<u
    cut=[0]*(1<<n); dp=[0]*(1<<n)
    for mask in range(1,1<<n):
        x=mask&-mask;v=x.bit_length()-1;old=mask^x
        cut[mask]=cut[old]+adj[v].bit_count()-2*(adj[v]&old).bit_count()
        M=mask;best=0
        while M:
            x=M&-M;M^=x;best=max(best,dp[mask^x])
        dp[mask]=cut[mask]+best
    return dp[-1]

nd=0
for typ,core,Ls in [
    ('D',D,product(range(3,9),range(3,9),range(1,8))),
    ('T',T,product(range(1,9),repeat=3)),
    ('F',F,product(range(3,9),repeat=2))]:
    for L in Ls:
        if typ=='D' and L[0]>L[1] or typ in 'TF' and tuple(sorted(L))!=L:continue
        if typ=='T' and L.count(1)>1:continue
        if order(core,L)>13:continue
        n,E=edges(core,L)
        s=subset_dp(n,E)
        assert s==expected(typ,core,L)==max(v for _,v in cases(core,L)),(typ,L,s)
        nd+=1

# Independent known Eriksson biregular example: two chains K2,3 switched.
E=[(i,j) for i in (1,2) for j in (6,7,8)]+[(i,j) for i in (9,10) for j in (3,4,5)]
E.remove((1,6)); E.remove((9,5)); E += [(1,5),(9,6)]
assert sum(abs(u-v) for u,v in E)==64
assert subset_dp(10,[(u-1,v-1) for u,v in E])==64
print('PASS parity/minimum/affine cases',nc,'endpoint patterns',ns,'independent explicit graph DPs',nd+1)
