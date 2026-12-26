from itertools import permutations
from collections import defaultdict
from functools import lru_cache
from math import prod
def E(a,b):return tuple(sorted((a,b)))
def normalize(edges):
    vs={v for e in edges for v in e}
    if not vs:return 0,()
    org=min(vs); vary=0
    for v in vs:vary|=v^org
    pos=[i for i in range(vary.bit_length()) if (vary>>i)&1]
    def compress(x):
        return sum(((x>>i)&1)<<j for j,i in enumerate(pos))
    return len(pos),tuple(sorted(E(compress(a),compress(b)) for a,b in edges))
@lru_cache(None)
def orbit(d,edges):
    if d==0:return (),1
    reps=[]
    for p in permutations(range(d)):
        base={v:sum(((v>>i)&1)<<p[i] for i in range(d)) for v in set(v for e in edges for v in e)}
        for mask in range(1<<d):
            reps.append(tuple(sorted(E(base[a]^mask,base[b]^mask) for a,b in edges)))
    return min(reps),reps.count(edges)
def shape(edges):
    d,e=normalize(edges)
    c,b=orbit(d,e)
    return len(e),d,c,b
def embeddings(H,n):
    V=max(v for e in H for v in e)+1
    adj=[set() for _ in range(V)]
    for a,b in H:adj[a].add(b);adj[b].add(a)
    order=[0]
    while len(order)<V:
        order.append(next(i for i in range(V) if i not in order and adj[i]&set(order)))
    a={0:0}
    def rec(k):
        if k==len(order):yield tuple(sorted(E(a[x],a[y]) for x,y in H));return
        v=order[k]; hit=adj[v]&set(a)
        u=next(iter(hit))
        for i in range(n):
            z=a[u]^(1<<i)
            if z in a.values() or not all((z^a[w]).bit_count()==1 for w in hit):continue
            a[v]=z
            yield from rec(k+1)
            del a[v]
    yield from rec(1)
def roles(H,n):
    full=set();almost=set()
    for es in embeddings(H,n):
        for mask in range(1<<n):
            active=tuple(sorted(E(a^mask,b^mask) for a,b in es))
            full.add(active)
            for j in range(len(active)):almost.add(active[:j]+active[j+1:])
    return full,almost
Hs={'edge':((0,1),),'P2':((0,1),(1,2)),'P3':((0,1),(1,2),(2,3)),'P4':((0,1),(1,2),(2,3),(3,4)),
    'S3':((0,1),(0,2),(0,3)),'S4':((0,1),(0,2),(0,3),(0,4)),
    'T4':((0,1),(0,2),(0,3),(3,4)),'C4':((0,1),(1,2),(2,3),(3,0))}
data={}; placements=0
for name,H in Hs.items():
    e=len(H)
    # catalog in Q_e, independently enumerate rooted versions and normalize.
    cat=[set(),set()]
    for es in embeddings(H,e):
        cat[0].add(shape(es))
        for j in range(e):cat[1].add(shape(es[:j]+es[j+1:]))
    data[name]=cat
    for n in [e,e+1]:
        sets=roles(H,n)
        for role,es in enumerate(sets):
            C=defaultdict(int)
            for A in es:C[shape(A)]+=1
            assert set(C)==cat[role],(name,n,role,'catalog')
            for (m,d,c,b),count in C.items():
                if not m: assert count==1;continue
                assert count==2**n*prod(range(n-d+1,n+1))//b,(name,n,m,d,b,count)
                placements+=count
    print(name,'full',[(m,d,b) for m,d,c,b in sorted(cat[0])], 'almost',[(m,d,b) for m,d,c,b in sorted(cat[1])])
print('all actual placement counts',placements)
# The overlapping-role example: S3 almost and P2 full share their unique maximal shape.
a=[z for z in data['S3'][1] if z[1]==max(x[1] for x in data['S3'][1])]
b=[z for z in data['P2'][0] if z[1]==max(x[1] for x in data['P2'][0])]
assert a==b and len(a)==1
assert a[0][0:2]==(2,2)
assert a[0][3]==2
print('S3 almost + P2 full same rare shape b=2, requires two occurrences')
assert [(m,d,b) for m,d,c,b in data['C4'][1]]==[(3,2,2)]
print('C4 almost shape b=2 exact')
