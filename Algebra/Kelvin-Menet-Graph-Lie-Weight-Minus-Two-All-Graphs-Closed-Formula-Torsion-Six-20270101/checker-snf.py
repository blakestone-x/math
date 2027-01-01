from itertools import combinations, product
from collections import defaultdict,Counter
import random,sys
def direct_matrices(n, E):
    E=set(E);adj=[set() for _ in range(n)]
    for i,j in E:adj[i].add(j);adj[j].add(i)
    edge=lambda i,j: j in adj[i]
    dom=lambda u,v: adj[u]<=adj[v]|{v}
    groups=defaultdict(list);var={}
    def wt(a,b,c,l):
        w=[0]*n
        for x in (a,b,c):w[x]-=1
        w[l]+=1
        return tuple(w)
    for i,j in E:
        for k,l in product(range(n),repeat=2):
            key=wt(i,j,k,l); var[i,j,k,l]=(key,len(groups[key]));groups[key].append((i,j,k,l))
    # Direct CE, not relying on vicinal characterization. Let T_ij v=phi(v,[i,j]).
    rows=defaultdict(list)
    def T(row,i,j,k,l,sgn):
        if edge(i,j):
            if i>j:i,j,sgn=j,i,-sgn
            row.append((var[i,j,k,l],sgn))
    def submit(raw):
        rr=defaultdict(dict)
        for (g,v),a in raw:rr[g][v]=rr[g].get(v,0)+a
        for g,r in rr.items():
            r={v:a for v,a in r.items() if a}
            if r:rows[g].append(r)
    def act(raw,a,b,i,j,u,v,sgn):
        # coeff of oriented (u,v) in rho(T_ab)(e_i ^ e_j)
        if j==v:T(raw,a,b,i,u,sgn)
        if j==u:T(raw,a,b,i,v,-sgn)
        if i==u:T(raw,a,b,j,v,sgn)
        if i==v:T(raw,a,b,j,u,-sgn)
    for i,j,k in combinations(range(n),3):
        for l in range(n):
            row=[]
            T(row,i,j,k,l,1);T(row,j,k,i,l,1);T(row,k,i,j,l,1);submit(row)
    for a,b in E:
        for i,j in combinations(range(n),2):
            # nonedge derivation or edge-edge skew and diagonal
            if edge(i,j) and (i,j)<(a,b):continue
            for u,v in E:
                raw=[];act(raw,a,b,i,j,u,v,1)
                if edge(i,j) and (i,j)!=(a,b):act(raw,i,j,a,b,u,v,1)
                submit(raw)
    return [(len(v),rows[g]) for g,v in groups.items()]
from sympy import Matrix,ZZ
from sympy.matrices.normalforms import smith_normal_form
def main():
    rng=random.Random(20270101);hist=Counter();graphs=0;matrices=0
    for n in range(1,7):
        edges=list(combinations(range(n),2))
        masks=range(1<<len(edges)) if n<=4 else [rng.randrange(1<<len(edges)) for _ in range(32)]
        for mask in masks:
            E=[e for i,e in enumerate(edges) if mask>>i&1]
            for nc,rs in direct_matrices(n,E):
                if not rs:continue
                M=Matrix([[r.get(j,0) for j in range(nc)] for r in rs])
                D=smith_normal_form(M,domain=ZZ)
                for i in range(min(D.rows,D.cols)):
                    d=abs(int(D[i,i]))
                    if d:
                        assert d in (1,2,3,6),(n,E,d,M)
                        hist[d]+=1
                matrices+=1
            graphs+=1
        print("through n",n,"graphs",graphs,"nonempty integer blocks",matrices,"invariant factor counts",dict(sorted(hist.items())),"PASS",flush=True)
if __name__=="__main__":main()
