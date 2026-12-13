#!/usr/bin/env python3
"""Rational Taylor strips and LP dual check.  No optimizer is used here."""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import json
from lengths import PI,ERR,CAP,G,THETA,GRID,initial,lower,upper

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

N=151
SIG=(-1,0,1,0)

def rotate(x,y,j):
    return ((x,y),(-y,x),(-x,-y),(y,-x))[j%4]

def mean_grad(j):
    if j==4:
        return {i:(F(1,8) if i<8 else F(-1,4)) for i in range(12)}
    return {2*j+1:F(1,2),(2*j+2)%8:F(1,2),8+j:F(-1,2)}

def angles(c):
    assert len(c)==13 and all(abs(t)<1 for t in c)
    out=[None]*31
    for i in range(8):
        h,dh=series(c[i],'H')
        out[i]=h,{i:dh}
        v,dv=series(c[i],'A')
        out[18+i]=v,{i:dv}
    for j in range(5):
        k=8+j;grad=mean_grad(j)
        a=sum(c[i]*v for i,v in grad.items())-(PI/4 if j<4 else 0)
        s,ds=series(c[k]/2,'H')
        co,dco=series(a,'C');si,dsi=series(a,'S')
        for b,(q,dq) in enumerate(zip(rotate(co,si,j),rotate(dco,dsi,j))):
            g={i:s*dq*v for i,v in grad.items()}
            g[k]=g.get(k,0)+ds*q/2
            out[8+5*b+j]=(s*q,g)
        v,dv=series(c[k]/2,'A')
        out[26+j]=v/2,{k:dv/4}
    return [(clean(v),{k:clean(w) for k,w in g.items()}) for v,g in out]

def angular_radius(j,r):
    if j==4:return sum(r[:8])/8+sum(r[8:12])/4
    return (r[2*j+1]+r[(2*j+2)%8])/2

def error(i,c,r):
    if i<8:return r[i]**2/6
    if i<18:
        j=(i-8)%5
        a,b=angular_radius(j,r),r[8+j]
        if j==4:return a*a/2+b*b/24
        return (a*a+a*b+b*b/3)/2
    k=i-18
    return (abs(c[k])+r[k])*r[k]**2/(5 if i<26 else 80)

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
    E=[Vec({i:F(1)}) for i in range(N)]
    x,t,K=E[:13],E[13:26],E[26:39]
    h,X,Y,ac,g=E[39:47],E[47:52],E[52:57],E[57:65],E[65:70]
    sq=E[101:114]
    one=E[150]
    rows=[]
    def add(a,b):
        rows.append((a,F(b)))
    def eq(a,b=0,err=0):
        add(a,b+err);add(-a,-b+err)
    def mul(p,a,b,L,U,V,W):
        add(L*b+V*a-p,L*V);add(U*b+W*a-p,U*W)
        add(p-U*b-V*a,-U*V);add(p-L*b-W*a,-L*W)
    for i in range(39):
        add(E[i],u[i]);add(-E[i],-l[i])
    eq(one,1)
    add(sum(x,Vec()),CAP)
    for i in range(8):
        a=sum((((p==i)-(q==i))*w for (p,q),w in zip(G,t)),Vec())
        eq(a,THETA[i],ERR)
    eq(sum(K[:8],Vec()))
    for j in range(4):
        eq(K[8+j]+K[2*j+1]+K[(2*j+2)%8])
    eq(K[12]-K[8]-K[9])
    for i in range(13):
        mul(t[i],x[i],K[i],l[i],u[i],l[i+26],u[i+26])
        add(sq[i]-(l[i]+u[i])*x[i],-l[i]*u[i])
        for w in (l[i],(l[i]+u[i])/2,u[i]):
            add(-sq[i]+2*w*x[i],w*w)
    c=[(l[i]+u[i])/2 for i in range(13,26)]
    r=[(u[i]-l[i])/2 for i in range(13,26)]
    bd=[]
    for i,(v,grad) in enumerate(angles(c)):
        z=E[70+i];err=error(i,c,r)+TE
        eq(z-sum((w*t[k] for k,w in grad.items()),Vec()),
           v-sum(w*c[k] for k,w in grad.items()),err)
        rad=err+sum(abs(w)*r[k] for k,w in grad.items())
        a,b=v-rad,v+rad
        if i<18:
            k=i if i<8 else 8+(i-8)%5
            m,p,q=x[k],l[k],u[k]
        else:
            k=i-18
            m,p,q=sq[k],l[k]**2,u[k]**2
        mul(E[39+i],z,m,a,b,p,q)
        corners=(a*p,a*q,b*p,b*q)
        bd.append((min(corners),max(corners)))
    P=[]
    for j in range(4):
        a,b=2*j+1,(2*j+2)%8
        sx,sy=rotate(one/2-h[b],h[a]-one/2,j)
        P.append((sx-X[j],sy-Y[j]))
        mul(E[114+j],h[a],h[b],*bd[a],*bd[b])
        eq(E[114+j]+ac[b]-ac[a],F(1,8))
    for k,D in enumerate((X,Y)):
        eq(P[0][k]-P[1][k]);eq(P[2][k]-P[3][k])
        eq(P[0][k]-P[3][k]-D[4])
    def det(p,a,b):
        mul(E[p],X[a],Y[b],*bd[8+a],*bd[13+b])
        mul(E[p+1],X[b],Y[a],*bd[8+b],*bd[13+a])
        return E[p]-E[p+1]
    for j,s in enumerate(SIG):
        a,b=2*j,2*j+1
        base=h[a]+h[b]
        for m,i in enumerate((a,b)):
            for n,k in enumerate(((a-1)%8,(b+1)%8)):
                z=E[118+4*j+2*m+n]
                mul(z,h[i],h[k],*bd[i],*bd[k])
                base=base-z
        base=base+det(134+2*j,(j-1)%4,j)
        if s:
            base=base+s*(det(142+2*j,4,(j-1)%4)+det(144+2*j,4,j))
        eq(base/2+ac[b]-ac[a]+g[(j-1)%4]-g[j]+s*g[4],F(1,8))
    return rows

TARGETS=[(i,s) for i in (0,2,8,12,13,15,21,25,26,28,34,38) for s in (-1,1)
         if not (i in (25,38) and s==1)]

def images(i,s):
    block=i//13;k=i%13
    for h in (0,1):
        for v in (0,1):
            if k<8:
                m=(1-k)%8 if v else k
                m=(5-m)%8 if h else m
            elif k<12:
                j=k-8
                j=(3-j)%4 if v else j
                j=(1-j)%4 if h else j
                m=j+8
            else:m=12
            e= (h if k==12 else h+v)
            yield block*13+m,(-s if block and e%2 else s)

def weights(rows,i,s,support):
    # Deterministic integer elimination to propose nonnegative multipliers.
    # No accuracy assumption: infer() below charges the full residual.
    Q=10**20
    n=len(support)
    assert 0<n<=N and all(type(k)==int and 0<=k<len(rows) for k in support)
    A=[[0]*(n+1) for _ in range(N)]
    for col,k in enumerate(support):
        for j,v in rows[k][0].items():A[j][col]=round(v*Q)
    A[i][-1]=s*Q
    for t in range(n):
        k=max(range(t,N),key=lambda j:abs(A[j][t]))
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
    accum=[F(0)]*N;rhs=F(0)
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
    assert len(seen)==78 and all(a<b for a,b in zip(L,U))
    return L,U

def isolate(verbose=False):
    l,u=initial()
    data=json.loads(Path(__file__).with_name("supports.json").read_text())
    assert len(data)==7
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
