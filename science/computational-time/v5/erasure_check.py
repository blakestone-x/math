"""Exact rank checks for every isomorphism type of seven erased pairs on 12 sites."""
import itertools as it
from functools import lru_cache
from collections import defaultdict
import numpy as np
from gravity_check import kernel, eta

N=12
PAIRS=list(it.combinations(range(N),2))
P=1000003

@lru_cache(None)
def component(edges):
    adj=defaultdict(set)
    for i,j in edges:
        adj[i].add(j)
        adj[j].add(i)
    keys=defaultdict(list)
    for v in adj:
        keys[len(adj[v]),tuple(sorted(len(adj[u]) for u in adj[v]))].append(v)
    groups=[list(it.permutations(keys[k])) for k in sorted(keys)]
    # Every permutation within each invariant class, then lexicographic minimum.
    return len(adj),min(tuple((i,j) for i,j in it.combinations(range(len(order)),2)
                              if order[j] in adj[order[i]])
                        for parts in it.product(*groups)
                        for order in [sum(parts,())])

def normal(E):
    adj=[set() for _ in range(N)]
    for i,j in E:
        adj[i].add(j)
        adj[j].add(i)
    seen=set()
    parts=[]
    for i in range(N):
        if i in seen or not adj[i]:
            continue
        todo=[i]
        vs={i}
        while todo:
            for j in adj[todo.pop()]:
                if j not in vs:
                    vs.add(j)
                    todo.append(j)
        seen.update(vs)
        order=sorted(vs)
        es=tuple((a,b) for a,b in it.combinations(range(len(vs)),2)
                 if order[b] in adj[order[a]])
        parts.append(component(es))
    out=[]
    offset=0
    for size,edges in sorted(parts):
        out.extend((offset+i,offset+j) for i,j in edges)
        offset+=size
    return tuple(sorted(out))

def modular_rank(A):
    a=A.copy()%P
    i=0
    for j in range(a.shape[1]):
        nz=np.flatnonzero(a[i:,j])
        if nz.size==0:
            continue
        a[[i,i+nz[0]]]=a[[i+nz[0],i]]
        a[i]=(a[i]*pow(int(a[i,j]),-1,P))%P
        a[i+1:]=(a[i+1:]-a[i+1:,j,None]*a[i])%P
        i+=1
    return i

def response(V,clock):
    R=kernel(V,clock)
    rows=[]
    for i,j in PAIRS:
        X=np.zeros((N,4),dtype=np.int64)
        X[i]=2*eta@(V[j]-V[i])
        X[j]=-X[i]
        rows.append(np.r_[X.ravel(),R[i,j]])
    return np.array(rows,dtype=np.int64)

if __name__=='__main__':
    assert all(P%j for j in range(2,1001))
    states={()}
    for k in range(1,8):
        states={normal(E+(pair,)) for E in states for pair in PAIRS if pair not in E}
        print('Erased pairs',k,'unlabelled types',len(states),flush=True)
    assert len(states)==175
    # Polynomial witnesses need not themselves be chronologically ordered.
    V=np.array([[0,0,0,0],[8,-3,4,7],[19,5,-8,-6],[31,4,-3,13],
                [38,-9,-13,2],[47,7,-2,11],[64,-10,-8,-1],[71,3,-4,6],
                [77,-3,8,12],[87,1,-6,11],[99,-7,-4,-9],[113,-4,10,-2]],dtype=np.int64)
    for clock in (True,False):
        M=response(V,clock)
        failed=0
        for E in sorted(states):
            idx=[j for j,edge in enumerate(PAIRS) if edge not in E]
            rank=modular_rank(M[idx])
            if rank!=58:
                print('failed',clock,rank,E)
                failed+=1
        print('clock' if clock else 'volume','full rank',len(states)-failed,'of',len(states))
        assert failed==0
