"""Exact finite checks for the new distance-two comparison."""
from itertools import combinations,permutations
from fractions import Fraction as F
from functools import lru_cache
from math import comb

def typ(p):
    d={x:i for i,x in enumerate(sorted(p))}
    return tuple(d[x] for x in p)

def patterns(p):
    return {typ(X) for j in range(len(p)+1) for X in combinations(p,j)}

def extend(a):
    j=a.index(len(a)-1)+1
    return a[:j]+(len(a),)+a[j:]

parents=winners=triples=0
for m in range(1,7):
    for p in permutations(range(m)):
        parents+=1
        j=p.index(m-1)
        old=patterns(p)
        W={typ(X) for h in range(m+1) for X in combinations(p,h) if m-1 in X}
        q=p[:j+1]+(m,)+p[j+1:]
        D=len(old)
        adj=len(patterns(q))
        assert adj==D+sum(extend(a) not in old for a in W)
        assert adj<=2*D
        for E in [0,-1]:
            if (E==0 and j<m-1-j) or (E==-1 and j>m-1-j): continue
            end=(m,)+p if E==0 else p+(m,)
            endscore=len(patterns(end))
            A={a for a in old if a and a[E]==len(a)-1}
            B={a for a in old-A if a and extend(a) in old}
            assert endscore==2*D-len(A)
            assert adj<=2*D-len(A-W)-len(B)
            assert len(A&W)**2<=2**(m-1)
            if adj>=endscore:
                winners+=1
                assert len(B)<=len(A&W)
            for triple in combinations(p,3):
                if typ(triple)!=((0,1,2) if E==0 else (1,2,0)): continue
                triples+=1
                z=min(triple)
                x,y=sorted(triple)[1:]
                removed=set(range(z,m)) | set(p[p.index(x)+1:p.index(y)])
                images=set()
                for u in range(m-len(removed)+1):
                    for keep in combinations([v for v in p if v not in removed],u):
                        b=typ([v for v in p if v in triple or v in keep])
                        a=tuple(v for v in b if v<len(b)-1)
                        assert a in B and extend(a)==b
                        images.add(b)
                assert D<=len(images)*m**3*2**len(removed)*max(comb(m,h)**2 for h in range(len(removed)+1))
print("PASS:",parents,"oriented parents,",winners,"far-end ties or wins,",triples,"triple witnesses.")

@lru_cache(None)
def avoid231(n):
    if n==0: return [()]
    return [a+(n-1,)+tuple(j+x for x in b) for j in range(n)
            for a in avoid231(j) for b in avoid231(n-1-j)]

def tree_pairs(p):
    pairs=[]
    def visit(lo,hi,chain):
        root=max(range(lo,hi),key=p.__getitem__)
        parts=[(a,b) for a,b in [(lo,root),(root+1,hi)] if b-a>=2]
        if not parts:
            pairs.append((lo,hi-1))
        elif len(parts)==2:
            for a,b in parts: visit(a,b,[])
        else:
            a,b=parts[0]
            side=int(a==lo)
            chain=chain+[(side,root)]
            if len(chain)==3:
                pairs.append(next((i,j) for (s,i),(t,j) in combinations(chain,2) if s==t))
                chain=[]
            visit(a,b,chain)
    if len(p)>=2: visit(0,len(p),[])
    return pairs

trees=paircount=0
for n in range(1,12):
    for p in avoid231(n):
        pairs=tree_pairs(p)
        assert 12*len(pairs)>=n-1
        assert len({i for e in pairs for i in e})==2*len(pairs)
        assert all(abs(i-j)<=5 and abs(p[i]-p[j])<=4 for i,j in pairs)
        trees+=1
        paircount+=len(pairs)
print("PASS:",trees,"231-avoiding trees,",paircount,"disjoint rank pairs.")
M=2**21
assert F(1,64)+F(1,256)+F(1,M)<=F(1,48)
assert 48*3<2**8 and 3*21*48<=M
assert F(1+1+16,48)==F(3,8)
assert F(1,64*12)-(F(1,12)+512)/M>=F(1,4096)
R=2**18
assert F(1,4096)-F(25,R)>=F(1,8192)
assert 2*R*(R+1)<=2**38 and 8192*2**38==2**51
print("PASS: constants and support packing.")
