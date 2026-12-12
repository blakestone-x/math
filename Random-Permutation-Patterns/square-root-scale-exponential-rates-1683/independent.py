"""Independent small order/simplex tests for threshold pressure. No input dependencies."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, permutations, product
from math import factorial as fac, prod
from collections import Counter
if not __debug__: raise RuntimeError('Use unoptimized Python')

def fall(n,j): return fac(n)//fac(n-j) if j<=n else 0
def rise(n,j): return fac(n+j-1)//fac(n-1)

@lru_cache(None)
def insert(k,m):
    # Canonical selected positions 0,...,k-1, insert m labeled outside points.
    R=[]
    for pos in permutations(range(k+m),m):
        known=tuple(i for i in range(k+m) if i not in pos)
        counts=[1]*(k+1)
        for p in pos: counts[sum(x<p for x in known)]+=1
        R.append((known+pos,tuple(counts)))
    return R

@lru_cache(None)
def blocks(S,order):
    B=[]
    for i,x in enumerate(order):
        if x not in S: continue
        if B and B[-1][-1]==i: B[-1].append(i+1)
        else:B.append([i,i+1])
    return tuple(tuple(r) for r in B)

def supports(k,sig,r):
    for a in range(1,min(k,r)+1):
        for S in combinations(range(k),a):
            B=blocks(S,tuple(range(k))),blocks(S,sig)
            reach={S[0]}
            for _ in S:
                for o in (tuple(range(k)),sig):
                    for i,j in zip(o,o[1:]):
                        if i in S and j in S and (i in reach or j in reach): reach.update((i,j))
            if len(reach)==a: yield S,B

@lru_cache(None)
def volume(mults,runs):
    # Given order data, selected spacings are sums of elementary simplex
    # spacings. Each occupied run has q+1 gaps when q movers.
    a=sum(len(g)-1 for g in runs)
    z=Q(1,rise(sum(mults),a))
    for g in runs:
        j=len(g)-1
        z*=Q(rise(sum(mults[i] for i in g),j),fac(j))
    return z

def maps(k,m,sig,X,Y,supp):
    # Test full order-preserving injections for all pure moves directly.
    S0=tuple(range(k))
    result=[]
    for S,_ in supp:
        if len(S)>m: continue
        for outer in combinations(range(k,k+m),len(S)):
            target=(set(S0)-set(S))|set(outer)
            f=tuple(sorted(target,key=X.__getitem__))
            if any(i not in S and f[i]!=i for i in S0):continue
            if sorted(S0,key=lambda i:Y[f[i]])==list(sig):
                result.append((S,outer))
    return tuple(result)

@lru_cache(None)
def avoid(n,old):
    if not old:return Q(1)
    cnt=0
    for pr in permutations(range(n)):
        cnt+=all(min(pr[i] for i in S)<min(pr[j] for j in T) for S,T in old)
    return Q(cnt,fac(n))

def derivative():
    configs=tests=swaps=0
    for k in range(1,5):
        r=6-k
        for sig in permutations(range(k)):
            supp=tuple(supports(k,sig,r))
            summaries={}; weighted={}
            for m in range(r+1):
                p=Counter(); w=Counter()
                for (X,M),(Y0,N) in product(insert(k,m),repeat=2):
                    configs+=1
                    Y=tuple(Y0[sig.index(i)] for i in range(k))+Y0[k:]
                    active=maps(k,m,sig,X,Y,supp)
                    vals={'A':avoid(k+m,active),'U':Q(not active)}
                    p.update(vals)
                    for S,(a,b) in supp:
                        Z=volume(M,a)*volume(N,b)
                        for tag,value in vals.items(): w[tag,S]+=value*Z
                    if m and k>=2:
                        for i,j in combinations(range(k),2):
                            tau=list(sig); tau[i],tau[j]=tau[j],tau[i]
                            y=list(Y); y[sig[i]],y[sig[j]]=y[sig[j]],y[sig[i]]
                            v=maps(k,m,tau,X,y,tuple(supports(k,tuple(tau),m)))
                            def retain(maps):
                                return {item for item in maps if not set(item[0])&{sig[i],sig[j]}}
                            assert retain(active)==retain(v)
                            swaps+=1
                denom=len(insert(k,m))**2
                for tag in ('A','U'):
                    summaries[m,tag]=p[tag]/denom
                    for S,_ in supp: weighted[m,tag,S]=w[tag,S]/denom
            # Fixed-count precursor to insertion derivative bound. Drop a-1
            # assigned old targets, integrate the gaps against the surviving
            # conditional Dirichlet law; area here is scaled to the unit box.
            for m in range(r):
                for tag in ('A','U'):
                    diff=summaries[m,tag]-summaries[m+1,tag]
                    upper=sum(len(S)*fall(m,len(S)-1)*weighted[m+1-len(S),tag,S]
                              for S,_ in supp if len(S)<=m+1)
                    assert 0<=diff<=upper
                    tests+=1
    print('paired order configurations',configs,'pure transposition identities',swaps,'conditional derivative tests',tests)

def types():
    # Nontrivial rooted test on radius TWO and a global spin constraint.
    # State 1 represents a nonempty list. Clearing any list preserves safety.
    profiles=Counter(); weighted=Q(); rate=Q()
    alphabet=tuple(range(4))
    words=[()]+[(j,) for j in alphabet]+[(j,l) for j,l in product(alphabet,repeat=2) if j^1!=l]
    idx={w:i for i,w in enumerate(words)}
    allowed=kept=0
    for n in range(1,5):
        profiles.clear()
        for x,y in product(permutations(range(n)),repeat=2):
            P=(x,tuple(x.index(i) for i in range(n)),y,tuple(y.index(i) for i in range(n)))
            reach=[]
            for v in range(n):
                row=[]
                for word in words:
                    u=v
                    for j in word:u=P[j][u]
                    row.append(u)
                reach.append(row)
            for spins in product((0,1),repeat=n):
                if 3*sum(spins)>2*n:continue
                allowed+=1
                T=[tuple(spins[j] for j in row) for row in reach]
                if any(t[0] and t[idx[(0,2)]] for t in T):continue
                kept+=1
                weighted+=Q(2**sum(spins),3**n*fac(n)**2)
                for v in range(n):
                    for j in alphabet:
                        a=T[v]; b=T[P[j][v]]
                        assert a[idx[(j,)]]==b[0]
                        for h in alphabet:
                            word=() if h==(j^1) else (j,h)
                            assert a[idx[word]]==b[idx[(h,)]]
                sig=tuple(sorted(Counter(T).items()))
                E=[]
                for perm in (x,y):
                    E.append(tuple(sorted(Counter((T[i],T[perm[i]]) for i in range(n)).items())))
                profiles[sig,*E]+=1
        for (sig,E,F),m in profiles.items():
            t=prod(fac(h) for key,h in sig)
            q=prod(fac(h) for key,h in E+F)
            assert m*q==fac(n)*t**3
            z=sum(key[0]*count for key,count in sig)
            rate+=Q(t**3*2**z,fac(n)*q*3**n)
    assert rate==weighted
    print('radius-two constrained spin assignments',allowed,'passing',kept,'weighted sum across orders',rate)
if __name__=='__main__':
    derivative(); types()
