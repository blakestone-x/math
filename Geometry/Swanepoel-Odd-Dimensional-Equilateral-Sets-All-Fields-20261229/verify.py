"""Construct actual equilateral sets over five odd prime fields.
Finite-field corroboration only; see paper for arbitrary-field proof.
"""
from itertools import combinations
def eye(n): return [[int(i==j) for j in range(n)] for i in range(n)]
def tr(A): return list(map(list,zip(*A)))
def mm(A,B,p):
    return [[sum(x*y for x,y in zip(row,col))%p for col in zip(*B)] for row in A]
def inv(A,p):
    n=len(A); M=[r[:] + t for r,t in zip(A,eye(n))]
    for i in range(n):
        j=next(j for j in range(i,n) if M[j][i]%p)
        M[i],M[j]=M[j],M[i]
        r=pow(M[i][i],-1,p); M[i]=[(x*r)%p for x in M[i]]
        for j in range(n):
            if j!=i:
                a=M[j][i]
                M[j]=[(x-a*y)%p for x,y in zip(M[j],M[i])]
    return [r[n:] for r in M]
def congruence_to_identity(G,p):
    n=len(G); B=eye(n)
    def gram():return mm(mm(tr(B),G,p),B,p)
    A=gram()
    def add(i,j,c):
        # basis i <- i+c*basis j
        for row in B:row[i]=(row[i]+c*row[j])%p
    for i in range(n):
        A=gram()
        if not A[i][i]:
            options=[j for j in range(i,n) if A[j][j]]
            if options:j=options[0]
            else:
                j,k=next((j,k) for j in range(i,n) for k in range(j+1,n) if A[j][k])
                add(j,k,1)
            for row in B:row[i],row[j]=row[j],row[i]
        A=gram();assert A[i][i]
        for j in range(i+1,n):
            add(j,i,-A[i][j]*pow(A[i][i],-1,p))
        A=gram()
        assert all(A[i][j]==A[j][i]==0 for j in range(n) if j!=i)
    nu=next(a for a in range(1,p) if all(x*x%p!=a for x in range(p)))
    A=gram(); nonsq=[]
    for i in range(n):
        choices=[x for x in range(1,p) if (x*x*A[i][i])%p==1]
        if not choices:
            choices=[x for x in range(1,p) if (x*x*A[i][i])%p==nu]
            nonsq.append(i)
        for row in B:row[i]=row[i]*choices[0]%p
    assert len(nonsq)%2==0
    a,b=next((a,b) for a in range(p) for b in range(p) if nu*(a*a+b*b)%p==1)
    for i,j in zip(nonsq[::2],nonsq[1::2]):
        for row in B:
            u,v=row[i],row[j]
            row[i]=(a*u+b*v)%p;row[j]=(-b*u+a*v)%p
    assert gram()==eye(n)
    return B

def construct(p,d,ell):
    c=ell*pow(2,-1,p)%p
    degenerate=d%p==0
    r=d-2 if degenerate else d-1
    G=[[0]*d for _ in range(d)]
    for i in range(r):
        for j in range(r):G[i][j]=c*(1+int(i==j))%p
    if not degenerate:G[r][r]=d%p
    else:
        G[r][r],G[r+1][r+1]=((1,-c%p) if d%4==1 else (-1%p,c))
    B=congruence_to_identity(G,p)
    A=inv(B,p)
    assert inv(A,p)==B
    assert mm(tr(A),A,p)==G
    verts=[[0]*d]+[[row[i] for row in A] for i in range(r)]
    if degenerate:verts.append([(-sum(v[i] for v in verts))%p for i in range(d)])
    assert len(verts)==d and len(set(map(tuple,verts)))==d
    for v,w in combinations(verts,2):
        assert sum((a-b)**2 for a,b in zip(v,w))%p==ell
    return degenerate

total=deg=0
for p in [3,5,7,11,13]:
    count=div=0
    for d in range(3,16,2):
        for ell in range(1,p):
            div+=construct(p,d,ell);count+=1
    total+=count;deg+=div
    print(f'p={p} cases={count} p_divides_d={div} PASS')
print(f'TOTAL={total} degenerate={deg} nonsingular={total-deg} PASS')
