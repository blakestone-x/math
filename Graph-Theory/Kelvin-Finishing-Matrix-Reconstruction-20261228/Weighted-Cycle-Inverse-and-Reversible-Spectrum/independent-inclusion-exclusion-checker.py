from fractions import Fraction as F
from itertools import combinations
from random import Random

def solve(A,b):
    A=[list(map(F,row))+[F(x)] for row,x in zip(A,b)]
    n=len(A)
    for j in range(n):
        i=next(i for i in range(j,n) if A[i][j])
        A[i],A[j]=A[j],A[i]
        v=A[j][j]; A[j]=[x/v for x in A[j]]
        for i in range(n):
            if i!=j and A[i][j]:
                v=A[i][j]; A[i]=[a-v*c for a,c in zip(A[i],A[j])]
    return [row[-1] for row in A]
syscount=0
def hit(K,ones,zeros):
    global syscount
    n=len(K); U=[i for i in range(n) if i not in ones|zeros]
    h=[F(i in ones) for i in range(n)]
    if U:
        A=[[F(i==j)-K[i][j] for j in U] for i in U]
        b=[sum(K[i][j] for j in ones) for i in U]
        for i,v in zip(U,solve(A,b)): h[i]=v
        syscount+=1
    return h
def finishing(K):
    n=len(K); P=[[F(0)]*n for _ in range(n)]
    # Inclusion-exclusion of vertices not visited before target y.
    for y in range(n):
        B=[i for i in range(n) if i!=y]
        for k in range(n):
            for S in combinations(B,k):
                S=set(S); h=hit(K,{y},S)
                for x in B: P[x][y]+=(-1)**k*h[x]
    assert all(sum(row)==1 for row in P)
    return P
def inverse(P):
    n=len(P)
    col=next((y for y in range(n) if len({P[x][y] for x in range(n) if x!=y})>1),None)
    if col is None:return None
    y=col; path=sorted((x for x in range(n) if x!=y),key=lambda x:P[x][y])
    A,B=P[path[0]][y],P[path[-1]][y]
    K=[[F(0)]*n for _ in range(n)]
    for i in range(1,n-2):
        a,x,c=path[i-1:i+2]; K[x][c]=(P[x][y]-P[a][y])/(P[c][y]-P[a][y]);K[x][a]=1-K[x][c]
    a,b=path[0],path[-1]
    H=lambda x:A+(1-A)*(P[x][y]-A)/(B-A)
    J=lambda x:B+(1-B)*(B-P[x][y])/(B-A)
    K[a][path[1]]=A/H(path[1]);K[a][y]=1-K[a][path[1]]
    K[b][path[-2]]=B/J(path[-2]);K[b][y]=1-K[b][path[-2]]
    # Use recovered rows and specified Dirichlet values at y and next vertex.
    w=path[1]; U=list(reversed(path[2:]))
    if b==w: h_b=F(1)
    else:
        hs=solve([[F(i==j)-K[i][j] for j in U] for i in U],[K[i][w]+K[i][y]*P[y][a] for i in U])
        h_b=hs[U.index(b)]
    K[y][b]=P[y][a]/h_b;K[y][a]=1-K[y][b]
    return K
def connected(edges,n,deleted):
    V=set(range(n))-set(deleted)
    if len(V)<=1:return True
    S={min(V)}
    while True:
        T=S|{j for i,j in edges if i in S and j in V}|{i for i,j in edges if j in S and i in V}
        if T==S:return T==V
        S=T
def check_lap(edges,K,P,weights):
    n=len(K);pi=[sum(weights.get(tuple(sorted((i,j))),0) for j in range(n) if j!=i) for i in range(n)]
    L=[[pi[i]*(P[i][j]-sum(K[i][a]*P[a][j] for a in range(n))) for j in range(n)] for i in range(n)]
    assert all(sum(row)==0 for row in L)
    B=[i for i in range(n) if connected(edges,n,{i})]
    for i,j in combinations(range(n),2):
        assert L[i][j]==L[j][i]
        assert (L[i][j]>0)==(i in B and j in B and connected(edges,n,{i,j}))
        assert L[i][j]>=0
    return n*(n-1)//2
rng=Random(173)
cases=entries=spectral=uniform=0
for n in range(3,7):
    for typ in range(4):
        perm=list(range(n));rng.shuffle(perm)
        K=[[F(0)]*n for _ in range(n)]
        p=([F(1,2)]*n if typ==0 else [F(2,3)]*n if typ==1 else [F(rng.randint(1,10),11) for _ in range(n)])
        for i,v in enumerate(perm):
            K[v][perm[(i+1)%n]]=p[i];K[v][perm[i-1]]=1-p[i]
        P=finishing(K); Ki=inverse(P);cases+=1
        if Ki is None:assert typ==0;uniform+=1
        else:assert Ki==K;entries+=n*n
# independent reversible fixtures across tree, unicyclic, complete, sparse graphs
for n in range(3,7):
    for typ in range(4):
        if typ==0: edges={(i,i+1) for i in range(n-1)}
        elif typ==1: edges={(0,i) for i in range(1,n)}
        elif typ==2: edges=set(combinations(range(n),2))
        else: edges={(i,i+1) for i in range(n-1)}|{(0,n-2),(1,n-1)}
        weights={e:rng.randint(1,19) for e in edges}
        K=[[F(weights.get(tuple(sorted((i,j))),0)) if i!=j else F(0) for j in range(n)] for i in range(n)]
        K=[[x/sum(row) for x in row] for row in K]
        P=finishing(K);spectral+=check_lap(edges,K,P,weights)
print(dict(cycles=cases,uniform=uniform,transition_entries=entries,reversible_fixtures=16,laplacian_pair_checks=spectral,linear_systems=syscount))
