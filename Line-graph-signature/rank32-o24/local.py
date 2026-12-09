"""Local EXTERIOR only: 5/6 subdivided portal links in ordinary cubic cores of order 8/6."""
from itertools import combinations
from pathlib import Path
import sys

assert __debug__
def cycle_lengths(A,S):
    lengths=set()
    def path(start,P):
        v=P[-1]
        for w in A[v]&S:
            if w==start and len(P)>=3 and P[1]<v:lengths.add(len(P))
            if w>start and w not in P:path(start,P+(w,))
    for x in S:path(x,(x,))
    return lengths

def matchings(edges,k,omit):
    def go(start,need,used,seq):
        if need==0:yield set(used),seq;return
        for i in range(start,len(edges)-need+1):
            e=edges[i]
            if not (set(e)&used):yield from go(i+1,need-1,used|set(e),seq+(i,))
    yield from go(0,k,set(omit),())

def components(A,S):
    U=set(S)
    while U:
        v=U.pop();seen={v};todo=[v]
        while todo:
            x=todo.pop();tail=A[x]&U
            todo.extend(tail);seen|=tail;U-=tail
        yield seen

def verify(A, edges, mode, p, selected, P, goal):
    # A crossed p already used in the inner-to-outer match; a blocked port's
    # sole inside anchor is the unselected root. All other selected portals
    # attach at most once to the selected inside forest.
    universe=set()
    for j in selected:
        a,b=edges[j]
        assert not ({a,b}&universe)
        universe|={a,b}
    active=set(P)
    if mode=='cross':
        assert len(selected)==goal-1 and p not in universe
        universe.add(p)
    else:
        assert len(selected)==goal and mode=='block'
        active.remove(p)
    # Literal connected components can never contain two active ports.
    if any(len(K&active)>1 for K in components(A,universe)):return False
    # Hexagons are guaranteed hit by a mark from decorated girth ≥7; the
    # exterior witness uses at most one selected unit per chosen marked link.
    return cycle_lengths(A,universe)<={6}

def literal_audit(edges, mode, p, chosen, P, goal):
    endpoints=set()
    for j in chosen:
        u,v=edges[j]
        assert u not in endpoints and v not in endpoints
        endpoints.update((u,v))
    if mode=='cross':
        assert p not in endpoints and len(endpoints)==2*(goal-1)
        endpoints.add(p)
    else:assert mode=='block' and len(endpoints)==2*goal
    V=set(endpoints);active=set(P)&V
    if mode=='block':active.discard(p)
    adj={u:[] for u in V};d={u:u for u in V}
    def root(x):
        while d[x]!=x:x=d[x]
        return x
    for k,(a,b) in enumerate(edges):
        if a not in V or b not in V:continue
        d[root(a)]=root(b)
        adj[a].append((b,k));adj[b].append((a,k))
    assert len({root(x) for x in active})==len(active)
    # Independently anchor every cycle at its minimum literal edge, rather
    # than at its least vertex. A long cycle would have no compulsory mark.
    def back(arm,visited,v,b,distance):
        if v==b:
            assert distance==5
            return
        for y,j in adj[v]:
            if j>arm and y not in visited:
                back(arm,visited|{y},y,b,distance+1)
    for arm,(a,b) in enumerate(edges):
        if a in V and b in V:back(arm,{a},a,b,0)

def trial(n,k,goal):
    total=good=0;failure=[]
    for l in Path(f'seed{n}.txt').read_text().splitlines():
        word,s,*Z=l.split(); assert word=='seed'
        K=[tuple(map(int,z.split('-'))) for z in Z]
        stats=[0,0,0,0]
        for cuts in combinations(range(len(K)),k):
            stats[0]+=1
            edges=[]
            for j,(a,b) in enumerate(K):
                if j in cuts:
                    r=n+cuts.index(j)
                    edges.extend(((a,r),(b,r)))
                else:edges.append((a,b))
            W=set(range(n+k))
            A=[set() for _ in W]
            for a,b in edges:
                assert b not in A[a]
                A[a].add(b);A[b].add(a)
            if any(x<6 for x in cycle_lengths(A,W)):
                stats[1]+=1;continue
            P=set(range(n,n+k))
            proof=None
            for p in sorted(P):
                for _,S in matchings(edges,goal-1,{p}):
                    if verify(A,edges,'cross',p,S,P,goal):proof=('cross',p,S);break
                if proof:break
            if not proof:
                for _,S in matchings(edges,goal,()):
                    for p in sorted(P):
                        if verify(A,edges,'block',p,S,P,goal):proof=('block',p,S);break
                    if proof:break
            if not proof:
                failure.append((s,cuts))
                stats[3]+=1
                continue
            literal_audit(edges,*proof,P,goal)
            stats[2]+=1
            print('witness',n,s,cuts,proof)
        print('counts',n,s,*stats)
        total+=stats[0]-stats[1];good+=stats[2]
    print('scope',n,'admitted',total,'positive',good,'failures',failure)
    assert not failure and total=={6:49,8:16}[n]

if __name__=='__main__':
    trial(6,6,4)
    trial(8,5,5)
