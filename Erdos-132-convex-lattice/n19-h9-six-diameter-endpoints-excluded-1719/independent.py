"""Independent endpoint/slot/corner census, reads only receipt, never the author generator."""
import sys
from collections import Counter
from itertools import combinations,product
def E(a,b):return frozenset((a,b))
def L(s):return frozenset(E(int(a),int(b)) for a,b in zip(s[::2],s[1::2]))
H=set(range(9))
edges={E(a,b) for a,b in combinations(H,2)}
def crossed(e,f):
    i,j=sorted(e);l,k=sorted(f)
    return ((i<l<j)!=(i<k<j)) and not e&f
def allowed(e,f,D):
    if e&f or crossed(e,f):return True
    u,v,w,z=sorted(e|f)
    return (E(u,w) in D)+(E(v,z) in D) > (e in D)+(f in D)
def gen(v):
    V={0,v,v+1}
    fixed={E(0,v),E(0,v+1)}
    A=H-V
    allowedD=[E(a,b) for a,b in product(range(1,v),range(v+2,9))]
    for n in (4,5):
        for edgesD in combinations(allowedD,n):
            D=frozenset(edgesD)
            if set.union(set(),*D)!=A:continue
            if not all(allowed(e,f,D) for e,f in combinations(D,2)):continue
            neighbors={a:sorted(b for b in A if E(a,b) in D) for a in A}
            deg={a:len(t) for a,t in neighbors.items()}
            if max(deg.values())==5:continue
            # Cover graph component sizes, rejecting both path types by explicit graph traversal
            rest=A.copy();sizes=[]
            while rest:
                R={rest.pop()}
                for _ in A:R|=set.union(set(),*(set(neighbors[x]) for x in R))
                sizes.append(len(R));rest-=R
            if max(deg.values())<=2 and sorted(sizes) in [[2,4],[6]]:continue
            retained=A-set(x for nbs in neighbors.values() for x in nbs[1:-1])
            parts=[sorted(a for a in retained if a<v), sorted(a for a in retained if a>v)]
            slots=[E(a,b) for seq in parts for a,b in zip(seq,seq[1:])]
            leaves={x for x in A if deg[x]==1}
            cap=sum(max(0,len(set(t)&leaves)-1) for t in neighbors.values())
            # High graph cliques by recursive extension; count only if a slot cover exists.
            C=sorted([p for p in edges if not (p<=V or p in D) and all(allowed(p,q,D) for q in D|fixed)],key=sorted)
            def extend(C,F):
                for j in range(11-len(F),1+len(slots)):
                    for selected in combinations(slots,j):
                        if set.union(set(),*selected)!=A:
                            assert (len(F),j,cap)==(8,3,2) or (len(F),j)==(8,3) and cap<2
                            yield D,frozenset(F),frozenset(selected)
                for i,e in enumerate(C):
                    if any(sum(x in p for p in F)>= (4 if x==0 else 2) for x in e&V):continue
                    yield from extend([q for q in C[i+1:] if allowed(q,e,D)],F|{e})
            yield from extend(C,fixed)
def refl(row):
    return tuple(frozenset(E(*((-x)%9 for x in p)) for p in t) for t in row)
receipt=set();counts=Counter()
for ln in open(sys.argv[1]):
    if not ln[0].isdigit():break
    d,m,j,k,w,h=ln.split()
    D,M,J,K=L(d),L(m),L(j),L(h)
    X,Q,A,E0,F,B,C,Y,R=map(int,w)
    word=[X,Q,A,E0,F,B,C]
    assert len(set(word))==7 and X==0 and Y in {B,C} and R not in word
    W=word[:-1]+[R,C]
    assert list(sorted(W))==W or list(sorted(W[1:],reverse=True))==W[1:]
    W=set(word)
    assert {p for p in D if p<=W}=={E(A,C),E(B,Q)}
    assert {p for p in M if p<=W}-{E(A,B),E(C,Q)}=={E(X,A),E(X,B),E(X,E0),E(X,F),E(E0,C),E(F,Q)}
    assert any(E(R,x) in D for x in [A,Q])
    assert all(E(R,x) not in D|M for x in [B,C,E0,F,X])
    assert K<=J and len(K)==2 and E(Y,R) in K
    Z,=K-{E(Y,R)}
    if k=='1':assert Z==E(A,Q) and R not in Z
    else:assert k=='0' and Y==C and Z&W=={B}
    assert (D,M,J) not in receipt
    receipt.add((D,M,J));counts[k]+=1
census={v:set(gen(v)) for v in range(2,7)}
assert receipt==set.union(*(census[v] for v in (2,3,4)))
assert {refl(row) for row in receipt}==set.union(*(census[v] for v in (4,5,6)))
print('including reflections by v', [len(census[v]) for v in (2,3,4,5,6)],'original kinds', sorted(counts.items()))
