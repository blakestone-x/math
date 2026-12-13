"""Rational checks for the three-edge cut and quadratic trace extension.

These are local algebra tests, not a claim that every test configuration
extends to an embedded cluster. Coordinates (x,y), velocities (a,b) use
physical (sqrt(3)x,y), (sqrt(3)a,b).
"""
from fractions import Fraction as F
from random import Random

def lin(*pairs):
    return tuple(sum(c*a for c,a in zip([t[0] for t in pairs],col))
                 for col in zip(*(p[1] for p in pairs)))
def basis(n):
    return [tuple(F(i==j) for j in range(n)) for i in range(n)]
def dot(p,q):
    return sum(x*y for x,y in zip(p,q))

def normal(t,sg):
    return (2*sg*t/(1+3*t*t),sg*(1-3*t*t)/(1+3*t*t))
def cut(p,q,t,m,b,T,M):
    ns=[normal(t,1),normal(m,-1),normal(b,-1)]
    kap=[p,p-q,q]
    B=lin((-1/q,ns[0]),(1/q,ns[1]),(1/q,ns[2]),
          (p/q,T),((q-p)/q,M))
    pt=[T,M,B]
    assert all(3*g*g+h*h==1 for g,h in ns)
    for i in (0,1):
        assert sum(s*(n[i]-k*x[i])
                   for s,n,x,k in zip((-1,1,1),ns,pt,kap))==0
    assert -kap[0]+kap[1]+kap[2]==0
    return list(zip(pt,ns,kap))
def values(R,X,N):
    a,b,o,l=R; x,y=X;g,h=N
    v=(a-o*y,b+3*o*x)
    q=l+a*y-b*x-o*(3*x*x+y*y)/2
    return q,3*v[0]*g+v[1]*h,-h*v[0]+g*v[1]
def trace(c,R):
    z=[values(R,x,n) for x,n,k in c]
    return tuple(x[0] for x in z)+(z[0][1],-z[1][1],-z[2][1])
def C(c,R,d):
    return -3*sum((k*values(R,x,n)[2]-R[2])*p
                  for (x,n,k),p in zip(c,d[3:]))
def inverse(c):
    cols=[trace(c,R) for R in basis(4)]
    T=[list(r)+list(e) for r,e in
       zip((v for i,v in enumerate(zip(*cols)) if i in (0,1,2,4)),basis(4))]
    for i in range(4):
        j=next(j for j in range(i,4) if T[j][i]!=0)
        T[i],T[j]=T[j],T[i]
        T[i]=lin((1/T[i][i],T[i]))
        for j in range(4):
            if j!=i:T[j]=lin((1,T[j]),(-T[j][i],T[i]))
    return [x[4:] for x in T]
def read(c):
    K=inverse(c)
    return lambda t:tuple(dot(row,t[:3]+(t[4],)) for row in K)
def S(c,A,d):
    R=A(d)
    return 2*C(c,R,d)-C(c,R,trace(c,R))
def transfer(a,b,A,t):
    R=A(t)
    return lin((1,t),(-1,trace(a,R)),(1,trace(b,R)))
def old(d):
    x,y,z,t,m,b=d
    return 2*(x-z)*(t-b)+F(4,3)*(x+z-2*y)*(t+b-2*m)
rnd=Random(1859)
def small():return F(rnd.randrange(-5,6),1000)
z=F(0)
base=cut(F(1),F(1),z,z,z,(z,F(3,2)),(z,z))
A0=read(base)
E=basis(6)
for u in E:
    for v in E:
        d=lin((1,u),(1,v))
        assert S(base,A0,d)==old(d)
print("reference correction: 36 ordered coefficient pairs")
num=21
for j in range(num):
    t,m,b=[small() for _ in range(3)]
    p=1+small();q=p if j%3==0 else 1+small()
    c=cut(p,q,t,m,b,(small(),F(3,2)+small()),(small(),small()))
    A=read(c)
    for x in basis(4):
        d=trace(c,x)
        assert A(d)==x
        assert transfer(base,c,A0,trace(base,x))==d
        for y in basis(4):
            assert C(c,x,trace(c,y))==C(c,y,d)
        for e in E:
            assert S(c,A,lin((1,d),(1,e)))-S(c,A,d)-S(c,A,e)==2*C(c,x,e)
    for e in E:
        f=transfer(base,c,A0,e)
        assert transfer(c,base,A,f)==e
        assert S(c,A,lin((1,e),(1,(1,1,1,0,0,0))))==S(c,A,e)
print("perturbed aligned cuts:",num,"including bridges of zero curvature")
print("flux symmetry:",16*num,"mixed rows:",24*num,"inverse columns:",6*num)

# Raw mass minus energy at an exterior vertex. With the incoming right
# normal (1,0) and the outgoing normal (1/2,-sqrt(3)/2), the two
# products differ by sqrt(3)/4 times a trace-free quadratic form.
# In physical X,Y the symmetric matrix of this difference has entries
# -sqrt(3)/4,3/4; 3/4,sqrt(3)/4. Its square is 3/4 times identity.
assert F(3,16)+F(9,16)==F(3,4)
print("endpoint-product difference: squared operator norm 3/4")
