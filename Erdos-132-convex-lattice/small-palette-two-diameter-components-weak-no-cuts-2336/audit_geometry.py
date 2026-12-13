from itertools import combinations, product
from collections import Counter

def independent(order,ends,leg):
    # Physical path labels 0..4 and the isolated edge 5..6.
    diam=[{j,j+1} for j in range(4)]+[{5,6}]
    units=[{0,3},{1,4}]+[set(p) for p in leg]
    D=[set() for _ in order]; U=[set() for _ in order]
    for a,b in diam:
        D[a].add(b); D[b].add(a)
    for a,b in units:
        U[a].add(b); U[b].add(a)
    H=[D[a]|U[a] for a in range(7)]
    prev={p:order[k-1] for k,p in enumerate(order)}
    succ={prev[p]:p for p in order}
    adj={p:{prev[p],succ[p]} for p in order}
    def main(a,b):
        assert b in adj[a]
        q=D[a]&D[b]
        if q:
            assert len(q)==1
            return q
        r=H[a]&H[b]
        assert len(r)==2
        return r
    counts=Counter()
    for A,B in product(*ends):
        junctions={frozenset(A):7,frozenset(B):8}
        ctr=[set() for _ in range(7)]+[main(*A),main(*B)]
        unselected=[set().union(*(main(i,b) for b in adj[i]
                       if frozenset((i,b)) not in junctions)) for i in range(7)]
        for mult in product(range(3),repeat=7):
            hi=[v.copy() for v in H]+[set(A),set(B)]
            pin=ctr.copy()
            seq=[[] for _ in order]
            for c,k in enumerate(mult):
                seq[c]=list(range(len(hi),len(hi)+k))
                hi+= [{c} for _ in range(k)]
                pin+= [unselected[c]]*k
            n=len(hi)
            for i in range(7,n):
                for j in hi[i]:
                    hi[j].add(i)
            # Begin with all non-high distances, never generating just the
            # claimed candidates. Erase by geometric necessities in turn.
            can=[set(range(n))-hi[x]-{x} for x in range(n)]
            # Each active target is adjacent to a high target of its pin.
            for x in range(n):
                for c in order:
                    if not (adj[c]&hi[x]):
                        can[x].discard(c)
            # A supported pair must hit a controller in each direction.
            for x in range(7,n):
                can[x].difference_update(y for y in range(7,n) if not (hi[y]&pin[x]))
            # Read each unit row by decorated positions rather than masks.
            for c in order:
                pos={}
                for x in U[c]:
                    assert (prev[c] in D[x]) != (succ[c] in D[x])
                    pos[x] = -4 if prev[c] in D[x] else 4
                for x in (7,8):
                    if c in hi[x]:
                        pos[x]=-3 if prev[c] in hi[x] else 3
                for rank,x in enumerate(seq[c]):
                    pos[x]=rank
                assert set(pos)==(hi[c]-D[c])
                assert len(pos)==len(set(pos.values()))
                row=sorted(pos,key=pos.get)
                for y in range(n):
                    live=[v for v in row if v not in hi[y]]
                    if not live: continue
                    if y==prev[c]:
                        can[y].difference_update(live[1:])
                    elif y==succ[c]:
                        can[y].difference_update(live[:-1])
                    else:
                        can[y].difference_update(live[1:-1])
            num=sum(x in can[y] for x in range(n) for y in can[x] if x<y)
            counts[num]+=1
    return counts

res=Counter()
for order,ends,leg in [
    ((0,2,4,5,1,3,6),(((4,5),(3,6)),((5,1),(6,0))),((4,6),(3,5),(5,0),(6,1))),
    ((1,3,5,0,2,4,6),(((3,5),(4,6)),((5,0),(6,1))),((3,6),(4,5),(5,1),(6,0)))
]:
    cnt=independent(order,ends,leg)
    print(order,sum(cnt.values()),max(cnt),sorted(cnt.items()))
    res.update(cnt)
print("independent",sum(res.values()),max(res),sorted(res.items()))
assert max(res)==14 and sum(res.values())==17496
