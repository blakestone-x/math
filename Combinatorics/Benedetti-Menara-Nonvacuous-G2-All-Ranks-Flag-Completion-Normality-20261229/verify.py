"""Exact finite corroboration, not the proof: d=4,...,8 and two core simplices joined on a ridge."""
from collections import defaultdict, deque
from itertools import combinations

def subs(S, k):
    return (frozenset(x) for x in combinations(sorted(S), k))

def star_connected(facets):
    d=len(facets[0])
    ridge=defaultdict(list)
    stars=defaultdict(set)
    for i,F in enumerate(facets):
        for R in subs(F,d-1): ridge[R].append(i)
        for k in range(d+1):
            for S in subs(F,k): stars[S].add(i)
    adj=[set() for _ in facets]
    for I in ridge.values():
        for i in I: adj[i].update(x for x in I if x!=i)
    for S,I in stars.items():
        seen={next(iter(I))}
        q=deque(seen)
        while q:
            j=q.popleft()
            for k in adj[j]&I-seen:
                seen.add(k);q.append(k)
        assert seen==I,(S,I-seen)
    return len(stars),adj

def maximal_cliques(vertices, facets):
    adj={x:set() for x in vertices}
    for F in facets:
        for x in F: adj[x].update(F-{x})
    seen=set()
    def bk(R,P,X):
        if not P and not X:
            seen.add(frozenset(R)); return
        p=max(P|X,key=lambda v:len(P&adj[v]))
        for v in sorted(P-adj[p]):
            bk(R|{v},P&adj[v],X&adj[v]); P.remove(v);X.add(v)
    bk(set(),set(vertices),set())
    return seen

def construct(core):
    d=len(core[0]); s=d-2
    verts=set().union(*core)
    J=sorted(set().union(*(set(subs(F,s)) for F in core)),key=lambda F:tuple(sorted(F)))
    pair={}
    counter=max(verts)+1
    for F in J:
        pair[F]=(counter,counter+1);counter+=2
    facets=[F|set(pair[F]) for F in J]
    for F,G in combinations(J,2):
        R=F&G
        if len(R)!=s-1:continue
        a,b=pair[F]; aa,bb=pair[G];c,z=counter,counter+1;counter+=2
        facets += [R|{a,b,c},R|{b,c,z},R|{c,z,aa},R|{z,aa,bb}]
    assert len(facets)==len(set(facets)) and all(len(F)==d for F in facets)
    vertices=set().union(*facets)
    assert len(vertices)==counter
    star_count,oldadj=star_connected(facets)
    maximal=maximal_cliques(vertices,facets)
    assert maximal==set(facets)|set(core)
    assert all(len(F)==d for F in maximal)
    # Every clique not contained in core is a face of the original complex.
    # Every core clique of size <=s lies in an original facet.
    for F in core:
        for k in range(s+1):
            for R in subs(F,k):
                assert any(R<=H for H in facets)
        assert all(len(F&H)<=s for H in facets)
    print(f'd={d} corefacets={len(core)} vertices={len(vertices)} oldfacets={len(facets)} nonempty+empty_stars={star_count} completionfacets={len(maximal)} PASS')

for d in range(4,9):
    construct([frozenset(range(d))])
for d in range(4,7):
    construct([frozenset(range(d)),frozenset(range(d-1))|{d}])
