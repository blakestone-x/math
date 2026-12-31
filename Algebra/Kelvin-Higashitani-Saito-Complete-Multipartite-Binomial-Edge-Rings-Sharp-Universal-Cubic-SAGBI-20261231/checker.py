from itertools import combinations, combinations_with_replacement
from collections import Counter
def partitions(n):
    def go(a):
        if len(a)==n:
            if max(a)>0: yield a
            return
        for j in range(max(a)+2): yield from go(a+(j,))
    yield from go((0,))
def exps(p,n):
    v=[0]*(2*n)
    for i,j in p:v[i]+=1;v[n+j]+=1
    return tuple(v)
def sumv(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def allowed(P,parts):
    cnt=Counter(parts[i] for ij in P for i in ij)
    return max(cnt.values(),default=0)<=len(P)
def predicted(P,parts):
    P=tuple(sorted(P))
    mono=[parts[i]==parts[j] for i,j in P]
    if len(P)==1:return not mono[0]
    if len(P)>3 or any(j>=k for (i,j),(k,l) in zip(P,P[1:])):return False
    if len(P)==2:return any(mono) and allowed(P,parts)
    return all(mono) and len({parts[i] for i,j in P})==3
D=5
cntpart=cntstates=cntprod=0
atoms=Counter()
for n in range(2,7):
    pairs=list(combinations(range(n),2))
    prod={d:[(p,exps(p,n)) for p in combinations_with_replacement(pairs,d)] for d in range(1,D+1)}
    for parts in partitions(n):
        cntpart+=1
        S={0:{(0,)*(2*n)}}
        for d in range(1,D+1):
            S[d]={v for p,v in prod[d] if allowed(p,parts)}
            cntprod+=len(prod[d])
            cntstates+=len(S[d])
            actual={v for v in S[d] if not any(sub(v,u) in S[d-k] for k in range(1,d//2+1) for u in S[k])}
            expect={v for p,v in prod[d] if predicted(p,parts)}
            assert actual==expect,(n,parts,d,actual-expect,expect-actual)
            atoms[d]+=len(actual)
    print(n,cntpart,cntstates,cntprod,dict(atoms),flush=True)
print('PASS',cntpart,cntstates,cntprod,dict(atoms))

