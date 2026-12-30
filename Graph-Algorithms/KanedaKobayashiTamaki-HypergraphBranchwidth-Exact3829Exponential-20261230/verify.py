from itertools import combinations,product
from functools import lru_cache
from random import Random
rng=Random(53178)
def bits(S):
    while S:
        v=S&-S;yield v.bit_length()-1;S^=v
def submasks(S):
    v=S
    while True:
        yield v
        if not v:return
        v=(v-1)&S
def mcomb(S,r):
    for C in combinations(bits(S),r):yield sum(1<<v for v in C)
def adj(G,S):
    A=0
    for v in bits(S):A|=G[v]
    return A
def comps(G,S):
    out=[]
    while S:
        C=S&-S
        while True:
            D=C|(adj(G,C)&S)
            if D==C:break
            C=D
        out.append(C);S^=C
    return out
def brute_omit(S,W,P,k):
    s=S.bit_count()
    if s<=k:return True
    if 2*s>3*k:return False
    d=s-k;V=list(bits(S))
    for col in product(range(4),repeat=s):
        if any(col.count(i)!=d for i in range(3)):continue
        U=[sum(1<<v for v,c in zip(V,col) if c==i) for i in range(3)]
        if U[2]&P:continue
        if all(any(not(w&u) for u in U) for w in W):return True
    return False
def test_omit(n,S,W,P,k):
    s=S.bit_count()
    if s<=k:return True
    if 2*s>3*k:return False
    d=s-k;u=s-3*d
    if 4*d<=s:
        for U1 in mcomb(S,d):
            rem=S^U1;Q=[0]*n
            for w in W:
                if w&U1:
                    A=w&rem
                    for v in bits(A):Q[v]|=A^(1<<v)
            for U2 in mcomb(rem,d):
                if (rem&~U2&~adj(Q,U2)&~P).bit_count()>=d:return True
        return False
    for U1 in mcomb(S,d):
        for U0 in mcomb(S^U1,u):
            R=S^U1^U0;G=[0]*n
            for w in W:
                if w&U1:
                    A=w&R
                    for v in bits(A):G[v]|=A^(1<<v)
            Cs=comps(G,R)
            forced=sum(C.bit_count() for C in Cs if C&P)
            if forced>d:continue
            poss=1
            for C in Cs:
                if not C&P:poss|=poss<<C.bit_count()
            if poss>>(d-forced)&1:return True
    return False

def make(n,edges):
    G=[0]*n
    for e in edges:
        for v in bits(e):G[v]|=e^(1<<v)
    return G

def brute_bw(n,E):
    m=len(E);A=[0]*(1<<m);allF=len(A)-1
    for i in range(1,len(A)):
        b=i&-i;A[i]=A[i^b]|E[b.bit_length()-1]
    @lru_cache(None)
    def dp(F):
        b=(A[F]&A[allF^F]).bit_count()
        if F.bit_count()<2:return b
        f=F&-F;ans=n
        for T in submasks(F^f):
            if not T:continue
            ans=min(ans,max(dp(T),dp(F^T)))
        return max(ans,b)
    return dp(allF)
def star_alg(n,E):
    G=make(n,E);V=(1<<n)-1;allF=(1<<len(E))-1
    @lru_cache(None)
    def star(D):return sum(1<<j for j,e in enumerate(E) if e&D)
    @lru_cache(None)
    def vset(F):
        A=0
        for j in bits(F):A|=E[j]
        return A
    @lru_cache(None)
    def core(F):return vset(F)&~vset(allF^F)
    states={}
    for K in range(1,V+1):
        if len(comps(G,K))!=1:continue
        F=star(K)
        if core(F)!=K or K.bit_count()>n-vset(F).bit_count():continue
        states[F]=K
    for k in range(n+1):
        good=set()
        for F,K in sorted(states.items(),key=lambda z:z[0].bit_count()):
            X=vset(F);P=X^K
            if P.bit_count()>k:continue
            if F.bit_count()<=1:good.add(F);continue
            for T in submasks(K):
                S=P|T
                if 2*S.bit_count()>3*k:continue
                Ds=comps(G,K^T);Fs=[star(D) for D in Ds]
                if any(Fj not in good for Fj in Fs):continue
                assert all(Fj in states and Fj!=F and not(Fj&~F) for Fj in Fs)
                W=[adj(G,D)&~D for D in Ds]+[E[j] for j in bits(F) if not E[j]&~S]
                assert all(not(w&~S) for w in W)
                if test_omit(n,S,W,P,k):good.add(F);break
        for S in range(V+1):
            if 2*S.bit_count()>3*k:continue
            Ds=comps(G,V^S);Fs=[star(D) for D in Ds]
            if any(Fj not in good for Fj in Fs):continue
            W=[adj(G,D)&~D for D in Ds]+[e for e in E if not e&~S]
            if test_omit(n,S,W,0,k):return k
    raise AssertionError('not computed')

hc=0;oc=0;mixed=0
for n in range(4,9):
    done=0
    while done<25:
        C=[e for e in range(1,1<<n) if 2<=e.bit_count()<=min(4,n-1)]
        rng.shuffle(C);E=C[:rng.randint(min(5,len(C)),min(14,len(C)))]
        E=[e for e in E if not any(e!=f and not(e&~f) for f in E)]
        if len(E)<3 or min(sum(bool(e>>v&1) for e in E) for v in range(n))<2:continue
        if len(comps(make(n,E),(1<<n)-1))!=1:continue
        a=brute_bw(n,E);b=star_alg(n,E)
        assert a==b,(n,E,a,b)
        done+=1;hc+=1;mixed+=len({e.bit_count() for e in E})>1
for n in range(2,9):
    for _ in range(120):
        S=rng.randrange(1<<n);W=[rng.randrange(1<<n)&S for j in range(rng.randrange(1,8))];P=rng.randrange(1<<n)&S;k=rng.randrange(n+1)
        a=brute_omit(S,W,P,k);b=test_omit(n,S,W,P,k)
        assert a==b,(n,S,W,P,k,a,b)
        oc+=1
assert 2829**2>8*1000**2
print(f'{hc} exact hypergraph branchwidth comparisons (mixed ranks {mixed}); {oc} omission-color component/knapsack comparisons with exhaustive coloring; base<3.829 rational comparison passed')
