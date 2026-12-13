"""Necessary symbolic screens for 2222. Run python3 -IB verify.py.
All counts are candidate decoration counts, not realizability claims.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter

V = tuple(range(9))
E = tuple(combinations(V,2))
stat = Counter()
residual = set()
survivors = []

def pair(x,y):
    return (x,y) if x<y else (y,x)

def meet(e,f):
    x,y = e
    u,v = f
    return x in f or y in f or x<u<y<v or u<x<v<y

def diagonals(e,f):
    x,y,u,v = sorted(e+f)
    return (x,u),(y,v)

def canonical(edges):
    return min(tuple(sorted(pair((k+r*x)%9,(k+r*y)%9) for x,y in edges))
               for k in V for r in (1,-1))

def neighbors(edges):
    return [frozenset(v for v in V if v!=u and pair(v,u) in edges)
            for u in V]

def trees(D=(),remaining=E):
    if len(D)==7:
        if set(sum(D,()))!=set(V) or canonical(D)!=D:
            return
        nb=neighbors(D)
        parts=0
        unseen=set(V)
        while unseen:
            front=[unseen.pop()]
            parts+=1
            while front:
                reach=unseen & nb[front.pop()]
                unseen.difference_update(reach)
                front.extend(reach)
        if parts==2:
            yield D
        return
    for k,e in enumerate(remaining):
        yield from trees(D+(e,),tuple(f for f in remaining[k+1:] if meet(e,f)))

def fan(u,S):
    return sorted(S,key=lambda v:(v-u)%9)

def marks(D):
    pool=[e for e in E if e not in D and all(
        meet(e,d) or all(f in D for f in diagonals(e,d)) for d in D)]
    for k in range(3,8):
        for M in combinations(pool,k):
            if all(meet(x,y) or any(f in D for f in diagonals(x,y))
                   for x,y in combinations(M,2)):
                yield M

def weak_compositions(n,r):
    if r==1:
        yield (n,)
    else:
        for x in range(n+1):
            for t in weak_compositions(n-x,r-1):
                yield (x,)+t

def orders(C,J,b):
    # Singles on each of the seven circles, then its departing
    # double, if occupied. Empty runs may occur.
    bare=set(C)-set(sum(J,()))
    extra=b-len(J)-len(bare)
    if extra<0:
        return
    for t in weak_compositions(extra,7):
        word=[]
        for k,u in enumerate(C):
            word.extend([(u,)]*(t[k]+(u in bare)))
            e=pair(u,C[(k+1)%7])
            if e in J:
                word.append(e)
        assert len(word)==b
        yield tuple(word)

@lru_cache(None)
def broken_paths(b,k):
    ans=[]
    for breaks in combinations(range(b),k):
        d=[[99]*b for _ in range(b)]
        for x in range(b):
            y=x
            while True:
                d[x][y]=d[y][x]=(y-x)%b
                if y in breaks:
                    break
                y=(y+1)%b
        ans.append((breaks,d))
    return ans

def attempt(D,M,nb,siblings,C,J,i,L):
    b=10-i
    piv={e:next(iter(nb[e[0]] & nb[e[1]])) for e in J
         if nb[e[0]] & nb[e[1]]}
    occupied=set(piv.values())
    assert len(occupied)==len(piv)
    # If k path components, at least target+k pairs must be
    # earned by active-active and active-B minima together.
    target=10-2*i-(i==3)
    kmax=min(b,len(siblings)+len(occupied)+b-len(J)-target)
    if kmax<1:
        return
    stat['admissible_top_count']+=1
    long=set(D+M)
    nonsibling=any(e not in siblings for e in piv)
    hinges=[]
    for u,v in D:
        if len(nb[u])==len(nb[v])==2:
            p,=nb[u]-{v}
            q,=nb[v]-{u}
            if pair(p,q) in M:
                hinges.append((u,v))
    equal=set()
    if any(u in occupied and v in occupied for u,v in hinges):
        equal.update(piv)
        for u,v in hinges:
            if u in occupied:
                equal.add(pair(*nb[v]))
            if v in occupied:
                equal.add(pair(*nb[u]))

    for word in orders(C,J,b):
        stat['orders']+=1
        allowed=[]
        for h,e in enumerate(word):
            if e in piv:
                allowed.append((h,(piv[e],),True))
            elif len(e)==1:
                allowed.append((h,tuple(sorted(nb[e[0]]-occupied)),False))
        allowed.sort(key=lambda f:not f[2])
        if len(allowed)+len(siblings)<target+1:
            continue
        opposed=[(x,y) for x,y in combinations(range(b),2)
                 if any(v in nb[u] for u in word[x] for v in word[y])]
        for k in range(1,kmax+1):
            need=target+k
            if len(allowed)+len(siblings)<need:
                continue
            for breaks,d in broken_paths(b,k):
                stat['break_sets']+=1
                if any(d[x][y]<=2 for x,y in opposed):
                    continue
                # Find all injective tilts. chosen[P] is a B-index.
                chosen={}
                def assignments(j):
                    if len(chosen)+len(allowed)-j+len(siblings)<need:
                        return
                    if j==len(allowed):
                        yield dict(chosen)
                        return
                    h,options,forced=allowed[j]
                    for p in options:
                        if p in chosen:
                            continue
                        if any(p in e and d[h][y]+1<L for y,e in enumerate(word)):
                            continue
                        if any(pair(p,q) in long and
                               d[h][y]+2<L+(pair(p,q) in D)
                               for q,y in chosen.items()):
                            continue
                        chosen[p]=h
                        yield from assignments(j+1)
                        del chosen[p]
                    if not forced:
                        yield from assignments(j+1)
                for H in assignments(0):
                    for r in range(max(0,need-len(H)),len(siblings)+1):
                        for earn in combinations(siblings,r):
                            stat['decorations']+=1
                            both=[e for e in earn if all(p in H for p in e)]
                            if len(set(sum(both,())))<2*len(both):
                                continue
                            if nonsibling and (any(e in piv for e in earn)
                                      or any(d[H[x]][H[y]]==1 for x,y in both)):
                                continue
                            stat['after_siblings']+=1
                            if any(x in H and y in H and d[H[x]][H[y]]==1
                               and set(word[H[x]]) & set(word[H[y]])
                               for x,y in equal):
                                continue
                            stat['after_hinges']+=1
                            # Stop here. The explicit residual is treated
                            # analytically, not declared infeasible by code.
                            shared=(2 in H and 3 in H and d[H[2]][H[3]]==1
                                    and word[H[2]]==(7,8) and word[H[3]]==(0,8))
                            residual.add((D,M,C,J,i,earn,shared))
                            survivors.append((word,breaks,tuple(sorted(H.items()))))

def screen(D):
    stat['diameters']+=1
    nb=neighbors(D)
    hidden=set()
    siblings=[]
    for u in V:
        z=fan(u,nb[u])
        hidden.update(z[1:-1])
        siblings.extend(pair(x,y) for x,y in zip(z,z[1:])
                        if len(nb[x])==len(nb[y])==1)
    W=[v for v in V if v not in hidden]
    if len(W)<7:
        return
    stat['retained']+=1
    L=8 if any(len(set(sum(t,())))==8 for t in combinations(D,4)) else 6
    assert len(siblings)<=3
    gaps=[pair(x,y) for x,y in zip(W,W[1:]+W[:1])]
    for M in marks(D):
        stat['marked_'+str(len(M))]+=1
        eligible=set(W)
        units=neighbors(M)
        for u in V:
            z=fan(u,units[u] | nb[u])
            eligible.difference_update(set(z[1:-1]) & units[u])
        for C in combinations(sorted(eligible),7):
            stat['center_choices']+=1
            available=[e for e in gaps if set(e)<=set(C)]
            for j in range(10-len(M),len(available)+1):
                for J in combinations(available,j):
                    stat['double_choices']+=1
                    for i in range(min(3,len(M)+j-10,10-j)+1):
                        stat['unsupported_choices']+=1
                        attempt(D,M,nb,siblings,C,J,i,L)

for D in trees():
    screen(D)
for k in sorted(stat):
    print(k,stat[k])
print('joint residual records',len(residual))
for element in sorted(residual):
    print(element)
print('decorated residuals',len(survivors))
for item in sorted(survivors):
    print(item)

assert stat['diameters']==30 and stat['retained']==25
assert residual=={(((0,3),(0,4),(0,5),(1,6),(2,7),(2,8),(3,8)),
                   ((0,2),(0,6),(1,5),(1,7),(2,6),(3,7),(4,8)),
                   (0,1,3,5,6,7,8),
                   ((0,1),(3,5),(5,6),(6,7),(7,8),(0,8)),3,((4,5),),True)}
assert len(survivors)==10
