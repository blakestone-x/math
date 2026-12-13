"""Diameter-tree and unit masks on eight cyclic letters.
Run python3 -IB verify.py. Counts concern necessary conditions only.
"""
from itertools import combinations
from collections import Counter

assert __debug__

V = tuple(range(8))
E = tuple(combinations(V,2))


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
    return min(tuple(sorted(pair((k+r*x)%8,(k+r*y)%8) for x,y in edges))
               for k in V for r in (1,-1))

def neighbors(edges):
    return [frozenset(v for v in V if v!=u and pair(v,u) in edges)
            for u in V]

def trees(D=(),remaining=E):
    if len(D)==7:
        if len(set(sum(D,())))!=8 or canonical(D)!=D:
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
        if parts==1:
            yield D
        return
    for k,e in enumerate(remaining):
        yield from trees(D+(e,),tuple(f for f in remaining[k+1:] if meet(e,f)))

def fan(u,S):
    return sorted(S,key=lambda v:(v-u)%8)

def marks(D):
    pool=[e for e in E if e not in D and all(
        meet(e,d) or all(f in D for f in diagonals(e,d)) for d in D)]
    for k in range(0,len(pool)+1):
        for M in combinations(pool,k):
            if all(meet(x,y) or any(f in D for f in diagonals(x,y))
                   for x,y in combinations(M,2)):
                yield M


def enc(edges): return ''.join(str(i)+str(j) for i,j in edges)


def structure(D):
    nb=neighbors(D)
    hide=set()
    for u in V:
        hide.update(fan(u,nb[u])[1:-1])
    W=tuple(v for v in V if v not in hide)
    assert all(len(nb[x])==1 for x in hide)
    nonleaves={x for x in V if len(nb[x])>1}
    assert all(len(nb[x] & nonleaves)<=2 for x in nonleaves)
    assert len(W)==2+len(nonleaves) or len(nonleaves)==1
    if len(W)<6:return None
    assert all(1<=len(nb[x]&set(W))<=2 for x in W)
    G=tuple(pair(i,j) for i,j in zip(W,W[1:]+W[:1]))
    S=tuple(e for e in G if nb[e[0]] & nb[e[1]])
    assert len(S)==len(W)-2
    O=tuple(e for e in G if e not in S)
    return W,S,O


def census():
    bins=Counter()
    for D in trees():
        data=structure(D)
        if not data:continue
        W,S,O=data
        mm=list(marks(D))
        assert mm and all(not (set(S)&set(M)) for M in mm)
        top=max(map(len,mm))
        assert top==len(W)-1
        bins[len(W)]+=1
        print('D',enc(D),'retained',''.join(map(str,W)),
              'ordinary',enc(O),'max_marks',top)
        for M in mm:
            if len(M)>=7:
                yield D,M
    assert sorted(bins.items())==[(6,6),(7,3),(8,1)]


if __name__=='__main__':
    [(D,M)]=census()
    assert (enc(D),enc(M))==('03041415252637','05131624273647')
    path=(6,2,5,1,4,0,3,7)
    def step(t):return {pair(x,y) for x,y in zip(path,path[t:])}
    assert set(D)==step(1) and set(M)==step(3)|step(6)
    print('seven-mark candidate',enc(D),enc(M))
