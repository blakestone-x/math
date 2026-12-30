from itertools import product
def add(A,B,p,beta=1):
    C=A.copy()
    for ij,v in B.items():
        C[ij]=(C.get(ij,0)+beta*v)%p
        if not C[ij]:del C[ij]
    return C
def scale(A,c,p): return {ij:v*c%p for ij,v in A.items() if v*c%p}
def mul(A,B,p,r,mode):
    C={}
    for (i,j),a in A.items():
        for (k,l),b in B.items():
            if j!=k:continue
            if mode=='Q' and l-i>=r:continue
            if mode=='S' and j-i<r and l-k<r and l-i>=r:continue
            if mode=='S' and j-i>=r and l-k>=r:continue
            ij=(i,l);C[ij]=(C.get(ij,0)+a*b)%p
    return {ij:v for ij,v in C.items() if v}
def br(A,B,p,r,mode):return add(mul(A,B,p,r,mode),mul(B,A,p,r,mode),p,-1)
def indicator(X,Y,a,p,r,mode):
    Z=Y
    for _ in range(p-1):Z=add(br(X,Z,p,r,mode),Z,p,-a)
    return add(Y,Z,p,-1)
def run(p,r,mode):
    d=2*r-1
    vertices=list(range(d)) if mode=='A' else ([0]+list(range(r,d)) if mode=='S' else list(range(r)))
    edges=[{(i,j):1} for i,j in zip(vertices,vertices[1:])]
    T=list(product(range(p),repeat=len(edges))); count=0
    for delta in T:
        vals=[0]*d
        for j,x in zip(vertices[1:],delta):vals[j]=(vals[vertices[vertices.index(j)-1]]-x)%p
        X={(i,i):v for i,v in enumerate(vals) if v}
        for target in T:
            Z=[indicator(X,Y,a,p,r,mode) for Y,a in zip(edges,target)]
            ans=Z[0]
            for nextZ in Z[1:]:ans=br(ans,nextZ,p,r,mode)
            assert ans==({(vertices[0],vertices[-1]):1} if target==delta else {}),(p,r,mode,target,delta,ans)
            # Independently check shifting all diagonal entries does not change any bracket output.
            Xs=add(X,{(i,i):1 for i in range(d)},p)
            assert all(indicator(Xs,Y,a,p,r,mode)==z for Y,a,z in zip(edges,target,Z))
            count+=1
    return count
total=0
for p,r in [(2,2),(2,3),(2,4),(3,2),(3,3)]:
    for mode in ('A','Q','S'):
        v=run(p,r,mode);total+=v;print(p,r,mode,v)
print('PASS',total,'indicator tensor evaluations and shifted repeats')
