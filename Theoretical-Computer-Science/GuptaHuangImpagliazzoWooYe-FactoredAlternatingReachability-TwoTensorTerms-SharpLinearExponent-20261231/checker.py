#!/usr/bin/env python3
"""Exact replay of binary-action synchronized tape blocks on finite games.
We intentionally permit configuration cycles in the test machine; compare
reachability attractors on the literal reachable tensor arena and original
configuration game. Local transition tables include malformed controls.
"""
from itertools import product
from collections import deque
import random
GAMMA=(0,1,2); B=2; STATES=(0,1,2,3); ACCEPT=2; REJECT=3
# nonterminal q=0 Eve or q=1 Adam; final q=2/3.
TARGET=('T',)
def attractor(vertices,edges,owner,target):
    W=set(target)
    while True:
        add=set()
        for u in vertices-W:
            succ=edges[u]
            if (owner(u)==0 and any(v in W for v in succ)) or (owner(u)==1 and all(v in W for v in succ)):
                add.add(u)
        if not add:return W
        W |= add
def bfs(start,nexts):
    seen={start};todo=deque([start]);E={}
    while todo:
        u=todo.popleft();succ=tuple(set(nexts(u)));E[u]=succ
        for v in succ:
            if v not in seen:seen.add(v);todo.append(v)
    return seen,E
def run(seed,ns,L):
    rng=random.Random(seed);N=3;inp=(0,1,1);ncell=ns*L
    # Each table entry holds one or two actual choices. Input symbols as read
    # by j; clamped work/input boundaries are incorporated into both models.
    rule={}
    for q,j,p,a in product((0,1),range(N),range(ncell),GAMMA):
        rule[q,inp[j],p,a]=tuple((rng.choices(STATES,[4,4,1,1])[0],rng.choice(GAMMA),rng.choice((-1,0,1)),rng.choice((-1,0,1))) for _ in range(rng.randrange(1,3)))
    def move(q,j,p,a,w,action):
        nq,write,dj,dp=rule[q,inp[j],p,a][action]
        return nq,max(0,min(N-1,j+dj)),max(0,min(ncell-1,p+dp)),write
    def original_next(u):
        if u==TARGET:return (TARGET,)
        q,j,p,w=u
        if q==ACCEPT:return (TARGET,)
        if q==REJECT:return (u,)
        out=[]
        for a in range(len(rule[q,inp[j],p,w[p]])):
            nq,nj,np,write=move(q,j,p,w[p],w,a)
            nw=w[:p]+(write,)+w[p+1:]
            out.append((nq,nj,np,nw))
        return out
    # phase l=0..B; prefix v stored as integer, branch phase l=B.
    # Every local state stores one block and replicated q,j,p,l,v.
    block_words=tuple(product(GAMMA,repeat=L))
    local=[(w,q,j,p,l,v) for w,q,j,p,l in product(block_words,STATES,range(N),range(ncell),range(B+1)) for v in range(1<<l)] + [TARGET]
    def local_step(i,u,a):
        if u==TARGET:return TARGET if a==0 else None
        w,q,j,p,l,v=u
        if q==ACCEPT:return TARGET if a==0 else None
        if q==REJECT:return u if a==0 else None
        h,o=divmod(p,L)
        if l<B:
            if i==h and a!=((w[o]>>(B-1-l))&1):return None
            return w,q,j,p,l+1,2*v+a
        if v not in GAMMA or a>=len(rule[q,inp[j],p,v]):return None
        nq,nj,np,write=move(q,j,p,v,None,a)
        nw=w[:o]+(write,)+w[o+1:] if i==h else w
        return nw,nq,nj,np,0,0
    tables=[{(u,a):v for u in local for a in (0,1) if (v:=local_step(i,u,a)) is not None} for i in range(ns)]
    T=(TARGET,)*ns
    def macro(u):
        if u==TARGET:return T
        q,j,p,w=u
        return tuple((w[i*L:(i+1)*L],q,j,p,0,0) for i in range(ns))
    def tensor_next(u):
        out=[]
        for a in (0,1):
            v=tuple(tab.get((ui,a)) for tab,ui in zip(tables,u))
            if None not in v:out.append(v)
        return out
    w0=tuple(rng.choice(GAMMA) for _ in range(ncell));u0=(rng.randrange(2),rng.randrange(N),rng.randrange(ncell),w0)
    orig,oe=bfs(u0,original_next);tens,te=bfs(macro(u0),tensor_next)
    W1=attractor(orig,oe,lambda u: 0 if u==TARGET else (u[0]==1),{TARGET}&orig)
    W2=attractor(tens,te,lambda u: 0 if u==T or u[0][4]<B else (u[0][1]==1),{T}&tens)
    checks=0
    for u in tens:
        if u==T:continue
        assert all(ui[1:]==u[0][1:] for ui in u)
        q,j,p,l,v=u[0][1:]
        w=tuple(x for ui in u for x in ui[0])
        if q in (0,1) and l<B:
            assert len(te[u])==1
            assert v==(w[p]>>(B-l))
        elif q in (0,1):
            assert v==w[p]
            assert set(te[u])=={macro(v) for v in original_next((q,j,p,w))}
        checks+=1
    for u in orig:
        assert macro(u) in tens
        assert (u in W1)==(macro(u) in W2)
        checks+=1
    return len(orig),len(tens),sum(len(t) for t in tables),checks
if __name__=='__main__':
    totals=[0,0,0,0]
    for ns,L in [(1,1),(2,1),(2,2),(3,1)]:
        for seed in range(20):
            totals=[a+b for a,b in zip(totals,run(seed,ns,L))]
    print('PASS 80 arenas',totals,'original/tensor vertices, local arc entries, checks')
