#!/usr/bin/env python3
"""Rational Taylor strips and LP dual check.  No optimizer is used here."""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import json
from lengths import PI,ERR,DELTA,PREV,NEXT,GRID,initial,lower,upper

DUAL=10**12
PREC=10**26
TE=F(1,10**24)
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
    # Each row: central value and sparse gradient in the ten turn variables.
    assert len(c)==10 and all(abs(t)<1 for t in c)
    out=[None]*25
    for i,j in enumerate(NEXT):
        h,dh=series(c[i],'H')
        out[i]=h,{i:dh}
        z=(DELTA[i]+c[j]-c[i])/2
        a=(c[i]+c[j])/2+(PI/4 if i else 0)
        s,ds=series(z,'H')
        for k,name in [(5,'C'),(10,'S')]:
            q,dq=series(a,name)
            out[k+i]=s*q,{i:(s*dq-ds*q)/2,j:(s*dq+ds*q)/2}
        v,dv=series(c[i],'A')
        out[15+i]=v,{i:dv}
        v,dv=series(c[5+i]/2,'A')
        out[20+i]=v/2,{5+i:dv/4}
    return [(clean(v),{k:clean(w) for k,w in g.items()}) for v,g in out]

def error(i,c,r):
    k=i%5
    if i<5:return r[k]**2/6
    if i<15:
        a,b=r[k],r[NEXT[k]]
        return (a*a+a*b+b*b)/6
    k=i-15
    return (abs(c[k])+r[k])*r[k]**2/(5 if i<20 else 80)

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
    E=[Vec({i:F(1)}) for i in range(110)]
    x,t,K=E[:10],E[10:20],E[20:30]
    h,X,Y,ac,g=(E[s:s+5] for s in range(30,55,5))
    sq=E[80:90]
    rows=[]
    def add(a,b):
        rows.append((a,F(b)))
    def eq(a,b=0,err=0):
        add(a,b+err);add(-a,-b+err)
    def mul(p,a,b,L,U,V,W):
        # p=a*b on [L,U] x [V,W].
        add(L*b+V*a-p,L*V);add(U*b+W*a-p,U*W)
        add(p-U*b-V*a,-U*V);add(p-L*b-W*a,-L*W)
    for i in range(30):
        add(E[i],u[i]);add(-E[i],-l[i])
    add(sum(x,Vec()),F(147,50))
    for i in range(5):
        eq(t[5+i]+t[i]-t[NEXT[i]],DELTA[i],ERR)
        eq(K[i]-K[5+i]+K[5+PREV[i]])
    for i in range(10):
        mul(t[i],x[i],K[i],l[i],u[i],l[i+20],u[i+20])
        add(sq[i]-(l[i]+u[i])*x[i],-l[i]*u[i])
        for w in (l[i],(l[i]+u[i])/2,u[i]):
            add(-sq[i]+2*w*x[i],w*w)
    c=[(l[i]+u[i])/2 for i in range(10,20)]
    r=[(u[i]-l[i])/2 for i in range(10,20)]
    bds=[]
    for i,(v,grad) in enumerate(angles(c)):
        z=E[55+i]
        err=error(i,c,r)+TE
        eq(z-sum((w*t[k] for k,w in grad.items()),Vec()),
           v-sum(w*c[k] for k,w in grad.items()),err)
        rad=err+sum(abs(w)*r[k] for k,w in grad.items())
        a,b=v-rad,v+rad
        if i<15:
            k=i if i<5 else 5+i%5
            m,p,q=x[k],l[k],u[k]
        else:
            k=i-15
            m,p,q=sq[k],l[k]**2,u[k]**2
        mul(E[30+i],z,m,a,b,p,q)
        corners=(a*p,a*q,b*p,b*q)
        bds.append((min(corners),max(corners)))
    m=[h[i]+Y[i] for i in range(5)]
    n=[h[j]+X[i] for i,j in enumerate(NEXT)]
    eq(m[0]-h[1]);eq(m[4]+X[0]+n[1],1)
    for i in range(1,4):eq(m[i]+n[i+1],1)
    for i,j in enumerate(NEXT):
        w=[E[90+i+5*k] for k in range(4)]
        if i:
            mul(w[0],h[i],h[j],*bds[i],*bds[j])
            mul(w[1],h[i],X[i],*bds[i],*bds[i+5])
            mul(w[2],h[j],Y[i],*bds[j],*bds[i+10])
            mul(w[3],X[i],Y[i],*bds[i+5],*bds[i+10])
            base=w[0]+w[1]+w[2]+w[3]/2
        else:
            mul(w[0],h[i],X[i],*bds[i],*bds[i+5])
            mul(w[1],h[j],X[i],*bds[j],*bds[i+5])
            base=(w[0]+w[1])/2
        eq(base+ac[j]-ac[i]-g[i],F(1,6))
    return rows

def infer(rows,i,s,weights):
    # Upper bound for s*z_i. Pay for the entire coefficient residual.
    accum=[F(0)]*110;rhs=F(0)
    for k,v in weights:
        assert type(k)==type(v)==int and 0<=k<len(rows) and v>=0
        a,b=rows[k];rhs+=v*b
        for j,w in a.items():accum[j]+=v*w
    accum[i]-=s*DUAL
    return (rhs+4*sum(map(abs,accum)))/DUAL

def advance(l,u,rows,proof):
    assert len(proof)==60
    L=[];U=[]
    for i in range(30):
        a=-infer(rows,i,-1,proof[2*i])
        b=infer(rows,i,1,proof[2*i+1])
        L.append(max(l[i],lower(a)))
        U.append(min(u[i],upper(b)))
        assert L[-1]<U[-1]
    return L,U

def isolate(verbose=False):
    l,u=initial()
    data=json.loads(Path(__file__).with_name("duals.json").read_text())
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

