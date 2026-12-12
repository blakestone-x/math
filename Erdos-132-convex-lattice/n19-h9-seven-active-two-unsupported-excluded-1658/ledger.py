"""Seven diameter ends, all centers, with two unsupported sites."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product

C=(1,2,3,5,6,7,8)  # H minus X=0,Y=4
def graphs(i=1,j=5,G=()):
    G=G+((i,j),)
    if max(Counter(v for e in G for v in e).values())>2:
        return
    if (i,j)==(3,8):
        yield G
    for a,b in ((i+1,j),(i,j+1),(i+1,j+1)):
        if a<=3 and b<=8:
            yield from graphs(a,b,G)

def boundary(singles):
    B=[]
    support={}
    def append(site,*centers):
        B.append(site)
        support[site]=set(centers)
    for i in range(9):
        if i not in C:
            append(4-i,i)  # inactive pair; only this support recorded
        else:
            for _ in range(singles.count(i)):
                append(9+len(B),i)
            if i+1 in C:
                append(9+len(B),i,i+1)
    assert len(B)==len(set(B))==10
    return B,support

def short_path(edges,support,limit):
    nodes=set(C)|set(support)
    adj={v:set() for v in nodes}
    for i,j in edges:
        adj[i].add(j)
        adj[j].add(i)
    for i in C+(0,):
        goal={v for v in support if i in support[v]}
        reach={i}
        for _ in range(limit):
            reach |= set.union(*(adj[u] for u in reach))
        if goal & reach:
            return True
    return False

def trials(G):
    N={i:{a+b-i for a,b in G if i in (a,b)} for i in C}
    pivots={i for i in C if len(N[i])==2}
    hinges=[i for i in pivots if not N[i]&pivots]
    assert len(hinges)<=1
    for singles in combinations_with_replacement(C,3):
        B,S=boundary(singles)
        sides=[(B[i-1],B[i]) for i in range(len(B))]
        for hinge in [None]+hinges:
            M=[] if hinge is None else [tuple(sorted(N[hinge]))]
            choices=[]
            for i in C:
                use=(hinge is None or i not in pivots or i==hinge)
                choices.append([None]+[v for v in B if use and S[v]==N[i]])
            for ends in product(*choices):
                L={i:v for i,v in zip(C,ends) if v is not None}
                r=14-len(M)-len(L)
                if r>9 or len(set(L.values()))!=len(L):
                    continue
                assert r>=0
                mixed=pivots&L.keys()
                adjacent=any(N[i]&mixed for i in mixed)
                mates=[tuple(sorted(L[u] for u in N[i]))
                       for i in mixed if N[i]<=L.keys()]
                limit=7 if pivots<=L.keys() else 6
                for R in combinations(sides,r):
                    if short_path(M+list(L.items())+list(R),S,limit):
                        yield 'path'
                    elif adjacent and any(tuple(sorted(e)) in mates for e in R):
                        yield 'turn'
                    else:
                        yield 'open'

if __name__=='__main__':
    totals=Counter()
    print('G | layouts | trials | path | turn | open')
    for G in graphs():
        c=Counter(trials(G))
        totals.update(c)
        print(''.join(str(v) for e in G for v in e),84,
              sum(c.values()),c['path'],c['turn'],c['open'])
    print('total trials',sum(totals.values()),'path',totals['path'],
          'turn',totals['turn'],'open',totals['open'])
    assert not totals['open']
