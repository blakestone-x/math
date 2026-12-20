"""Interval proof of two local saddle-node bifurcations at fixed scattering."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"2026-12-20-equal"))
from itertools import permutations
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    import binary as b
from binary import C,Q,S,pi,tau,psi,mat,mul,solve,logarithm,bounds
from exact import bern

def second(x):
    # psi'' using twice differentiated Euler--Maclaurin and recurrence.
    u=1/(x+64)
    p=u*u
    v=-p-p*u
    for k,B in enumerate(bern,1):
        p*=u*u
        v-=p*(2*k+1)*B
    v=v.pad(Q(21*530,64**22))
    for j in range(64):
        t=1/(x+j)
        v-=2*t*t*t
    return v

def det(A):
    value=C()
    for p in permutations(range(4)):
        t=C(1)
        for i,j in enumerate(p):
            t*=A[i][j]
            if sum(k>j for k in p[:i])%2:t=-t
        value+=t
    return value

def eq(y):
    a,s,d,t,V=y
    u=[C(2),a,d,11-V]
    k=[C(Q(1,2)),s,t,C(1)]
    c=[0,0,7,7]
    F=[C() for i in range(4)]
    J=[[C() for _ in y] for i in F]
    H=[mat(5,lambda i,j:0) for _ in F]
    for i in range(4):
        h=u[i]; w=k[i]; r=c[i]
        q=-h/w; e=pi*pi/(3*w*w)
        M=[q+r,-1/w,-q/w,C(),1/(w*w),2*q/(w*w)]
        W=[((q+r)*(q+r)+e)/2,-(q+r)/w,-((q+r)*q+e)/w,1/(w*w),(2*q+r)/(w*w),(3*q*q+2*r*q+3*e)/(w*w)]
        P=[[v*(int(j==i)-b.T[j][i]) for v in M] for j in (1,2)]
        E=[[v*(int(j==i)-b.T[j][i]) for v in W] for j in (1,2)]
        for z,R in b.terms:
            x=z-r
            X=Q(1,2)+tau*(h+w*x)
            f,g=psi(X)
            g*=tau
            l=second(X)*tau*tau
            D=[f-logarithm(w),g,g*x-1/w,l,x*l,x*x*l+1/(w*w)]
            for j in (0,1):
                m=R[j+1][i]
                for n in range(6):
                    P[j][n]-=2*(m*D[n]).re()
                    E[j][n]-=2*(m*(M[n]+z*D[n])).re()
        rows=[P[0],E[0],P[1],[v-7*j for j,v in zip(P[1],E[1])]]
        for j,(value,dh,dk,hh,hk,kk) in enumerate(rows):
            F[j]+=value
            if i in (1,2):
                n=2*(i-1)
                J[j][n]=dh;J[j][n+1]=dk
                H[j][n][n]=hh;H[j][n][n+1]=H[j][n+1][n]=hk
                H[j][n+1][n+1]=kk
            if i==3:
                J[j][4]=-dh;H[j][4][4]=hh
    A=[row[:4] for row in J]
    grad=[]
    for q in range(5):
        grad.append(sum(det([row if l!=i else H[i][q][:4] for l,row in enumerate(A)]) for i in range(4)))
    return [[x] for x in F+[det(A)]],J+[grad],H

def linear(K,F):
    return solve(K[:3]+[K[4],K[3]],F[:3]+[F[4],F[3]])

I=mat(5,lambda i,j:int(i==j))
def verify(seed,grid,direction):
    y=[C(Q(x,10**14)) for x in seed]
    for _ in range(2):
        F,K,_=eq(y)
        dy=linear(K,F)
        y=[C(Q(2*x.l-h[0].l-h[0].h,2*S)) for x,h in zip(y,dy)]
    F,K,_=eq(y)
    A=linear(K,I)
    rad=Q(1,10**18)
    Y=[x.pad(rad,False) for x in y]
    _,L,H=eq(Y)
    step=max(row[0].norm() for row in mul(A,F))
    rate=max(sum((int(i==j)-z).norm() for j,z in enumerate(row)) for i,row in enumerate(mul(A,L)))
    assert step<rad/2 and rate<Q(1,10)
    B=linear(L,I)
    tangent=[row[4] for row in B]
    assert tangent[4].l<=0<=tangent[4].h
    tangent[4]=C()
    acc=[sum(M[i][j]*tangent[i]*tangent[j] for i in range(4) for j in range(4)) for M in H]
    curvature=-sum(B[4][j]*acc[j] for j in range(4))
    assert (curvature*direction).l>0
    G=b.inventory(Y[:4])
    assert grid[-1]<0 and all(u<v for u,v in zip(grid,grid[1:]))
    assert [b.sign([row[:4] for row in L[:4]],G,Q(t,10**6)) for t in grid]==[1,-1,1,-1]
    print('fold box at scale 1e10',*[bounds(v,10) for v in Y])
    print('step <',1+step*10**26//1,'e-26, contraction <',1+rate*10**8//1,'e-8')
    print('cuts at scale 1e6',*grid,'curvature at scale 1e12',bounds(curvature,12))

if __name__=='__main__':
    verify([143521400482292,13540666061170,-172746677124283,15454286331029,1387934726671832],
           [-85000,-68000,-20000,-1000],-1)
    verify([102854062847507,3272666326514,-85431813610828,3161375473203,1295084138767360],
           [-30000,-20000,-10000,-1000],1)
