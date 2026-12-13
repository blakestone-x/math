#!/usr/bin/env python3
"""Rational Taylor strips and LP dual check.  No optimizer is used here."""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import json
from lengths import PI,ERR,DELTA,PREV,NEXT,GRID,initial,lower,upper

DUAL=10**12
PREC=10**39
TE=F(1,10**36)
def clean(v):return F(round(PREC*v),PREC)

def series(x,name):
    # value, derivative.  Names H=sinc, A=wall area, S=sin, C=cos.
    assert abs(x)<=2 and (name!='A' or abs(x)<=1)
    y=z=F(0)
    for n in range(23):
        e=2*n+int(name in ('A','S'))
        den=factorial(e+{'A':2,'H':1,'S':0,'C':0}[name])
        c=F((-1)**n*(2**e if name=='A' else 1),den)
        y+=c*x**e
        if e:z+=c*e*x**(e-1)
    return y,z

def angles(c):
    # Each row: central value and sparse gradient in the twelve turn variables.
    assert len(c)==12 and all(abs(t)<1 for t in c)
    out=[None]*30
    for i,j in enumerate(NEXT):
        h,dh=series(c[i],'H')
        out[i]=h,{i:dh}
        z=(DELTA[i]+c[j]-c[i])/2
        a=(c[i]+c[j])/2+(PI/4 if i not in (0,3) else 0)
        s,ds=series(z,'H')
        for k,name in [(6,'C'),(12,'S')]:
            q,dq=series(a,name)
            out[k+i]=s*q,{i:(s*dq-ds*q)/2,j:(s*dq+ds*q)/2}
        v,dv=series(c[i],'A')
        out[18+i]=v,{i:dv}
        v,dv=series(c[6+i]/2,'A')
        out[24+i]=v/2,{6+i:dv/4}
    return [(clean(v),{k:clean(w) for k,w in g.items()}) for v,g in out]

def error(i,c,r):
    k=i%6
    if i<6:return r[k]**2/6
    if i<18:
        a,b=r[k],r[NEXT[k]]
        return (a*a+a*b+b*b)/6
    k=i-18
    return (abs(c[k])+r[k])*r[k]**2/(5 if i<24 else 80)

class Vec(dict):
    def __add__(self,b):
        v=Vec(self)
        for i,x in b.items():v[i]=v.get(i,0)+x
        return v
    def __neg__(self):return self*(-1)
    def __sub__(self,b):return self+(-b)
    def __mul__(self,s):return Vec({i:x*s for i,x in self.items()})
    __rmul__=__mul__
    def __truediv__(self,d):return self*F(1,d)

def relaxation(l,u):
    # All inequalities are stored as (a,b) for a.z <= b.
    E=[Vec({i:F(1)}) for i in range(132)]
    x,t,K=E[:12],E[12:24],E[24:36]
    h,X,Y,ac,g=(E[s:s+6] for s in range(36,66,6))
    sq=E[96:108]
    rows=[]
    def add(a,b):
        rows.append((a,F(b)))
    def eq(a,b=0,err=0):
        add(a,b+err);add(-a,-b+err)
    def mul(p,a,b,L,U,V,W):
        # p=a*b on [L,U] x [V,W].
        add(L*b+V*a-p,L*V);add(U*b+W*a-p,U*W)
        add(p-U*b-V*a,-U*V);add(p-L*b-W*a,-L*W)
    for i in range(36):
        add(E[i],u[i]);add(-E[i],-l[i])
    add(sum(x,Vec()),F(4101,1250))
    for i in range(6):
        eq(t[6+i]+t[i]-t[NEXT[i]],DELTA[i],ERR)
        eq(K[i]-K[6+i]+K[6+PREV[i]])
    for i in range(12):
        mul(t[i],x[i],K[i],l[i],u[i],l[i+24],u[i+24])
        add(sq[i]-(l[i]+u[i])*x[i],-l[i]*u[i])
        for w in (l[i],(l[i]+u[i])/2,u[i]):
            add(-sq[i]+2*w*x[i],w*w)
    c=[(l[i]+u[i])/2 for i in range(12,24)]
    r=[(u[i]-l[i])/2 for i in range(12,24)]
    bds=[]
    for i,(v,grad) in enumerate(angles(c)):
        z=E[66+i]
        err=error(i,c,r)+TE
        eq(z-sum((w*t[k] for k,w in grad.items()),Vec()),
           v-sum(w*c[k] for k,w in grad.items()),err)
        rad=err+sum(abs(w)*r[k] for k,w in grad.items())
        a,b=v-rad,v+rad
        if i<18:
            k=i if i<6 else 6+i%6
            m,p,q=x[k],l[k],u[k]
        else:
            k=i-18
            m,p,q=sq[k],l[k]**2,u[k]**2
        mul(E[36+i],z,m,a,b,p,q)
        corners=(a*p,a*q,b*p,b*q)
        bds.append((min(corners),max(corners)))
    m=[h[i]+Y[i] for i in range(6)]
    n=[h[j]+X[i] for i,j in enumerate(NEXT)]
    eq(m[0]-h[1]);eq(m[3]-h[4])
    eq(m[5]+X[0]+n[1],1);eq(m[1]+n[2],1)
    eq(m[2]+X[3]+n[4],1);eq(m[4]+n[5],1)
    for i,j in enumerate(NEXT):
        w=[E[108+i+6*k] for k in range(4)]
        if i not in (0,3):
            mul(w[0],h[i],h[j],*bds[i],*bds[j])
            mul(w[1],h[i],X[i],*bds[i],*bds[i+6])
            mul(w[2],h[j],Y[i],*bds[j],*bds[i+12])
            mul(w[3],X[i],Y[i],*bds[i+6],*bds[i+12])
            base=w[0]+w[1]+w[2]+w[3]/2
        else:
            mul(w[0],h[i],X[i],*bds[i],*bds[i+6])
            mul(w[1],h[j],X[i],*bds[j],*bds[i+6])
            base=(w[0]+w[1])/2
        eq(base+ac[j]-ac[i]-g[i],F(1,7))
    return rows

# There are 22 signed coordinate orbits in the physical class.
TARGETS=[(i,s) for i in [0,2,6,7,12,14,18,19,24,26,30,31] for s in (-1,1)
         if not (i in (14,26) and s==1)]

def images(i,s):
    # Half turn and vertical reflection. Only arm turns/curvatures change sign.
    block=i//6; k=i%6
    for r in (0,3):
        yield 6*block+(k+r)%6,s
        yield 6*block+(1-block%2-k+r)%6,(-s if block in (2,4) else s)

def weights(rows,i,s,support):
    # Deterministic integer elimination to propose nonnegative multipliers.
    # No accuracy assumption: infer() below charges the full residual.
    Q=10**20
    n=len(support)
    assert 0<n<=132 and all(type(k)==int and 0<=k<len(rows) for k in support)
    A=[[0]*(n+1) for _ in range(132)]
    for col,k in enumerate(support):
        for j,v in rows[k][0].items():A[j][col]=round(v*Q)
    A[i][-1]=s*Q
    for t in range(n):
        k=max(range(t,132),key=lambda j:abs(A[j][t]))
        p=A[k];A[t],A[k]=p,A[t]
        assert p[t]
        nz=[j for j in range(t+1,n+1) if p[j]]
        for a in A[t+1:]:
            if a[t]:
                for j in nz:a[j]-=a[t]*p[j]//p[t]
    w=[0]*n
    for t in reversed(range(n)):
        p=A[t]
        w[t]=(p[-1]*DUAL-sum(p[j]*w[j] for j in range(t+1,n)))//p[t]
    return [(k,max(0,v)) for k,v in zip(support,w)]

def infer(rows,i,s,support):
    # Upper bound for s*z_i. Pay for the entire coefficient residual.
    accum=[F(0)]*132;rhs=F(0)
    for k,v in weights(rows,i,s,support):
        assert type(k)==type(v)==int and 0<=k<len(rows) and v>=0
        a,b=rows[k];rhs+=v*b
        for j,w in a.items():accum[j]+=v*w
    accum[i]-=s*DUAL
    return (rhs+4*sum(map(abs,accum)))/DUAL

def advance(l,u,rows,proof):
    assert len(proof)==len(TARGETS)
    L=l[:];U=u[:];seen=set()
    for (i,s),(j,t,support) in zip(TARGETS,proof):
        assert (i,s)==(j,t)
        b=upper(infer(rows,i,s,support))
        for k,sign in images(i,s):
            seen.add((k,sign))
            if sign==1:U[k]=min(U[k],b)
            else:L[k]=max(L[k],-b)
    assert len(seen)==72 and all(a<b for a,b in zip(L,U))
    return L,U

def isolate(verbose=False):
    l,u=initial()
    data=json.loads(Path(__file__).with_name("supports.json").read_text())
    assert len(data)==5
    for k,proof in enumerate(data):
        rows=relaxation(l,u)
        l,u=advance(l,u,rows,proof)
        if verbose:
            print("round",k+1,"rows",len(rows),"max width in 1e-8",
                  int(GRID*max(b-a for a,b in zip(l,u))))
    return l,u

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Enable assertions")
    l,u=isolate(True)
    for a,b in zip(l,u):print(int(GRID*a),int(GRID*b))
    print("PASS: dual inequalities checked with exact rational residuals.")
