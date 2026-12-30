"""Exact weighted block-rank diagnostics, independently enumerating full simple paths."""
from fractions import Fraction as F
from itertools import combinations
from collections import deque
import random
def all_paths(adj,s,t):
    if s==t:yield (s,);return
    def inner(seq):
        u=seq[-1]
        if u==t:yield tuple(seq);return
        for v in adj[u]:
            if v not in seq:yield from inner(seq+[v])
    yield from inner([s])
def ek(u,v):return tuple(sorted((u,v)))
def dist(adj,edges):
    d={}
    for u in adj:
        dd={u:F(0)};done=set()
        while len(done)<len(adj):
            v=min((x for x in dd if x not in done),key=dd.get);done.add(v)
            for z in adj[v]:
                val=dd[v]+edges[ek(v,z)]
                if z not in dd or val<dd[z]:dd[z]=val
        d[u]=dd
    return d
def length(p,edges):return sum((edges[ek(u,v)] for u,v in zip(p,p[1:])),F(0))
def cycle_paths(adj,edges,s,t):
    par={s:None};stack=[s];tree=set()
    while stack:
        a=stack.pop()
        for b in adj[a]:
            if b not in par:
                par[b]=a;tree.add(ek(a,b));stack.append(b)
    tadj={u:set() for u in adj}
    for a,b in tree:tadj[a].add(b);tadj[b].add(a)
    def ep(a,b):
        p=next(all_paths(tadj,a,b));return {ek(u,v) for u,v in zip(p,p[1:])}
    base=ep(s,t)
    cs=[ep(a,b)|{(a,b)} for a,b in sorted(set(edges)-tree)]
    result=set()
    for mask in range(1<<len(cs)):
        q=base.copy()
        for i,c in enumerate(cs):
            if mask>>i&1:q^=c
        qa={u:set() for u in adj}
        for a,b in q:qa[a].add(b);qa[b].add(a)
        if len(qa[s])!=1 or len(qa[t])!=1 or any(len(qa[x]) not in (0,2) for x in adj if x not in (s,t)):continue
        ps=list(all_paths(qa,s,t))
        if len(ps)==1 and len(ps[0])-1==len(q):result.add(ps[0])
    return result
def make(rng):
    blocks=[];edges={};n=1
    for _ in range(rng.randrange(1,5)):
        a=rng.randrange(n);k=rng.randrange(2,5)
        vs=[a]+list(range(n,n+k-1));n+=k-1
        if k==2:e={ek(*vs)}
        elif rng.randrange(2):e={ek(vs[i],vs[(i+1)%k]) for i in range(k)}
        else:e=set(combinations(sorted(vs),2))
        blocks.append((set(vs),e))
        for p in e:edges[p]=F(rng.randrange(1,11),rng.randrange(1,5))
    adj={v:set() for v in range(n)}
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    return blocks,edges,adj
def chain_path(inc,s,t):
    par={s:None};q=deque([s])
    while q:
        a=q.popleft()
        if a==t:break
        for b in inc[a]:
            if b not in par:par[b]=a;q.append(b)
    p=[];v=t
    while v is not None:p.append(v);v=par[v]
    return list(reversed(p))
def main():
    rng=random.Random(20261230);pairs=global_paths=local_paths=threshold_tests=0
    for _ in range(300):
        blocks,edges,adj=make(rng);n=len(adj);d=dist(adj,edges)
        inc={v:set() for v in range(n+len(blocks))}
        for i,(vs,es) in enumerate(blocks):
            for v in vs:inc[v].add(n+i);inc[n+i].add(v)
        for s,t in combinations(adj,2):
            pairs+=1
            ps=list(all_paths(adj,s,t));global_paths+=len(ps)
            ge=[p for p in ps if length(p,edges)==d[s][t]]
            ecc=[max(min(d[x][v] for v in p) for x in adj) for p in ge]
            ch=chain_path(inc,s,t)
            chosen=[x-n for x in ch[1::2]]
            U=set.union(*(blocks[i][0] for i in chosen))
            heights={i:{v:F(0) for v in blocks[i][0]} for i in chosen}
            for y in adj:
                if y in U:v=y
                else:
                    # First original vertex in chain union along unique incidence-tree route.
                    v=next(x for x in chain_path(inc,y,s) if x in U)
                i=next(i for i in chosen if v in blocks[i][0])
                heights[i][v]=max(heights[i][v],d[y][v])
            vals=[]
            for j,i in enumerate(chosen):
                vs,es=blocks[i];bg={v:set() for v in vs};be={e:edges[e] for e in es}
                for a,b in es:bg[a].add(b);bg[b].add(a)
                bd=dist(bg,be);a,b=ch[2*j],ch[2*j+2]
                lp=cycle_paths(bg,be,a,b)
                assert lp==set(all_paths(bg,a,b))
                local_paths+=len(lp)
                local=[max(heights[i][x]+min(bd[x][v] for v in p) for x in vs) for p in lp if length(p,be)==bd[a][b]]
                vals.append(local)
            assert max(min(vs) for vs in vals)==min(ecc)
            for q in set(ecc):
                count=1
                for vs in vals:count*=sum(x<=q for x in vs)
                assert count==sum(x<=q for x in ecc)
                threshold_tests+=1
    print("weighted block-tree graphs:",300)
    print("endpoint pairs:",pairs,"globally enumerated simple paths:",global_paths)
    print("local cycle-space paths:",local_paths,"exact count threshold tests:",threshold_tests)
if __name__=="__main__":main()
