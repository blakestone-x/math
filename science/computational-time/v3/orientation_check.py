"""Orient comparabilities from induced wedges. Synthetic samples in four dimensions."""
import numpy as np
from collections import deque
rng=np.random.default_rng(20261219)
def sample(n,model):
    if model=='orthant':
        x=rng.random((n,4))
        return np.all(x[None,:,:]>x[:,None,:],axis=2)
    xs=[]
    while sum(len(a) for a in xs)<n:
        x=rng.random((8*n,4))
        x[:,1:]-=.5
        xs.append(x[(x[:,1:]**2).sum(1)<np.minimum(x[:,0],1-x[:,0])**2])
    x=np.vstack(xs)[:n]
    t=x[None,:,0]-x[:,None,0]
    return (t>0)&(t*t>np.sum((x[None,:,1:]-x[:,None,1:])**2,axis=2))
def orient(adj):
    # Use only undirected edges. At any vertex force the sign on all other
    # edges with an incomparable endpoint relative to a known edge.
    n=len(adj);unseen=adj.copy()
    direction=np.zeros_like(adj)
    a,b=next(zip(*np.where(np.triu(adj,1))))
    stack=deque([(a,b)])
    direction[a,b]=1;unseen[a,b]=unseen[b,a]=0
    while stack:
        i,j=stack.popleft()
        for v in np.flatnonzero(unseen[i]&~adj[j]):
            direction[i,v]=1;unseen[i,v]=unseen[v,i]=0;stack.append((i,v))
        for u in np.flatnonzero(unseen[j]&~adj[i]):
            direction[u,j]=1;unseen[u,j]=unseen[j,u]=0;stack.append((u,j))
    return direction,unseen
for model in ('Lorentz','orthant'):
    for n in (64,256,512):
        total=forced=perfect=0
        for trial in range(12):
            truth=sample(n,model)
            adj=truth|truth.T
            out,left=orient(adj)
            assert np.all(~out|truth) or np.all(~out|truth.T)
            assert np.array_equal(out|out.T|left,adj)
            total+=int(truth.sum());forced+=int(out.sum());perfect+=not left.any()
        print(model,n,'trials 12, edges',total,'forced',forced,'fraction',round(forced/total,6),'complete',perfect)
