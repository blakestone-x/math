"""Direct labeled Pruefer enumeration, without pre-canonical filtering."""
from itertools import product,combinations
from collections import Counter
V=range(8)
def edge(i,j):return tuple(sorted((i,j)))
def encode(E):return ''.join(str(x)+str(y) for x,y in sorted(E))
def key(E):return min(encode([edge((i*h+k)%8,(j*h+k)%8) for i,j in E]) for k in V for h in (-1,1))
def decode(w):
    Z=set()
    live=set(V)
    for i,v in enumerate(w):
        u=min(live-set(w[i:]))
        Z.add(edge(u,v));live.remove(u)
    Z.add(edge(*live))
    return Z
quads=[]
for a,b,c,d in combinations(V,4):
    for e,f in [((a,b),(c,d)),((b,c),(a,d))]:
        quads.append((e,f,(a,c),(b,d)))
def tree(E):
    N=[set() for i in V]
    for i,j in E:
        N[i].add(j);N[j].add(i)
    def far(x,y):
        return max([0]+[1+far(i,x) for i in N[x] if i!=y])
    if max(far(x,None) for x in V)<5:return
    removed=set()
    for i in V:
        f=sorted(N[i],key=lambda j:(j-i)%8)
        removed.update(f[1:-1])
    assert all(len(N[i])==1 for i in removed)
    W=sorted(set(V)-removed)
    assert sorted(len(N[i]-removed) for i in W)==[1,1]+[2]*(len(W)-2)
    C={edge(i,j) for i,j in zip(W,W[-1:]+W[:-1]) if N[i]&N[j]}
    assert len(C)==len(W)-2
    pool=set(combinations(V,2))-E
    for e,f,x,y in quads:
        if {x,y}<=E:continue
        if e in E:pool.discard(f)
        if f in E:pool.discard(e)
    assert not pool&C
    orbit=key(E)
    hist=Counter()
    for bits in product((0,1),repeat=len(pool)):
        B={e for e,t in zip(sorted(pool),bits) if t}
        if any(e in B and f in B and x not in E and y not in E for e,f,x,y in quads):continue
        hist[len(B)]+=1
        if len(B)==7:
            masks.add(pairkey(E,B))
    assert max(hist)==len(W)-1
    bins[len(W)]+=1
    reps[orbit]=(len(W),sum(hist.values()),hist[7])
def pairkey(E,B):
    def tr(S,h,k):
        return encode([edge((i*h+k)%8,(j*h+k)%8) for i,j in S])
    return min((tr(E,h,k),tr(B,h,k)) for k in V for h in (-1,1))
bins=Counter();reps={};masks=set()
for w in product(V,repeat=6):
    Z=decode(w)
    if not any(e in Z and f in Z for e,f,x,y in quads):
        tree(Z)
print('labeled',sorted(bins.items()))
for key,row in sorted(reps.items()):print(key,*row)
print('simultaneous seven-mark orbits',sorted(masks))
assert Counter(z[0] for z in reps.values())=={6:6,7:3,8:1}
assert masks=={('03041415252637','05131624273647')}
