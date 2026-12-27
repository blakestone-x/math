"""Exact sparse heat-network pairs using only standard-library Python 3.10+.

Run python3 finite.py to verify all examples. Cases use 3q+5 sites.
All response identities and temperatures are rational. A nonzero reduction
of the controllability determinant modulo a prime proves full real rank.
"""
from fractions import Fraction as F
import json
from collections import Counter

def require(ok, why):
    if not ok:
        raise ValueError(why)

def uvals(q):
    u = [0, 1]
    while len(u) <= q:
        u.append(5*u[-1]-u[-2])
    return u

def expected(q):
    U = uvals(q)
    d = F(8, 5)
    x = d*F(2*U[q-1]-1, U[q-1]-U[q-2]-1)
    B = [F(3, 2)+x] + [
        F(3, 2)+(U[q-j]*(x-d)+U[j-1]*x)/U[q-1] for j in range(1,q)]
    I = 3-F(2, 3)*(2*B[1]-B[0]-B[2])
    a = F(46, 5)/(B[0]+F(1, 10))
    b = (2*I+1)/B[1]
    return B,a,b

def matrix(d, v=0):
    return [[F(v)]*d for _ in range(d)]

def build(q,hot):
    B,a,b = expected(q)
    n = 3*q+5
    edge = {}
    ground = [F(0)]*n
    def link(i,j,c):
        pair=tuple(sorted((i,j)))
        require(i!=j and pair not in edge,'simple graph')
        edge[pair] = F(c)
    # Site order: A, leaves, B, four sites on B0 path, one site on B1 path.
    for i in range(q):
        link(i,i+q,2)
        link(i,2*q+i,2 if hot else 1)
        link(i,2*q+(i+1)%q,1 if hot else 2)
        if i>=2:
            ground[2*q+i]=F(2)
    link(2*q,3*q,2)
    for j in range(3):
        link(3*q+j,3*q+j+1,a)
    ground[3*q+3]=a
    link(2*q+1,3*q+4,b)
    ground[3*q+4]=b
    degree = Counter(i for ij in edge for i in ij)
    require(max(degree[i]+int(ground[i]>0) for i in range(n))<=3,'degree')
    require(all(1<=x<=2 for x in [*edge.values(),*filter(bool,ground)]),'range')
    graph = [set() for _ in range(n)]
    L=matrix(n)
    for (i,j),c in edge.items():
        L[i][j]=L[j][i]=-c
        L[i][i]+=c
        L[j][j]+=c
        graph[i].add(j)
        graph[j].add(i)
    component={0}
    stack=[0]
    while stack:
        i=stack.pop()
        for j in graph[i]-component:
            component.add(j)
            stack.append(j)
    require(len(component)==n,'internal graph connected')
    for i,c in enumerate(ground):
        L[i][i]+=c
    return L,edge,ground

def solve(A,b):
    n=len(b)
    a=[row[:] + [F(v)] for row,v in zip(A,b)]
    for i in range(n):
        if not a[i][i]:
            j=next(j for j in range(i+1,n) if a[j][i])
            a[i],a[j]=a[j],a[i]
        w=a[i][i]
        a[i]=[v/w for v in a[i]]
        for j in range(n):
            if j!=i and a[j][i]:
                a[j]=[v-a[j][i]*y for v,y in zip(a[j],a[i])]
    return [row[-1] for row in a]

def cyclic(L, prime):
    p=prime
    require(p>1 and all(p%i for i in range(2,int(p**.5)+1)), 'prime')
    if any(x.denominator%p==0 for row in L for x in row):
        return 0
    n=len(L)
    A=[[x.numerator*pow(x.denominator,-1,p)%p for x in row] for row in L]
    v=[1]*n
    Kry=[]
    for _ in range(n):
        Kry.append(v)
        v=[sum(x*y for x,y in zip(v,row))%p for row in A]
    det=1
    for i in range(n):
        j=next((j for j in range(i,n) if Kry[j][i]),None)
        if j is None: return 0
        if i!=j:
            Kry[i],Kry[j]=Kry[j],Kry[i]
            det=-det
        pivot=Kry[i][i]
        det=det*pivot%p
        for j in range(i+1,n):
            coefficient=Kry[j][i]*pow(pivot,-1,p)%p
            Kry[j]=[(x-coefficient*y)%p for x,y in zip(Kry[j],Kry[i])]
    return det

def transpose(A):
    return [list(c) for c in zip(*A)]

def mm(A,B):
    Bt=transpose(B)
    return [[sum(x*y for x,y in zip(row,col) if x and y) for col in Bt] for row in A]

def identity(n):
    return [[F(i==j) for i in range(n)] for j in range(n)]

def transform(q):
    P=matrix(q)
    V=matrix(q)
    for i in range(q):
        P[i][i]=V[i][(i+1)%q]=F(2)
        V[i][i]=P[i][(i+1)%q]=F(1)
    R=[solve(transpose(P),r) for r in V]
    require(mm(R,P)==V and mm(R,transpose(R))==identity(q), 'letter rotation')
    Q=identity(3*q+5)
    for s in (0,q):
        for i,row in enumerate(R):
            Q[s+i][s:s+q]=row
    return Q

def check(q):
    H,eh,bh=build(q,True)
    C,ec,bc=build(q,False)
    n=len(H)
    require(eh.keys()==ec.keys() and bh==bc, 'common wiring')
    Q=transform(q)
    require(mm(Q,H)==mm(C,Q), 'exact conjugacy')
    require(all(sum(row)==1 for row in Q),'ones')
    require(mm(Q,[[x] for x in bh])==[[x] for x in bh], 'port vector')
    hot,cool=[solve(L,[1]*n) for L in (H,C)]
    B,a,b=expected(q)
    require(hot[2*q:]==cool[2*q:] and hot[2*q:3*q]==B, 'common temperatures')
    require(B[0]-B[1]==F(8,5) and B[0]-B[-1]==F(16,5), 'slopes')
    require(max(cool)==B[0]+F(1,10) and max(hot)==max(cool)+F(8,15), 'peaks')
    U=uvals(q)
    bound=1+F(U[q-1]-U[q-2]-1,3*(3*U[q-1]-U[q-2]-2))
    require(max(hot)/max(cool)==bound,'sharpness')
    p=1000003
    dc,dh=cyclic(C,p),cyclic(H,p)
    require(dc and dh,'full visibility')
    return dict(q=q,n=n,hot_peak=str(max(hot)),cool_peak=str(max(cool)),
        ratio=str(bound), ratio_decimal=float(bound), a=str(a), b=str(b),prime=p,
        determinants_mod_prime=[dh,dc],hot_peak_sites=[i for i,x in enumerate(hot) if x==max(hot)],
        cool_peak_sites=[i for i,x in enumerate(cool) if x==max(cool)])

if __name__=='__main__':
    for q in range(3,12):
        print(json.dumps(check(q)))
