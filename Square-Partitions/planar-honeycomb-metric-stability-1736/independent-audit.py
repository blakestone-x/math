"""Independent exact Fourier multiplier and embedded dual-graph merge diagnostics.

Each triangle in the planar dual represents a trivalent primal vertex.
A pair not in any triangle represents an isolated simple loop.
Small graph tests run over arbitrary permitted outer-neighbor merges, not
only those that happen to be selected by the geometric area criterion.
"""
from fractions import Fraction as F
from itertools import combinations

if not __debug__:raise RuntimeError("enable assertions")

# Fourier coefficients represented by a + b i sqrt(3).
w=[(F(a,2),F(b,2)) for a,b in [(2,0),(1,1),(-1,1),(-2,0),(-1,-1),(1,-1)]]
def mul(z,t):return (z[0]*t[0]-3*z[1]*t[1],z[0]*t[1]+z[1]*t[0])
def conj(z):return z[0],-z[1]
m={k:tuple(x+y for x,y in zip(w[k-1],w[1])) for k in range(1,5)}
diag={k:18*mul(z,conj(z))[0]-72*w[k+1][1] for k,z in m.items()}
cross={(a,b):mul(m[a],m[b]) for a in m for b in m if (a+b)%6==0}
assert diag=={1:18,2:72,3:90,4:54}
assert cross=={(2,4):(-2,0),(3,3):(-3,0),(4,2):(-2,0)}
assert (diag[2]-18)*(diag[4]-18)>36**2 and diag[3]-54>18
print("Fourier diagonal",list(map(int,diag.values())),"cross coefficients",72,54)

def canon(x,y):return (x,y) if x<y else (y,x)
def components(nodes,holes):
    graph={i:set() for i in nodes}
    for pair in holes:
        for a,b in combinations(pair,2):
            graph[a].add(b);graph[b].add(a)
    ids={}
    for i in graph:
        if i in ids:continue
        work=[i];ids[i]=i
        while work:
            for j in graph[work.pop()]:
                if j not in ids:ids[j]=i;work.append(j)
    return ids

def graph(T,loops):
    # Underlying edges are fixed through all mergers. Names are original
    # physical faces; distinct components are nested by sharing one face.
    vertices=[tuple(canon(x,y) for x,y in combinations(t,2)) for t in T]
    edges=sorted({e for v in vertices for e in v}|set(loops))
    labels=sorted({x for e in edges for x in e})
    assert labels==list(range(len(labels)))
    length={e:1+37*j%13 for j,e in enumerate(edges)}
    assert all(sum(e in v for v in vertices)==(0 if e in loops else 2) for e in edges)
    init=tuple(labels)
    ledger={init:(0,frozenset())}
    states=steps=split=hole_changes=0
    def measure(E):return sum(length[e] for e in E)
    def classify(img):
        kept={e for e in edges if img[e[0]]!=img[e[1]]}
        corners=[tuple(e for e in v if e in kept) for v in vertices]
        assert all(len(v)!=1 for v in corners)
        # Primal connectivity of surviving arcs, including ordinary bends.
        comp=components(kept,corners)
        outer={i:set() for i in set(img)}
        out_sides=set()
        cuts=set()
        for root in set(comp.values()):
            block={e for e in kept if comp[e]==root}
            # Complement of this isolated primal component: cross all dual
            # edges not belonging to it, including those erased earlier.
            iso=components(labels,[(a,b) for a,b in edges if (a,b) not in block])
            infinity=iso[0]
            tags={}
            for e in block:
                assert iso[e[0]]!=iso[e[1]]
                for z in e:
                    i=img[z]
                    tags.setdefault(iso[z],set()).add(i)
                    if iso[z]==infinity:out_sides.add((e,z))
                    else:
                        outer[i].add(e)
                        assert (i,root) in cuts or all(f!=i for f,r in cuts)
                        cuts.add((i,root))
            assert all(len(v)==1 for v in tags.values())
            # # junctions on each local face in the dual's triangle list.
            rank={i:0 for i in tags}
            for tri,v in zip(T,corners):
                if len(v)==3 and v[0] in block:
                    assert len({iso[i] for i in tri})==3
                    for i in tri:rank[iso[i]]+=1
            if any(rank.values()):
                assert all(j>=2 for j in rank.values())
                assert sum(6-v for i,v in rank.items() if i!=infinity)==6+rank[infinity]
            else:assert len(tags)==2
        assert outer[0]==set() and all(outer[i] for i in set(img)-{0})
        assert len(cuts)==len(set(img))-1
        return kept,comp,outer,frozenset(out_sides)
    while ledger:
        nxt={}
        for img,(outer_cost,ext_req) in ledger.items():
            states+=1
            kept,comp,outer,ext=classify(img)
            assert ext_req<=ext
            # Every changed retained side contributes its length twice.
            changed=sum(length[e] for e in kept for x in e if img[x]!=x)
            assert changed<=outer_cost+sum(length[e] for e,x in ext)
            for i in set(img)-{0}:
                neighbors={img[z] for e in outer[i] for z in e if img[z]!=i}
                for j in neighbors:
                    steps+=1
                    new=tuple(j if a==i else a for a in img)
                    saved={e for e in kept if {img[x] for x in e}=={i,j}}
                    rem=kept-saved
                    assert saved and saved<=outer[i]
                    fresh=components(rem,[tuple(e for e in v if e in rem) for v in vertices])
                    if len(set(fresh.values()))>len(set(comp.values())):split+=1
                    bygone={(e,x) for e,x in ext if e in rem}
                    hole_changes+=sum(img[x]==i for e,x in bygone)
                    cost=outer_cost+measure(outer[i])
                    prev,P=nxt.get(new,(cost,set()))
                    # For a common state check the cheapest outer budget and
                    # every exterior-side obligation of all predecessors.
                    nxt[new]=(min(prev,cost),P|bygone)
        ledger=nxt
    print("faces, states, transitions, splits, hole-side transfers",len(labels),states,steps,split,hole_changes)
    return split,hole_changes

def tet(a,b,c,d):return list(combinations((a,b,c,d),3))
def theta(a,b,c):return [(a,b,c),(c,b,a)]
def prism(a,b,ring):
    return [(j,x,y) for x,y in zip(ring,ring[1:]+ring[:1]) for j in (a,b)]
results=[
    graph(prism(0,1,[2,3,4,5])+theta(6,7,8),[(2,6)]),
    graph(tet(0,1,2,3)+tet(1,4,5,6),[(3,7)]),
    graph(prism(0,1,[2,3,4,5,6,7]),[]),
    graph([],[(0,1),(1,2),(2,3),(2,4),(3,5),(0,6),(0,7)])]
assert sum(x for x,y in results)>0 and sum(y for x,y in results)>0
print("PASS")
