"""Independent finite check of the all-orientations assertion in Poisson §5.
Deterministic frame lemma does not require specified relative class sizes.
Maps are derived from literal pattern equality of domain and image.
Pure Python, no imports from author's packet.
"""
from itertools import combinations, product, permutations
from random import Random
from collections import Counter

def subsets(s):
    for r in range(len(s)+1):
        for a in combinations(sorted(s),r):
            yield frozenset(a)

def blocks(items,joined):
    left=set(items)
    while left:
        p=left.pop()
        group={p}
        stack=[p]
        while stack:
            v=stack.pop()
            new={w for w in left if joined(v,w)}
            group|=new
            stack.extend(new)
            left-=new
        yield frozenset(group)

def explore(F,U,O,orders,stats):
    B=F|U; allpts=B|O
    ranked=[{x:i for i,x in enumerate(axes)} for axes in orders]
    # Each map is the finite set of nontrivial (source,target) pairs.
    def sort(s,j):return tuple(sorted(s,key=ranked[j].get))
    def assign(D):
        for im in combinations(sorted(allpts),len(D)):
            f=dict(zip(sort(D,0),sort(im,0)))
            if tuple(map(f.get,sort(D,1)))!=sort(im,1):continue
            a=frozenset((x,y) for x,y in f.items() if x!=y)
            if a:yield a
    def src(a):return frozenset(x for x,y in a)
    def active(a):return frozenset(x for pair in a for x in pair)
    def gaps(X,Z,j):
        return {x:sum(ranked[j][z]<ranked[j][x] for z in Z) for x in X}
    def connected(X,Z):
        u,v=[gaps(X,Z,j) for j in range(2)]
        return len(list(blocks(X,lambda x,y:u[x]==u[y] or v[x]==v[y])))==1
    def runs(X,Z):
        ans=[]
        for j in range(2):
            g=gaps(X,Z,j)
            ans.append(tuple(tuple(x for x in sort(X,j) if g[x]==t) for t in sorted(set(g.values()))))
        return tuple(ans)
    def graph(D):
        vertices=frozenset(a for a in assign(D) if connected(active(a),D-src(a)))
        adj=set()
        for j in range(2):
            r=sort(D,j)
            adj.update(frozenset(z) for z in zip(r,r[1:]))
        def meet(a,b):
            return bool(active(a)&active(b)) or any(frozenset(z) in adj for z in product(src(a),src(b)))
        eyes={}
        for h in blocks(vertices,meet):
            A=frozenset.union(*(src(a) for a in h));X=frozenset.union(*(active(a) for a in h))
            edges=frozenset(frozenset((a,b)) for a,b in combinations(h,2) if meet(a,b))
            eyes[h]=(A,X,runs(X,D-A),edges)
        return eyes
    def leading(A,X,r):
        u,v=r
        cells=[frozenset(i)&frozenset(j) for i in u for j in v if not set(i).isdisjoint(j)]
        if len(cells)!=len(u)+len(v)-1:return None
        if not all(len(c&A)==1 and len(c)>1 for c in cells):return None
        return frozenset((x,y) for c in cells for x in c&A for y in c-A)
    candidates=[]
    pairs={x: (x+1 if (x-min(U))%2==0 else x-1) for x in U}
    for group,(A,X,r,_) in graph(B).items():
        if len(A&U)!=1:continue
        s=next(iter(A&U));t=pairs[s]
        # Extend test to any optional mark, not just first.
        plant=leading(A,X,r)
        if not plant:continue
        stats['candidates']+=1
        if r!=runs(X,F-A):continue
        candidates.append((group,A,X,r,plant,s,t))
    if not candidates:return
    V=set()
    for Q in subsets(U):
        for a in assign(F|Q):
            if Q.issubset(src(a)) and connected(active(a),F-src(a)):V.add(a)
    stats['potential vertices']+=len(V)
    touched=set()
    for a in V:
        X=active(a);Z=F-src(a)
        for j in range(2):
            g=gaps(X|U,Z,j)
            touched.update(t for t in U if any(g[t]==g[x] for x in X))
    def orient(chosen):return frozenset(chosen)|F
    for group,A,X,r,plant,s,t in candidates:
        if t in touched:
            stats['bad mate']+=1;continue
        if any(not a.issubset(plant) and connected(X|active(a),F-(A|src(a))) for a in V):
            stats['intruded']+=1;continue
        stats['good']+=1
        stats['cost '+str(len(X-A))]+=1
        if s!=sort(A,0)[0]:stats['nonfirst']+=1
        remain=X-{s}-{y for x,y in plant if x==s}
        rest=[(v,pairs[v]) for v in U-{s,t} if v<pairs[v]]
        frozen_off=None
        for chosen in product(*rest):
            on=graph(orient(chosen)|{s});off=graph(orient(chosen)|{t})
            assert group in on and on.pop(group)[:3]==(A,X,r)
            localoff={h:off.pop(h) for h in list(off) if off[h][1]&X}
            assert on==off
            assert set().union(*(x[1] for x in localoff.values()))==remain
            for a,x,l,e in localoff.values():
                assert leading(a,x,l) and len(x-a)<len(X-A)
            assert frozen_off is None or frozen_off==localoff
            frozen_off=localoff
            stats['exterior components']+=len(on)
            stats['local off components']+=len(localoff)
            stats['orientations']+=1

if __name__=='__main__':
    rng=Random(421629)
    stats=Counter()
    for f,u,o,N in [(5,2,1,8000),(6,2,2,12000),(6,4,2,8000),(7,4,3,5000)]:
        F=frozenset(range(f));U=frozenset(range(f,f+u));O=frozenset(range(f+u,f+u+o))
        for z in range(N):
            a=list(range(f+u+o));b=a[:]
            rng.shuffle(a);rng.shuffle(b)
            if z%3:
                # Force a close single or double pair, alternating axis orientation.
                for j,v in enumerate([a,b]):
                    for d in range(min(o,1+(z%3==2))):
                        y=f+u+d;v.remove(y)
                        v.insert(v.index(f)+((z+j+d)%2),y)
            explore(F,U,O,(a,b),stats)
        print((f,u,o,N),sorted(stats.items()),flush=True)
