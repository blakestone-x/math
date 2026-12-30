from itertools import product, combinations
from random import Random
from functools import lru_cache
from math import isqrt
rng=Random(2981)

def submasks(mask):
    u=mask
    while True:
        yield u
        if not u:return
        u=(u-1)&mask
def zeta(f,q,inverse=False):
    f=f[:]
    for i in range(q):
        for S in range(1<<q):
            if S>>i&1:f[S]+=(-1 if inverse else 1)*f[S^(1<<i)]
    return f
def conv(f,g,q):
    N=1<<q
    F=[zeta([f[i] if i.bit_count()==r else 0 for i in range(N)],q) for r in range(q+1)]
    G=[zeta([g[i] if i.bit_count()==r else 0 for i in range(N)],q) for r in range(q+1)]
    Z=[zeta([sum(F[j][i]*G[r-j][i] for j in range(r+1)) for i in range(N)],q,True) for r in range(q+1)]
    return [Z[i.bit_count()][i] for i in range(N)]
def uniontable(W):
    F=[0]*(1<<len(W))
    for i in range(1,len(F)):
        b=i&-i;F[i]=F[i^b]|W[b.bit_length()-1]
    return F
def hall(B,s,k):
    d=s-k
    if d<=0:return True
    return max(x.bit_count() for x in B)<=k and max((B[i]&B[j]).bit_count() for i,j in combinations(range(3),2))<=2*k-s and (B[0]&B[1]&B[2]).bit_count()<=3*k-2*s
def brute_root(W,S,k):
    if S.bit_count()<=k:return True
    for col in product(range(3),repeat=len(W)):
        B=[0,0,0]
        for w,i in zip(W,col):B[i]|=w
        if hall(B,S.bit_count(),k):return True
    return False
def conv_root(W,S,k):
    s=S.bit_count()
    if s<=k:return True
    if 2*s>3*k:return False
    q=len(W);A=uniontable(W);allq=(1<<q)-1
    u=A[-1].bit_count()
    labels=[(a.bit_count(),A[allq^i].bit_count()) for i,a in enumerate(A)]
    ds={z:[int(a==z) for a in labels] for z in set(labels)}
    for z1,z2,z3 in product(ds,repeat=3):
        b=[z1[0],z2[0],z3[0]];c=[z1[1],z2[1],z3[1]]
        if max(b)>k or any(b[j]+b[l]-c[i]>2*k-s for i,j,l in [(0,1,2),(1,2,0),(2,0,1)]):continue
        if u+sum(b)-sum(c)>3*k-2*s:continue
        if conv(conv(ds[z1],ds[z2],q),ds[z3],q)[allq]:return True
    return False
def bits(S):
    while S:
        b=S&-S;yield b.bit_length()-1;S^=b
def components(G,S):
    out=[]
    while S:
        v=S&-S;C=v
        while True:
            d=C
            for i in bits(C):d|=G[i]&S
            if d==C:break
            C=d
        out.append(C);S^=C
    return out
def adj(G,S):
    R=0
    for i in bits(S):R|=G[i]
    return R
def matching(G):
    K=0
    for i,N in enumerate(G):
        if K>>i&1:continue
        U=N&~K
        if U:
            v=U&-U;K|=(1<<i)|v
    return K
def cover_root(G,S,k,K):
    s=S.bit_count()
    if s<=k:return True
    if 2*s>3*k:return False
    d=s-k;n=len(G);V=(1<<n)-1
    C=components(G,V^S);large=[adj(G,c)&S for c in C if c&K];small=[adj(G,c)&S for c in C if not c&K]
    for lc in product(range(3),repeat=len(large)):
        L=[0,0,0]
        for w,i in zip(large,lc):L[i]|=w
        for covercol in product(range(4),repeat=(S&K).bit_count()):
            U=[0,0,0]
            for v,i in zip(bits(S&K),covercol):
                if i<3:U[i]|=1<<v
            if any(U[i]&L[i] or U[i].bit_count()>d for i in range(3)):continue
            if any(all(w&U[i] for i in range(3)) for w in small):continue
            demands=[d-U[i].bit_count() for i in range(3)];rem=S&~K
            # exact Hall on the 3 remaining demand groups
            E=[rem&~L[i] for i in range(3)]
            good=True
            for mask in range(1,8):
                N=0;dd=0
                for i in bits(mask):N|=E[i];dd+=demands[i]
                if N.bit_count()<dd:good=False;break
            if good:return True
    return False
def brute_bw(G):
    n=len(G);E=[(1<<i)|(1<<j) for i,N in enumerate(G) for j in bits(N) if i<j]
    B=uniontable(E);allE=(1<<len(E))-1
    @lru_cache(None)
    def dp(X):
        b=(B[X]&B[X^allE]).bit_count()
        if X.bit_count()<2:return b
        v=X&-X;ans=n
        for Y in submasks(X^v):
            if not Y:continue
            ans=min(ans,max(dp(Y),dp(X^Y)))
        return max(ans,b)
    return dp(allE)
def alg_bw(G):
    n=len(G);V=(1<<n)-1
    def core(B):return sum(1<<i for i in bits(B) if not G[i]&~B)
    blocks={}
    for B in range(1,V+1):
        C=core(B)
        if C and len(components(G,C))==1 and C|adj(G,C)==B and C.bit_count()<=n-B.bit_count():
            blocks[B]=C
    for k in range(n+1):
        good=set()
        for B,C in sorted(blocks.items(),key=lambda z:z[1].bit_count()):
            out=B^C
            if out.bit_count()>k:continue
            for T in submasks(C):
                S=out|T
                if 2*S.bit_count()>3*k:continue
                Cs=components(G,C^T);As=[D|adj(G,D) for D in Cs]
                if any(A not in good or blocks.get(A)!=D for A,D in zip(As,Cs)):continue
                W=[A^D for A,D in zip(As,Cs)]
                ok=False
                for cl in product(range(2),repeat=len(W)):
                    M=[0,0,out]
                    for w,i in zip(W,cl):M[i]|=w
                    if hall(M,S.bit_count(),k):ok=True;break
                if S.bit_count()<=k:ok=True
                if ok:good.add(B);break
        for S in range(V+1):
            if 2*S.bit_count()>3*k:continue
            Cs=components(G,V^S);As=[D|adj(G,D) for D in Cs]
            if any(A not in good or blocks.get(A)!=D for A,D in zip(As,Cs)):continue
            if conv_root([A^D for A,D in zip(As,Cs)],S,k):return k
    raise AssertionError('no answer')
def make(n,E):
    G=[0]*n
    for i,j in E:G[i]|=1<<j;G[j]|=1<<i
    return G
cases=0;graphs=0;rootchecks=0
for n in range(4,8):
    for rep in range(18):
        E=set(tuple(sorted((i,(i+1)%n))) for i in range(n))
        cand=[e for e in combinations(range(n),2) if e not in E];rng.shuffle(cand)
        E.update(cand[:rng.randrange(min(4,len(cand))+1)])
        G=make(n,E);a=brute_bw(G);b=alg_bw(G)
        assert a==b,(G,a,b)
        graphs+=1
for n in range(2,10):
    for rep in range(80):
        E=[(i,j) for i,j in combinations(range(n),2) if rng.random()<.3]
        G=make(n,E);S=rng.randrange(1<<n);k=rng.randrange(n+1);K=matching(G)
        assert all(K>>i&1 or K>>j&1 for i,j in E)
        C=components(G,((1<<n)-1)^S);W=[adj(G,c)&S for c in C]
        a=brute_root(W,S,k);b=conv_root(W,S,k);c=cover_root(G,S,k,K)
        assert a==b==c,(G,S,k,a,b,c)
        rootchecks+=1
assert 3**24>2**24*7**5
assert 3**24*7**5*250**34<723**34
print(f'{graphs} full graph widths matched independent edge-set partition DP; {rootchecks} exact root-order instances brute partition vs subset convolution vs matching-cover; rational runtime inequality passed')
