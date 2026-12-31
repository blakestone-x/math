"""Exact independent checks of the rational construction; not the proof."""
from fractions import Fraction as F
from math import prod
def multiply(a,b):
    ans=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): ans[i+j]+=x*y
    return ans
def evaluate(p,t):
    y=F(0)
    for x in p[::-1]: y=y*t+x
    return y
nodes_checked=relations=rouche=0
for d in range(3,17):
    n=2*d
    u=[F(0)]+[s*F(1,j) for j in range(1,d+1) for s in (1,-1)]
    delta=F(1,4*d*(d-1))
    eps=min(F(1,2),delta*(3*delta)**(n-1)/F(10*d)*(4*delta)**(2*n)/F(4*d*n*3**n))
    assert min(abs(x-y) for i,x in enumerate(u) for y in u[i+1:])>=4*delta
    beta=[1/prod(x-y for k,y in enumerate(u) if k!=i) for i,x in enumerate(u)]
    c=[eps]+[F(1) if abs(x)==1 else F(1,4*d) for x in u[1:]]
    q=[F(0)]*(n+1)
    for i,x in enumerate(u):
        L=[F(1)]
        for k,y in enumerate(u):
            if k!=i: L=multiply(L,[-y,F(1)])
        coeff=eps*beta[i]*beta[i]/(beta[0]*c[i])
        q=[a+coeff*b for a,b in zip(q,L)]
    assert q[0]==1 and all(q[k]==0 for k in range(1,n+1,2))
    for i,x in enumerate(u):
        assert evaluate(q,x)==eps*beta[i]/(beta[0]*c[i])
        nodes_checked+=1
    for k in range(n):
        assert sum(c[i]*evaluate(q,x)*x**k for i,x in enumerate(u))==0
        relations+=1
    assert eps*n*4*d*3**n/(4*delta)**(2*n)<=delta*(3*delta)**(n-1)/(10*d)
    rouche+=1
print(f"PASS degrees d=3..16: {nodes_checked} interpolation nodes, {relations} exact apolar relations, {rouche} rational Rouche bounds.")
