#!/usr/bin/env python3
"""Exact rational interval LDL for the two actual 2887 roots (fixed incidence)."""
from hashlib import sha256
from pathlib import Path
import sys

# Optional explicit source path is for read-only streaming replay only.
assert len(sys.argv) in (1, 2)
rpath = Path(sys.argv[1]) if len(sys.argv) == 2 else Path(__file__).with_name("root2887.py")
raw = rpath.read_bytes()
assert sha256(raw).hexdigest() == "99de3e6abb1f720dd3734b71776e9084731db771c6090f51e546f6cc2e8e3857"
ns = {"__name__": "root2887", "__file__": str(rpath)}
exec(compile(raw, str(rpath), "exec"), ns)
I,F,SCALE,factorial,setup,WALL,ZERO,ONE,ERR,sinc,sincos,ipoly = (
    ns[key] for key in ("I","F","SCALE","factorial","setup","WALL","ZERO","ONE","ERR",
                        "sinc","sincos","ipoly"))

def fluxbasis(E):
    from collections import deque
    par=list(range(10))
    def rt(x):
        while par[x]!=x:x=par[x]
        return x
    adj=[[] for _ in range(10)];free=[]
    for k,(a,b) in enumerate(E):
        x,y=rt(a),rt(b)
        if x==y:free.append(k)
        else:
            par[x]=y;adj[a].append((b,k,1));adj[b].append((a,k,-1))
    assert len(free)==10
    Z=[[0]*10 for _ in E]
    for z,k in enumerate(free):
        a,b=E[k];Z[k][z]=1
        seen={b:None};todo=deque([b])
        while todo:
            j=todo.popleft()
            for i,l,s in adj[j]:
                if i not in seen:
                    seen[i]=(j,l,s);todo.append(i)
        p=a
        while p!=b:
            q,l,s=seen[p];Z[l][z]=s;p=q
        for i in range(10):
            assert sum(Z[e][z]*(int(i==a)-int(i==b)) for e,(a,b) in enumerate(E))==0
    return Z

FD=[F((-1)**k*(2*k+2),factorial(2*k+3)) for k in range(38)]
assert F(2*39,factorial(2*38+3)) < F(1,SCALE)
def enclose_H(ID, delta=F(2,10**15)):
    center,E,ev,evf,c=setup(ID)
    small_err,center_d={14427:(F(265426415,10**9),F(1142,10**18)),14428:(F(154137138,10**9),F(453,10**18))}[ID]
    assert center_d/(1-small_err)<delta
    L=[I(I.q(x-delta).lo,I.q(x+delta).hi) for x in center]
    _,V,angles,turn,A=evf(L)
    Z=fluxbasis(E)
    n=38
    unit=lambda j:[ONE if i==j else ZERO for i in range(n)]
    zz=[ZERO]*n
    VV=[[unit(2*i),unit(2*i+1)] for i in range(10)]
    for i,(axis,_) in enumerate(WALL): VV.append([zz,unit(20+i)] if axis==0 else [unit(20+i),zz])
    def projections(v,alpha):
       s,c=sincos(alpha)
       normal=[s*x-c*y for x,y in zip(*VV[v])]
       tang=[c*x+s*y for x,y in zip(*VV[v])] if v<10 else zz
       return normal,tang
    H=[[ZERO]*n for _ in range(n)]
    for k,((v,w),a,t,l) in enumerate(zip(ev,angles,turn,L)):
        n1,t1=projections(v,a);n2,t2=projections(w,a+t)
        m=zz[:28]+[a/l for a in Z[k]]
        c=[(x+y)/2 for x,y in zip(n1,n2)]
        d=[(y-x)/2 for x,y in zip(n1,n2)]
        e=[x-y for x,y in zip(m,c)]
        z=t/2
        assert z.mag()<SCALE//2
        S0=sinc(z); C0=sincos(z)[1];D0=ipoly(z*z,FD)+ERR
        assert S0.lo>0 and D0.lo>0
        z2=z*z
        b0=C0/S0;c0=S0/D0
        for i in range(n):
            for j in range(i+1):
                hval=(4/l)*(b0*d[i]*d[j]+c0*e[i]*e[j]-z2*m[i]*m[j])
                hval-=t/(2*l)*(n2[i]*t2[j]+n2[j]*t2[i]-n1[i]*t1[j]-n1[j]*t1[i])
                H[i][j]+=hval
                if i!=j:H[j][i]+=hval
    return H

def test_ldl(H, eps=F(1,2)):
    n=len(H);A=[[H[i][j]-(eps if i==j else 0) for j in range(n)] for i in range(n)]
    pp=[]
    for k in range(n):
       p=A[k][k]
       assert p.lo>0,(k,p)
       pp.append(F(p.lo,SCALE))
       for i in range(k+1,n):
           for j in range(k+1,i+1):
               A[i][j]=A[i][j]-A[i][k]*A[j][k]/p
               if i!=j:A[j][i]=A[i][j]
    return min(pp)

if __name__ == "__main__":
    for ID,expected in [(14427,9674517),(14428,10382752)]:
        H=enclose_H(ID)
        lower=test_ldl(H,F(3,4))
        floor=lower*10**6//1
        assert floor==expected
        print(ID,"38 positive LDL pivots after shift 3/4; lowest floor /10^6",floor)
