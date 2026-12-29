from math import comb
from itertools import combinations
from random import Random
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def unsafe(r,S,E,ell,R):
    labels=[1]*r
    if ell==2: rare=[2,3]
    else: rare=[1<<(i+1) for i in range(ell-1)];rare.append(sum(rare))
    for x,a in zip(sorted(R),rare):labels[x]=a
    anchor=1
    for x in S&set(R):anchor^=labels[x]^1
    return anchor==0 or any(anchor==(labels[x]^labels[y]) for x,y in E)
def formula(r,S,E,ell):
    O=set(range(r))-S;d=len(S);neigh={y:{x if z==y else z for x,z in E if y in (x,z)} for y in O}
    return C(d,ell)+C(d,ell-2)*sum(x in O and y in O for x,y in E)+sum(C(d,ell-1)-(C(d-len(v),ell-1-len(v)) if v<=S else 0) for v in neigh.values())
def count_completion(r,S,E,ell,P,F):
    O=set(range(r))-S
    def N(A,D):
        a=P|set(A);d=F|set(D)
        return 0 if a&d else C(r-len(a)-len(d),ell-len(a))
    ne={y:{x if z==y else z for x,z in E if y in (x,z)} for y in O}
    return N(set(),O)+sum(N({x,y},O-{x,y}) for x,y in E if x in O and y in O)+sum(N({y},O-{y})-N({y}|v,O-{y}) for y,v in ne.items())
rng=Random(317)
tests=branches=0
for r in (3,5,7,9,11):
    pairs=list(combinations(range(r),2))
    for _ in range(100):
        S={x for x in range(r) if rng.randrange(2)}
        E=[e for e in pairs if rng.randrange(3)==0]
        for ell in [2]+list(range(3,r+1,2)):
            Rset=list(combinations(range(r),ell))
            exact=sum(unsafe(r,S,E,ell,R) for R in Rset)
            assert exact==formula(r,S,E,ell)==count_completion(r,S,E,ell,set(),set())
            tests+=1
            P=set();F=set()
            for x in range(r):
                candidates=[]
                for pp,ff in [(P|{x},F),(P,F|{x})]:
                    den=C(r-len(pp)-len(ff),ell-len(pp))
                    if den:candidates.append((count_completion(r,S,E,ell,pp,ff),den,pp,ff))
                best=candidates[0]
                for cand in candidates[1:]:
                    if cand[0]*best[1]<best[0]*cand[1]:best=cand
                _,_,P,F=best
                branches+=len(candidates)
            assert len(P)==ell and unsafe(r,S,E,ell,P)*C(r,ell)<=exact
print(tests,'exact formula checks;',branches,'conditional branch comparisons passed')
