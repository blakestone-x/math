"""Exact finite diagnosis of BFS/DFS PSOP recurrences, Python stdlib only.
Graph adjacency and poset ideals are integer bitmasks. Brute side enumerates
legal ordinary search prefixes with label priorities independent of proposed DP.
Tests all labelled connected graphs through n=4 and all transitively closed
orders compatible with a fixed labelling; larger random tests relabel the order.
"""
import itertools
import random
from functools import lru_cache

def bits(x):
    while x:
        b=x & -x
        yield b.bit_length()-1
        x-=b

def components(adj,mask):
    out=[]
    while mask:
        seen=mask & -mask
        fringe=seen
        while fringe:
            q=0
            for u in bits(fringe): q |= adj[u]
            fringe=q & mask & ~seen
            seen |= fringe
        out.append(seen)
        mask ^= seen
    return out

def neighborhoods(adj,mask):
    q=0
    for u in bits(mask): q |= adj[u]
    return q

def close_order(n, pairs):
    pred=[0]*n
    for u,v in pairs:
        pred[v]|=1<<u
    for mid in range(n):
        for v in range(n):
            if pred[v]>>mid&1: pred[v]|=pred[mid]
    return tuple(pred)

def ideal(mask,pred,within):
    return all(not(pred[v]&within&~mask) for v in bits(mask))

def ideals(pred,within):
    out=[0]; seen={0}
    for X in out:
        for v in bits(within&~X):
            if not(pred[v]&within&~X):
                Y=X|1<<v
                if Y not in seen: out.append(Y);seen.add(Y)
    return seen

def brute(adj,pred,s,bfs):
    n=len(adj); full=(1<<n)-1
    if pred[s]: return False
    def walk(order,X):
        if X==full:return True
        frontier=neighborhoods(adj,X)&~X
        labels={}
        for v in bits(frontier):
            visits=[i for i,u in enumerate(order) if adj[v]>>u&1]
            labels[v]=min(visits) if bfs else -max(visits)
        best=min(labels.values())
        return any(walk(order+(v,),X|1<<v) for v in labels
                   if labels[v]==best and not(pred[v]&~X))
    return walk((s,),1<<s)

def bfs_dp(adj,pred,s):
    n=len(adj); full=(1<<n)-1
    layers=[1<<s];seen=layers[0]
    while seen!=full:
        L=neighborhoods(adj,layers[-1])&~seen
        layers.append(L);seen|=L
    past=0
    for L in layers:
        if any(pred[v]&~(past|L) for v in bits(L)):
            return False
        past|=L
    F=ideals(pred,layers[-1])
    for i in range(len(layers)-2,-1,-1):
        L=layers[i]; nxt=layers[i+1]; new={0}
        for X in sorted(ideals(pred,L),key=int.bit_count):
            if not X: continue
            if neighborhoods(adj,X)&nxt not in F: continue
            if any(X^(1<<v) in new for v in bits(X)):new.add(X)
        F=new
    return layers[0] in F

def dfs_dp(adj,pred):
    n=len(adj);full=(1<<n)-1
    family=set()
    for I in ideals(pred,full):
        for C in components(adj,full^I):
            if ideal(I|C,pred,full):family.add(C)
    good={}
    for C in sorted(family,key=int.bit_count):
        roots=0
        for r in bits(C):
            if pred[r]&C:continue
            ds=components(adj,C^(1<<r))
            arcs=[set() for _ in ds]
            for i,X in enumerate(ds):
                for j,Y in enumerate(ds):
                    if i!=j and any(pred[v]&X for v in bits(Y)):arcs[j].add(i)
            used=set()
            while len(used)<len(ds):
                ready={i for i in range(len(ds)) if i not in used and arcs[i]<=used}
                if not ready:break
                used.update(ready)
            if len(used)!=len(ds):continue
            assert all(D in family for D in ds)
            if all(good[D]&adj[r] for D in ds):roots|=1<<r
        good[C]=roots
    return good[full]

def check(adj,pred):
    dfs=dfs_dp(adj,pred)
    for s in range(len(adj)):
        b=bfs_dp(adj,pred,s); d=bool(dfs>>s&1)
        bb=brute(adj,pred,s,True);dd=brute(adj,pred,s,False)
        assert (b,d)==(bb,dd),(adj,pred,s,b,d,bb,dd)
    return len(adj)*2

def adj_for(n,pairs):
    a=[0]*n
    for u,v in pairs:a[u]|=1<<v;a[v]|=1<<u
    return a

def main():
    total=0; rooted=0
    for n in range(1,5):
        pairs=list(itertools.combinations(range(n),2))
        orders={close_order(n,[e for i,e in enumerate(pairs) if m>>i&1])
                for m in range(1<<len(pairs))}
        g=0
        for m in range(1<<len(pairs)):
            a=adj_for(n,[e for i,e in enumerate(pairs) if m>>i&1])
            if len(components(a,(1<<n)-1))!=1:continue
            g+=1
            for pred in orders:
                rooted+=check(a,pred);total+=1
        print('exhaustive',n,'graphs',g,'orders',len(orders),'instances',g*len(orders))
    rng=random.Random(30901230)
    for n,num in [(5,300),(6,400),(7,300),(8,100)]:
        for _ in range(num):
            perm=list(range(n));rng.shuffle(perm)
            pairs=[(perm[i],perm[j]) for i in range(n) for j in range(i+1,n)]
            pred=close_order(n,[e for e in pairs if rng.random()<rng.uniform(.08,.65)])
            edges={(i,rng.randrange(i)) for i in range(1,n)}
            edges.update((j,i) for i,j in itertools.combinations(range(n),2) if rng.random()<rng.uniform(.1,.75))
            a=adj_for(n,edges)
            rooted+=check(a,pred);total+=1
        print('random',n,'instances',num)
    print('PASS',total,'instances',rooted,'rooted search comparisons')
if __name__=='__main__':main()
