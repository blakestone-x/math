"""Rational inner examples of thermoelectric bistability.

Run with assertions. Standard library plus two neighboring interval checkers.
"""
import sys
from pathlib import Path
from math import isqrt
from fractions import Fraction as Q

if not __debug__: raise RuntimeError('Assertions required')
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-19-nine-poles'))
from exact import C,pi,S,mat,solve,mul,tau,log_near,psi
import roots

idx=range(4)
imag=C(0,1)
def mid(z):
    a=(z.l+z.h)//2
    b=(z.p+z.q)//2
    return C.raw(a,a,b,b)

def sqrt(x):
    assert x.l>=0 and x.p==x.q==0
    return C.raw(isqrt(x.l*S),isqrt(x.h*S)+1,0,0)

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def poles(wires,s):
    n=len(wires)
    D=[C(Q(row[0])) for row in wires]
    V=[[sqrt(Q(x)*s/(2*pi)) for x in row[1:]] for row in wires]
    M=mat(n,lambda i,j:int(i==j)*D[i]-imag*dot(V[i],V[j]))
    eps=max(sum((z-int(i==j)*D[i]).norm() for j,z in enumerate(row)) for i,row in enumerate(M))
    gap=min((x-y).norm() for i,x in enumerate(D) for y in D[:i])
    assert eps<gap/20
    rows=[]
    for r in range(n):
        def update(u):
            z=dot(M[r],u)
            return [C(1) if j==r else sum(t*v for i,(t,v) in enumerate(zip(row,u)) if i!=j)/(z-M[j][j])
                    for j,row in enumerate(M)]
        v=[C(int(r==j)) for j in range(n)]
        for _ in range(30):
            nxt=update(v)
            err=max((x-y).norm() for x,y in zip(nxt,v))
            if err<Q(1,10**39):break
            v=list(map(mid,nxt))
        assert max(t.norm() for t in v)<=1 and err<Q(1,10**39)
        u=[C(1) if j==r else t.pad(2*err) for j,t in enumerate(v)]
        z=dot(M[r],u)
        assert z.q<0 and (z-D[r]).norm()<gap/4
        a=[dot(u,col) for col in zip(*V)]
        h=-2*imag/dot(u,u)
        rows.append((z,mat(4,lambda i,j:h*a[i]*a[j])))
    terms=[]
    for z,B in rows:
        def residue(i,j):
            val=int(i==j)+sum(R[i][j].conj()/(z-w.conj()) for w,R in rows)
            return B[i][j]*val/s
        A=mat(4,residue)
        assert max(sum(row).norm() for row in A)<Q(1,10**18)
        terms.append((z,A))
    return terms

def fields(terms,state,leads):
    h=state[::2]+[C(Q(a)) for a,b in leads]
    s=state[1::2]+[C(Q(b)) for a,b in leads]
    U=[[C() for _ in range(5)] for i in idx]
    W=[[C() for _ in range(5)] for i in idx]
    logs=[(log_near(y) if y.l>S//3 else log_near(y*4)-2*log_near(C(2))) for y in s]
    for z,B in terms:
        L=[];L1=[]
        for i,(x,y) in enumerate(zip(h,s)):
            f,g=psi(Q(1,2)+tau*(x+z*y))
            v=-x/y
            line=[f-logs[i]]
            m=[v]
            for k in idx:
                a,b=int(k==2*i),int(k==2*i+1)
                line.append(g*tau*(a+b*z)-b/y)
                m.append(-(a+b*v)/y)
            L.append(line)
            L1.append([u+z*w for u,w in zip(m,line)])
        for out,part in [(U,L),(W,L1)]:
            for i,row in enumerate(mul(B,part)):
                for j,x in enumerate(row):
                    out[i][j]=out[i][j]-2*x.re()
    data=[U[0],W[0],U[1],W[1]]
    return [[v[0]] for v in data],[v[1:] for v in data],U[2][0],W[2][0]

def iv(x):
    assert x.p==x.q==0
    return roots.I(Q(x.l,S),Q(x.h,S))

def certify(terms,leads,check_sign):
    for index,start in enumerate([('-5.6','.52','-2.94','.54'),('-5.6','.70','-3.08','.68'),('-5.6','.98','-3.37','.97')]):
        y=[C(Q(v)) for v in start]
        rad=Q(1,10**17)
        for _ in range(10):
            f,J,_,_=fields(terms,y,leads)
            A=solve(J,mat(4,lambda i,j:int(i==j)))
            corr=mul(A,f)
            if max(v.norm() for v, in corr)<rad/3:break
            y=[mid(t-d) for t,(d,) in zip(y,corr)]
        else:raise AssertionError('no convergence')
        box=[t.pad(rad,False) for t in y]
        _,H,I,U=fields(terms,box,leads)
        W=mul(A,H)
        assert max(sum((int(i==j)-x).norm() for j,x in enumerate(row)) for i,row in enumerate(W))<Q(1,2)
        G=mat(4,lambda i,j:0)
        for i in (0,2):
            a,b=box[i:i+2]
            mu=-a/b
            assert b.l>0
            if check_sign:assert b.l>S//2 and b.h<S and 3*S<mu.l<mu.h<11*S
            G[i][i]=1/b
            G[i][i+1]=G[i+1][i]=mu/b
            G[i+1][i+1]=(mu*mu+pi*pi/(3*b*b))/b
        a,b=map(Q,leads[0])
        heat=iv(U+a/b*I)
        current=iv(I)
        print(' root',' '.join(iv(t).bounds(9) for t in box))
        print(' signs',roots.spectrum([[-iv(x) for x in row] for row in H],
                                      [[iv(x) for x in row] for row in G],index==1))
        print(' I/s',current.bounds(5),'Q/s',heat.bounds(4),flush=True)
        if check_sign:
            assert heat.l>0
            assert current.sign()==(-1 if index!=2 else 1)
        else:
            assert heat.l>0 and current.h<0

def run(s,D):
    wires=[('-.04',166033,0,4932,161101),('.04',174110,0,1935,172175),
           ('.96',0,3511,211,3300),('1.04',0,2423,1614,809),
           (4,'12.243','12.243',0,0),(8,'1.910','1.910',0,0)]
    if D:wires.append((20,0,0,D,D))
    print('s',s,'D',D)
    certify(poles(wires,Q(s)),[('-1.5','.5'),(-11,1)],D!=0)

if __name__=='__main__':
    run('1e-12',37247000)
    wires=[('-.04','166032.828',0,'4459.650','161573.178'),
           ('.04','174109.843',0,'607.017','173502.826'),
           ('.96',0,'3510.836','238.513','3272.323'),
           ('1.04',0,'2423.899','2394.958','28.941'),
           (4,'12.243','12.243',0,0),(8,'1.910','1.910',0,0)]
    print('six-pole device, s=1e-12')
    certify(poles(wires,Q('1e-12')),[('-1.75','.25'),('-6.5',1)],False)
