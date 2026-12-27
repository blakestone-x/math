"""Exact and modular checks for the lattice examples in README.md, Python 3.10+."""
from fractions import Fraction as Q
from itertools import combinations, product

def solve(L, b):
    n=len(b)
    a=[[Q(x) for x in row]+[Q(y)] for row,y in zip(L,b)]
    for i,row in enumerate(a):
        div=row[i]
        assert div>0
        for j in range(i,n+1):
            row[j]/=div
        for k in range(n):
            if k==i or not a[k][i]: continue
            c=a[k][i]
            for j in range(i,n+1):
                a[k][j]-=c*row[j]
    return [row[n] for row in a]

def apply(L,v):
    return [sum(x*y for x,y in zip(row,v)) for row in L]

def modrank(L,p=1000003):
    n=len(L)
    m=[[x.numerator*pow(x.denominator,-1,p)%p for x in row] for row in L]
    v=[1]*n
    W=[]
    for _ in range(n):
        W.append(v)
        v=[x%p for x in apply(m,v)]
    for i in range(n):
        j=next((j for j in range(i,n) if W[j][i]),None)
        if j is None: return False
        W[i],W[j]=W[j],W[i]
        inv=pow(W[i][i],-1,p)
        for k in range(i+1,n):
            c=W[k][i]*inv%p
            for m0 in range(i,n):
                W[k][m0]=(W[k][m0]-c*W[i][m0])%p
    return True

def check_energy(L,u):
    n=len(u)
    x=max(range(n),key=u.__getitem__)
    g=solve(L,[int(i==x) for i in range(n)])
    assert sum(g)==u[x]==max(u)
    # Include every bond, including contacts with the cold terminal.
    b=list(map(sum,L))
    edges=[(i,j,-L[i][j]) for i,j in combinations(range(n),2) if L[i][j]]
    edges.extend((i,n,c) for i,c in enumerate(b) if c)
    u=u+[Q(0)]; g.append(Q(0))
    for t in [Q(0),g[x]/2,*sorted(set(g))]:
        w=[max(0,v-t) for v in g]
        weighted=sum(c*(w[i]+w[j])*(u[i]-u[j])**2/2 for i,j,c in edges)
        assert weighted<=u[x]*sum(w)
        assert sum(c*(min(g[i],t)-min(g[j],t))**2 for i,j,c in edges)<=t

def instance(n,d,shift):
    E=[(1,0,0),(0,1,0),(0,0,1)]
    add=lambda a,b,c=1:tuple(x+c*y for x,y in zip(a,b))
    B=[add(E[i],E[(i+1)%3]) for i in range(3)]
    D=[add(E[i],E[(i+1)%3],-1) for i in range(3)]
    points=E+B+D+[(0,0,0)]+[add(B[0],E[0],j) for j in range(1,n-10)]+[add(B[1],E[1])]
    assert len(set(points))==len(points)==n
    L=[[Q(0)]*n for i in points]
    for i,j in combinations(range(n),2):
        if sum(abs(x-y) for x,y in zip(points[i],points[j]))==1:
            L[i][j]=L[j][i]=Q(-1)
    degree=[int(-sum(row)) for row in L]
    assert degree==[4,4,4,3,3,2,1,1,1,3]+[2]*(n-12)+[1,1]
    for i in range(n):
        L[i][i]=6+shift[i]
    for i in range(3):
        j=3+(i-1)%3
        assert L[i][j]==-1
        L[i][j]-=d; L[j][i]-=d
        L[i][i]+=d;L[j][j]+=d
    C=[row[:] for row in L]
    for i in range(3):
        for j in [3+i,3+(i-1)%3]:
            C[i][j]=C[j][i]= -2-d-L[i][j]
    assert list(map(sum,L))==list(map(sum,C))
    X=solve(L,[1]*n);Y=solve(C,[1]*n)
    assert max(X)==X[1] and max(Y)==Y[1]
    assert max(X)-max(Y)==d*(X[3]-X[4])/(6+d-Q(1,6))
    assert max(X)/max(Y)-1>=d/2592
    # Compare all scalar moments needed to determine both n-pole resolvents.
    v=w=[Q(1)]*n
    for _ in range(2*n):
        assert sum(v)==sum(w)
        v=apply(L,v); w=apply(C,w)
    check_energy(L,X); check_energy(C,Y)
    return L,C,max(X)/max(Y)-1

def check_routing():
    # Two degree-four sites with six private endpoints. One intersite
    # connection uses opposite long stubs, and every slot is exercised.
    edges=[(1,2,2,3),(1,3,0,0),(1,4,1,0),(1,5,3,0),
           (2,6,0,0),(2,7,1,0),(2,8,2,0)]
    P=8
    length=1000*P
    def site(i): return (100*i,0,0)
    def stub(i,k):
        x,y=[(4,0),(-4,0),(8,4),(-8,-4)][k]
        return [site(i),(100*i,y,0),(100*i+x,y,0)]
    seen={site(i) for i in range(1,P+1)}
    for e,(a,b,k,l) in enumerate(edges,1):
        left,right=stub(a,k),stub(b,l)
        x,y,_=left[-1]
        X,Y,_=right[-1]
        z=4*e
        s=abs(x-100*a)+abs(y)+abs(X-100*b)+abs(Y)
        high=(length-s-8*e+y+Y-abs(x-X))//2
        assert high>4
        points=left+[(x,y,z),(x,high,z),(X,high,z),(X,Y,z)]+right[::-1]
        steps=0
        for u,v in zip(points,points[1:]):
            d=tuple((x>y)-(x<y) for x,y in zip(v,u))
            assert sum(map(abs,d))<=1
            while u!=v:
                u=tuple(x+y for x,y in zip(u,d))
                steps+=1
                if steps<length:
                    assert u not in seen
                    seen.add(u)
        assert steps==length
    print('Routing check passed for seven paths of 8000 unit steps each.')


def main():
    assert all(1000003%j for j in range(2,1001))
    check_routing()
    count=0
    for n,denom in product([13,14,17,27],[100,1000,10000]):
        d=Q(1,denom)
        L,C,base=instance(n,d,[Q(0)]*n)
        changes=[Q(0) if i in (0,1,2,6,7,8) else d*(i+1)/(100000*n) for i in range(n)]
        L,C,gap=instance(n,d,changes)
        assert gap>=base/2 and modrank(L) and modrank(C)
        print(f'n={n:2}, d=1/{denom}, perturbed relative gap={float(gap):.8g}, full rank mod 1000003')
        count+=2
    print(count,'lattice pairs passed exact moment and level-energy checks.')
if __name__=='__main__':
    if not __debug__: raise RuntimeError('Run with assertions enabled.')
    main()
