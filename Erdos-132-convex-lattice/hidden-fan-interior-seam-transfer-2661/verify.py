from itertools import combinations, product


def build(blocks):
    # Start just after a simultaneous transition. At the half-period
    # end the exchanged first cell has both coordinate endpoints advanced.
    first = sum(v.count('X')+1 for v in blocks)
    second = sum(v.count('Y')+1 for v in blocks)
    n = first+second
    i,j = 0,first
    cells=[]
    original_units=set()
    for word in blocks:
        seq=[(i,j)]
        for step in word:
            i+=step=='X'
            j+=step=='Y'
            seq.append((i,j))
        cells.append(seq)
        for h in range(len(word)-1):
            if word[h:h+2]=='XY':
                original_units.add(tuple(sorted((seq[h][0],seq[h+2][1]))))
            if word[h:h+2]=='YX':
                original_units.add(tuple(sorted((seq[h+2][0],seq[h][1]))))
        i+=1
        j+=1
    assert (i,j)==(first,n)
    adj=[set() for _ in range(n)]
    for a,b in sum(cells,[]):
        assert a<first<=b<n
        adj[a].add(b)
        adj[b].add(a)
    hidden={q for mates in adj for q in sorted(mates)[1:-1]}
    assert all(len(adj[q])==1 for q in hidden)
    surv=set(range(n))-hidden
    sub={i:adj[i]&surv for i in surv}
    assert all(1<=len(a)<=2 for a in sub.values())

    def path(G,i,j):
        stack=[(i,())]
        while stack:
            x,p=stack.pop()
            if x in p:
                continue
            q=p+(x,)
            if x==j:
                return q
            for y in G[x]:
                if y not in q:
                    stack.append((y,q))
        return ()

    deleted=kept=0
    for i,j in original_units:
        p=path(adj,i,j)
        assert len(p)==4 and all(len(adj[w])>=2 for w in p[1:3])
        assert (set(p)<=surv)==(i in surv and j in surv)
        if i in surv and j in surv:
            assert path(sub,i,j)==p
            kept+=1
        else:
            deleted+=1
    low=0
    for i,j in combinations(sorted(surv),2):
        p=path(sub,i,j)
        if len(p) in (3,5):
            assert path(adj,i,j)==p and (i,j) not in original_units
            low+=1
    return kept,deleted,len(hidden),low


def run():
    words=[''.join(w) for size in (1,2,3) for w in product('XY',repeat=size)]
    count=0
    stats=[0,0,0,0]
    for b in product(words,repeat=3):
        data=build(b)
        count+=1
        stats=[a+c for a,c in zip(stats,data)]
    for b in product('XY',repeat=6):
        for left,right in product(words[:2],repeat=2):
            data=build((left,''.join(b),right,'XY'))
            count+=1
            stats=[a+c for a,c in zip(stats,data)]
    assert all(stats) and count==3000
    print(f'{count} original half-period words with actual exchanged wrap.')
    print(f'{stats[0]} surviving and {stats[1]} pruned candidate switches; {stats[2]} hidden vertices.')
    print(f'{stats[3]} retained two-/four-step pairs preserve original tree paths and are not switch candidates.')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('assertions must be enabled')
    run()
