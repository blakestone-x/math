"""Supercritical Hopf in two thermal probes. Python 3 with assertions.
Uses only integer interval arithmetic and the standard library.
"""
from itertools import combinations, permutations
from math import isqrt, prod
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-19-nine-poles'))
from exact import C,Q,S,pi,mat,solve
if not __debug__: raise RuntimeError('Enable assertions')
c=pi*pi/3
def F(x):
    # |x|<20. Taylor through degree 60 on [-1,1], raised to power 32.
    assert x.p==x.q==0 and x.norm()<20
    v=C(1)
    for j in range(60,0,-1):
        v=1+x*v/(32*j)
    v=v.pad(Q(1,10**75),False)
    for _ in range(5):
        v=v*v
    return 1/(1+v)
def check(name,x,left,right):
    assert x.p==x.q==0
    # Display outward on a decimal grid.
    k=10**16
    a=x.l*k//S; b=-(-x.h*k//S)
    print(name,a,b,'times 10^-16')
    assert x.l>Q(left)*S and x.h<Q(right)*S
def sign(x):
    assert x.p==x.q==0 and x.l*x.h>0
    return 1 if x.l>0 else -1

R=range(4)
edges=[(C(13),1),(C(Q('-8.8')),94)]
def r(i,x):return x-9*i
def f(i,x):return F(r(i,x))
jAB=[w*(f(0,x)-f(1,x)) for x,w in edges]
N=sum(jAB);I=sum(j*x for j,(x,w) in zip(jAB,edges))
a=I/N
check('A center',a,'3.39479','3.39480')
d=C(Q('6.3'))
j=(-I+d*N)/(13-d)
external=[]
for i,x,J,k in [(0,a,N,1),(1,C(13),j,Q('1.1')),(1,d,-N-j,Q('1.2'))]:
    W=k*sign(J)*J/F(-sign(J)*r(i,x))
    assert W.l>0
    external.append((i,x,J,W))

def source(y,i,x,n):
    u,v=y[2*i:2*i+2]
    z=r(i,x)
    p=f(i,x);g=p*(1-p)
    l=-u-z*v/c
    if n==1:return -g*l
    b=z*u*u/(2*c)+3*z*v*v/(2*c*c)+u*v/c
    if n==2:return g*(-b+(1-2*p)*l*l/2)
    h=-u*u*u/(2*c)-3*u*v*v/(2*c*c)-3*z*v*u*u/(2*c*c)-5*z*v*v*v/(2*c*c*c)
    assert n==3
    return g*(-h+(1-2*p)*l*b+(6*g-1)*l*l*l/6)

def field(y,n,lam):
    out=[C() for _ in R]
    def add(i,x,t):
        out[2*i]+=t
        out[2*i+1]+=r(i,x)*t
    for x,w in edges:
        t=w*(source(y,0,x,n)-source(y,1,x,n))
        add(0,x,-t)
        add(1,x,t)
    for i,x,_,W in external:
        add(i,x,-lam*W*source(y,i,x,n))
    return out
def transpose(M):return [list(col) for col in zip(*M)]
def jac(lam):
    return transpose([field(u,1,lam) for u in mat(4,lambda i,j:int(i==j))])
J0=jac(0);J1=jac(1)
D=mat(4,lambda i,j:J1[i][j]-J0[i][j])
def char(t):
    J=mat(4,lambda i,j:J0[i][j]+t*D[i][j])
    A=[];B=[]
    for k in range(1,5):
        u=C();v=C()
        for ids in combinations(R,k):
            for p in permutations(ids):
                inv=sum(x>y for x,y in combinations(p,2))
                w=(-1)**(k+inv)
                terms=list(zip(ids,p))
                u+=w*prod(J[i][j] for i,j in terms)
                v+=w*sum(prod((D if l==r0 else J)[i][j] for l,(i,j) in enumerate(terms)) for r0 in range(k))
        A.append(u);B.append(v)
    s,t,u,v=A
    a0,b0,d0,e0=B
    H=s*t*u-u*u-s*s*v
    Hp=a0*t*u+s*b0*u+s*t*d0-2*u*d0-2*s*a0*v-s*s*e0
    return J,A,B,H,Hp

L=Q('1.09900052968');U=Q('1.09900052969')
assert char(C(L))[3].h<0<char(C(U))[3].l
lam=C((L+U)/2).pad((U-L)/2,False)
J,A,B,H,Hp=char(lam)
assert min(x.l for x in A)>0 and Hp.l>0
check('H derivative',Hp,'0','1')
w2=A[2]/A[0]
w=C.raw(isqrt(w2.l*S),isqrt(w2.h*S)+1,0,0)
check('frequency',w,'.0271930','.0271932')
z=C(0,1)*w
speed=-(B[0]*z*z*z+B[1]*z*z+B[2]*z+B[3])/(4*z*z*z+3*A[0]*z*z+2*A[1]*z+A[2])
check('crossing speed',speed.re(),'-.090','-.089')

def linear(M,b):return [row[0] for row in solve(M,[[u] for u in b])]
def eigen(M):
    tail=mat(3,lambda i,j:M[i+1][j+1]-z*(i==j))
    return [C(1)]+linear(tail,[-row[0] for row in M[1:]])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
q=eigen(J);qc=[t.conj() for t in q]
p=eigen(transpose(J))
p=[x/dot(p,q) for x in p]
def combine(x,y,k):return [a+k*b for a,b in zip(x,y)]
def P(y):return field(y,2,lam)
def T(y):return field(y,3,lam)
def bil(x,y):return combine(combine(P(combine(x,y,1)),P(x),-1),P(y),-1)
tri=combine(combine(T(combine(q,qc,1)),T(combine(q,qc,-1)),-1),T(qc),-2)
a1=bil(q,linear(J,bil(q,qc)))
a2=bil(qc,linear(mat(4,lambda i,j:2*z*(i==j)-J[i][j]),bil(q,q)))
l1=dot(p,combine(combine(tri,a1,-2),a2,1)).re()/(2*w)
check('first Lyapunov coefficient',l1,'-4','-3.8')

# Uniform for hot occupation below 0.0001 and cold occupation above 0.9999.
eta=S//10000
fh=C.raw(0,eta,0,0)
fc=C.raw(S-eta,S,0,0)
hot=C()
for i,x,J,W in external:
    m=f(i,x)+J/(lam*W)
    check('effective occupation',m,'.002','.985')
    rho=(fc-m)/(fc-fh)
    assert rho.l>0 and rho.h<S
    hot-=lam*W*rho*source(q,i,x,1)
check('real hot response',hot.re(),'-.122','-.121')
print('all checks passed')
