import itertools
import numpy as np
def graph(name,d):
    z=(0,)*d
    if name.startswith("path"):
        k=int(name[4:]); es=[(tuple([i]+[0]*(d-1)),tuple([i+1]+[0]*(d-1))) for i in range(k)]
    elif name.startswith("box"):
        r=int(name[3:]); vs=list(itertools.product(range(r),repeat=d))
        vset=set(vs); es=[]
        for x in vs:
            for i in range(d):
                y=list(x); y[i]+=1; y=tuple(y)
                if y in vset: es.append((x,y))
    else: raise ValueError
    return es
def diag(name,d,beta):
    es=graph(name,d); vs=sorted(set(x for e in es for x in e)); vi={x:i for i,x in enumerate(vs)}
    n=len(vs); k=len(es)
    adj=np.zeros((n,n))
    for x,y in es: adj[vi[x],vi[y]]=adj[vi[y],vi[x]]=1
    D=adj.sum(1); b=2*d-D; B=int(b.sum()); m=beta*D+b
    # A-K: killed continuous generator with rate-beta jump embedding.
    K=beta**2*adj/m[:,None]; K-=np.diag(K.sum(1))
    A=np.diag(beta*b/m); N=np.linalg.solve(A-K,np.eye(n))
    # Expected holding and exit-origin marginal (each oriented edge of
    # a given origin is equiprobable conditional on the origin).
    hold=N.sum(1); marks=N@A
    idealh=2*k/B; idealmark=b/B
    errh=np.max(np.abs(hold/idealh-1)); errmark=np.max(np.abs(marks-idealmark).sum(1))/2
    assert np.max(np.abs(marks.sum(1)-1))<1e-7
    return k,errh,errmark
for d,name in [(2,"path1"),(2,"path8"),(2,"path24"),(2,"box4"),(3,"box3")]:
    print(f"d={d}, graph={name}")
    old=None
    for beta in [1e2,1e3,1e4,1e5]:
        k,h,mark=diag(name,d,beta)
        print(f"  k={k:2} beta={beta:7.0f} max rel mean error={h:.8g} max mark TV={mark:.8g}")
        if old is not None: assert h<=old[0]+1e-8 and mark<=old[1]+1e-8
        old=h,mark
print("PASS finite graph killed-generator diagnostic; no simulation or proof of shape.")
