from fractions import Fraction as F

def add(*ps):
    return [sum(p[i] for p in ps if i<len(p)) for i in range(max(map(len,ps)))]
def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    return r
def scale(k,p):
    return [k*a for a in p]
def ev(p,x):
    v=0
    for a in reversed(p):
        v=x*v+a
    return v

# c[j]=2 cos(j theta). q = 2-2cos(theta)
q=[0,4,-1]
c=[[2],add([2],scale(-1,q))]
for _ in range(2,8):
    c.append(add(mul(c[-1],c[1]),scale(-1,c[-2])))
g=add(mul(add([1],scale(-1,q)),[2,-1]),[-1])
A={j:add([2],scale(-(-1)**j,c[j])) for j in (2,4,5,6,7)}
B={j:add([1],mul(g,g),scale((-1)**j,mul(g,c[j]))) for j in (1,2,3,4,5)}
C={j:mul(mul(g,g),add([2],c[j])) for j in (1,3)}
U,L,H=F(183,10000),F(144,10000),F(148,10000)

from math import comb
def pos(p,l,r):
    # positive over l<u<=r; allow root at left
    k=len(p)-1
    b=[sum(p[i]*comb(i,j)*l**(i-j)*(r-l)**j for i in range(j,k+1)) for j in range(k+1)]
    v=[sum(b[j]*F(comb(i,j),comb(k,j)) for j in range(i+1)) for i in range(k+1)]
    if min(v)<0 or v[-1]<=0: print('FAIL',p,l,r,v)
    assert min(v)>=0 and v[-1]>0 and (l==0 or v[0]>0)
def chain(ps,l=F(0),r=U):
    for a,b in zip(ps,ps[1:]):
        pos(add(b,scale(-1,a)),l,r)
chain([B[1],A[2],B[3],A[4],B[5],A[6],A[5],B[4],B[2]])
chain([B[5],A[7],A[5]])
chain([A[6],A[7]],F(0),L)
chain([A[7],A[6]],H,U)
chain([A[6],C[3],A[5],B[4],C[1],B[2]],L,H)
for i,u in [(3,U),(4,L)]:
    # Violate i*theta + 2 psi <= pi/2 at u.
    cc=ev(c[i],u)/2
    cp=2*(1-ev(q,u))**2-1
    assert 0<cc<1 and 0<cp<1 and cc*cc+cp*cp<1
    print(i,u,cc,cp)
print('strict spectra verified')
