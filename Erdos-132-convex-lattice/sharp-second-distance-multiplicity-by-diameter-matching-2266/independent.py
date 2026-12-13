from collections import Counter
from itertools import combinations
from functools import lru_cache
hist=Counter()
equality=Counter()
def Q(x,y,c): return x*x+c*x*y+y*y
def run(P,c):
    for n in range(3,len(P)+1):
        for S in combinations(P,n):
            mask_by_dist={}
            for j,(x,y) in enumerate(S):
                for i,(u,v) in enumerate(S[:j]):
                    d=Q(x-u,y-v,c)
                    mask_by_dist.setdefault(d,[]).append((i,j))
            if len(mask_by_dist)<2: continue
            D,M=sorted(mask_by_dist)[-1:-3:-1]
            E=mask_by_dist[D]
            N=len(mask_by_dist[M])
            neigh=[[] for _ in S]
            for i,j in E: neigh[i].append(j);neigh[j].append(i)
            A=[i for i in range(n) if neigh[i]]
            @lru_cache(None)
            def mu(mask):
                if not mask: return 0
                bit=mask&-mask;i=bit.bit_length()-1;z=mask^bit
                m=mu(z)
                for j in neigh[i]:
                    if z&(1<<j):m=max(m,1+mu(z^(1<<j)))
                return m
            nu=mu((1<<n)-1)
            B=2 if n==3 else n+1
            if nu>=2: B=2*n-2*nu if n<=4*nu else n+2*nu+(n>=4*nu+2)
            assert N<=B,(S,nu,N,B)
            hist[c,n,nu]+=1
            if N!=B: continue
            equality[c,n,nu]+=1
            if nu==1: continue
            a=len(A)
            ae=sum(1 for i,j in mask_by_dist[M] if neigh[i] and neigh[j])
            assert ae==a
            if a==2*nu: assert n<=4*nu+1 and all(len(neigh[i])==1 for i in A)
            else: assert a==2*nu+1 and n>=4*nu+1 and all(len(neigh[i])==2 for i in A)
            t=Counter(sum(Q(S[i][0]-S[j][0],S[i][1]-S[j][1],c)==M for j in A) for i in range(n) if not neigh[i])
            assert t[2]==min(n-a,a) and t[1]==n-a-t[2] and sum(t.values())==t[1]+t[2]
run(list((x,y) for x in range(4) for y in range(4)),0)
run([(a,b) for a in range(-2,3) for b in range(-2,3) if Q(a,b,1) in {0,1,3}],1)
print('lattice subsets',sum(hist.values()),'strata',len(hist),'equalities',sum(equality.values()),'multi-matching equalities',sum(v for (c,n,nu),v in equality.items() if nu>=2))
