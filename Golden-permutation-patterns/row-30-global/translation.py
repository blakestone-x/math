"""Admissible many-entry duplicate shadows from order-preserving label shifts."""
from functools import lru_cache
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"row-30-two-deletion"))
from candidates import N,perm
from shadow import BDD, parent_score_table

def chains(q, delta, maximum_fixed=False, minimum=19):
    n=len(q); pos={x:i for i,x in enumerate(q)}
    if maximum_fixed:
        domain=tuple(x for x in q if delta<x<n and ((pos[x]<pos[n])==(pos[x-delta]<pos[n])))
    else:
        domain=tuple(x for x in q if x>delta and (x==n or ((pos[x]<pos[n])==(pos[x-delta]<pos[n-delta]))))
    target_pos=tuple(pos[x-delta] for x in domain)
    # The forbidden conflicts are inversions of image positions.
    idx=tuple(range(len(domain)))
    ln=[1]*len(domain)
    for i in reversed(idx):
        ln[i]=1+max((ln[j] for j in idx[i+1:] if target_pos[j]>target_pos[i]),default=0)
    best=max(ln,default=0)
    def walk(i,previous,left,mask):
        if not left:
            if maximum_fixed or mask&(1<<(n-1)): yield mask&((1<<(n-1))-1)
            return
        for j in idx[i:]:
            if target_pos[j]>previous and ln[j]>=left:
                yield from walk(j+1,target_pos[j],left-1,mask|1<<(domain[j]-1))
    if best>=minimum:
        yield from walk(0,-1,best,0)

def static_swap(q,cap=5):
    n=len(q); pos={x:i for i,x in enumerate(q)}
    events=set()
    for a in range(1,n):
        for b in range(a+1,n+1):
            lo,hi=sorted((pos[a],pos[b]))
            exclude=set(q[lo+1:hi])|set(range(a,b))
            if n in exclude or len(exclude)>cap: continue
            events.add((1<<(b-1) if b<n else 0,sum(1<<(x-1) for x in exclude)))
    return events

def cubes(q, minimum=19, limit=15):
    n=len(q); all_old=(1<<(n-1))-1
    events=static_swap(q)
    templates=set()
    for d in range(1,n):
        for fixed in [False,True]:
            for i,b in enumerate(chains(q,d,fixed,minimum)):
                templates.add(all_old^b)
                if i+1>=limit:break
    templates={x for x in templates if all((x&y)!=y for y in templates if y!=x)}
    return events|{(0,x) for x in templates},templates

def tails(q, minimum=19):
    n=len(q)
    events,templates=cubes(q,minimum)
    diagram=BDD(n-1); root=0
    for ones,zeros in sorted(events,key=lambda e:((e[0]|e[1]).bit_count(),e)):
        root=diagram.add(root,ones,zeros)
    reject=diagram.poly(root)
    from math import comb
    return [comb(n-1,k)-r for k,r in enumerate(reject)],len(events),len(diagram.nodes),sorted(x.bit_count() for x in templates)

if __name__=="__main__":
    cuts=list(map(int,sys.argv[1:])) if len(sys.argv)>1 else list(range(N))
    p_scores=parent_score_table()
    for c in cuts:
        for g in range(N+1):
            h,n,b,t=tails(perm(c,g),19)
            print(c,g,p_scores[c]+sum(h),n,b,t,flush=True)
