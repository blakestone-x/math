#!/usr/bin/env python3
"""Exact diagnostic for the reductions, using brute path and cycle oracles."""
import random
from itertools import combinations

def path_component(E,x,q):
    out=set()
    def extend(path):
        e=path[-1]
        # Every endpoint candidate in the last edge not in previous path edges.
        prev=0
        for f in path[:-1]: prev|=f
        out.update(1<<j for j in range(e.bit_length()) if (e&~prev)>>j&1)
        for f in E:
            if f not in path and 0<(e&f).bit_count()<=q and not f&prev and not f&x:
                extend(path+[f])
    for e in E:
        if e&x: extend([e])
    return out

def direct_cycle(E,q):
    for l in range(3,len(E)+1):
        for S in combinations(E,l):
            # Intersection graph must be a connected 2-regular graph.
            adj=[[j for j,t in enumerate(S) if i!=j and s&t]
                 for i,s in enumerate(S)]
            if any(len(a)!=2 for a in adj): continue
            if any((S[i]&S[j]).bit_count()>q for i,a in enumerate(adj) for j in a): continue
            if any(a&b&c for a,b,c in combinations(S,3)): continue
            seen={0}; stack=[0]
            while stack:
                for j in adj[stack.pop()]:
                    if j not in seen: seen.add(j); stack.append(j)
            if len(seen)==l: return True
    return False

def reduce_general(E,q):
    for e in E:
        for u in E:
            A=e&u
            if e==u or not 0<A.bit_count()<=q: continue
            R=[w for w in E if w==u or not w&e or
               (w!=e and not w&A and 0<(e&w).bit_count()<=q)]
            x=A&-A
            if any(y&e and not y&A for y in path_component(R,x,q)): return True
    return False

def reduce_rank3(E):
    for e in E:
        V=[1<<j for j in range(e.bit_length()) if e>>j&1]
        for x,y in combinations(V,2):
            R=[w for w in E if not w&(e^x^y) and not (w&x and w&y)]
            if y in path_component(R,x,1): return True
    return False

def main():
    rng=random.Random(261231)
    checked=cycles=rank3=0
    for k in (3,4,5):
        q=k-2
        for _ in range(400):
            n=rng.randrange(5,10)
            pool=[sum(1<<i for i in S) for r in range(1,k+1)
                  if r<=n for S in combinations(range(n),r)]
            E=rng.sample(pool,rng.randrange(2, min(len(pool),10)+1))
            ans=direct_cycle(E,q)
            assert reduce_general(E,q)==ans
            if k==3:
                assert reduce_rank3(E)==ans
                rank3+=1
            checked+=1
            cycles+=ans
    print(f"PASS hypergraphs={checked} positive={cycles} rank3={rank3}")
if __name__=='__main__': main()
