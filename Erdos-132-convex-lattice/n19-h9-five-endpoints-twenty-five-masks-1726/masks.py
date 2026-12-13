"""Nine hull letters, five diameter endpoints. No approximate geometry."""
from itertools import combinations as choose
from collections import Counter

H = set(range(9))

def pairs(S):
    return set(choose(sorted(S),2))

def compatible(G,x,y):
    if set(x)&set(y):
        return True
    i,j,k,l=sorted(x+y)
    diags={(i,k),(j,l)}
    return x in diags or len(diags&G)>=1+(x in G)+(y in G)

def label(G):
    return ''.join(str(i)+str(j) for i,j in sorted(G))

def canonical(G,M):
    def image(E,b,s):
        return label(tuple(sorted(((i*s+b)%9,(j*s+b)%9))) for i,j in E)
    return min((image(G,b,s),image(M,b,s)) for b in H for s in [1,-1])

def enumerate_hulls():
    for choice in choose(range(9),5):
        if 0 not in choice:continue
        A=set(choice)
        B=H-A
        for d in [3,4]:
            for G0 in choose(sorted(pairs(A)),d):
                G=set(G0)
                if set().union(*G)!=A:continue
                if not all(compatible(G,x,y) for x,y in pairs(G)):continue
                N={i:{sum(x)-i for x in G if i in x} for i in A}
                T={j for i in A for j in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]}
                Z=sorted(A-T)
                adj={tuple(sorted(x)) for x in zip(Z,Z[1:]+Z[:1])}
                flanks={tuple(sorted(N[i]-T)) for i in Z if len(N[i]-T)==2}
                pool=[p for p in sorted(pairs(H)-G) if all(compatible(G,p,q) for q in G)]
                for l in [2,3]:
                    for L0 in choose([p for p in pool if set(p)<=B],l):
                        L=set(L0)
                        if not any(not set(x)&set(y) for x,y in pairs(L)):continue
                        if not all(compatible(G,x,y) for x,y in pairs(L)):continue
                        slots={x for x in adj if all(not compatible(G,x,y) for y in L)}
                        # Endpoints of a slot in the same open side of every L chord.
                        # Both diagonals in a noncrossing comparison touch B.
                        cand=[x for x in pool if not set(x)<=B and
                              all(compatible(G,x,y) for y in L)]
                        for r in range(max(0,10-l-len(slots)),len(cand)+1):
                            for E in choose(cand,r):
                                if not all(compatible(G,x,y) for x,y in pairs(E)):continue
                                M=set(E)|L
                                if any(sum(b in x for x in E)>2 for b in B):continue
                                if any(sum(b in x for x in E)==2 and
                                       any(b in x and sum(sum(x)-b in y for y in L)>1
                                           for x in L) for b in B):continue
                                yield G,M,L,slots,slots-flanks,N

def rows():
    seen=set()
    for G,M,L,S,K,N in enumerate_hulls():
        key=canonical(G,M)
        if key in seen:continue
        seen.add(key)
        yield G,M,L,S,K,N

if __name__=='__main__':
    hist=Counter()
    for G,M,L,S,K,N in rows():
        assert max(map(len,N.values()))<=3
        profile=''.join(str(k) for k in sorted(map(len,N.values())))
        weak=len(K)+len(M)>=10
        unsupported=len(S)+len(M)>=11
        assert not weak or unsupported
        hist[profile,weak,unsupported]+=1
        if unsupported:
            print(label(G),label(M),label(L),label(S),label(K) or '-',
                  'weak/unsupported' if weak else 'unsupported')
    print('classes by degree profile and tests', sorted(hist.items()))
