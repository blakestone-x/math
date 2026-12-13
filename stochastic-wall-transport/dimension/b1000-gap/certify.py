"""Exact comparison N_3(1000) < N_4(1000).

The candidate files are explicit integer witnesses.  Floating optimization is
not used here.  This script replays the existing exact cubic-Hermite arithmetic
for the four-dimensional primal lower bound and for a dimension-three dual.
The latter tests every sum-of-two-squares shell up to an exact mass-term tail.
"""
from fractions import Fraction as F
from hashlib import sha256
from math import comb
import json, math, os, sys
from pathlib import Path

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE)); os.chdir(HERE)
import verify_core as v

EXPECTED={
 'verify_core.py':'b641174622907f9a76f8682713ebe2c64f215b6f7b9d547409311a3748efae2b',
 'dim4-1000.json':'2292722552351d6d7c864a5ccdfbeb34af8c436b17708f8296bfc14bcfcf46ad',
 'dim3-1000.json':'b2d8a49386b5c0cb57d6627e633140ab2fc23d204681edf6157fc697cffb3104',
}

def digest(path): return sha256(path.read_bytes()).hexdigest()

def load_and_validate(path,dim):
    z,vecs,scale,rows=json.loads(path.read_text())
    assert type(z) is list and len(z)==161 and z[0]==0 and 2*z[-1]==v.Z
    assert all(type(x) is int for x in z) and all(a<b for a,b in zip(z,z[1:]))
    assert type(scale) is int and scale>0
    assert type(vecs) is list and len(vecs)==len(rows)>0
    assert all(type(q) is list and len(q)<dim and q and
               all(type(x) is int for x in q) for q in vecs)
    assert all(type(row) is list and len(row)==2*len(z) and
               all(type(x) is int for x in row) and row[:2]==[0,0] and
               row[-1]==0 for row in rows)
    return z,vecs,scale,rows

def primal_lower(path):
    """Reconstruct the exact four-dimensional lower bound."""
    z,vecs,scale,w=load_and_validate(path,4)
    ks=[10**6*sum(x*x for x in q) for q in vecs]
    B=1000;N=10;b=B*B//2;E=0;C=[]
    for i in range(len(z)-1):
        d=z[i+1]-z[i]; cubics=[]
        for k,row in zip(ks,w):
            a,u,c,s=row[2*i:2*i+4]
            a,u,c,s=q=[v.Z*a,d*u,v.Z*c,d*s]
            t=(v.quad(v.M0,q)*k**2*d**4+2*v.quad(v.M1,q)*k*10**6*d*d*v.Z*v.Z
               +v.quad(v.M2,q)*v.Z**4*10**12)
            E+=-((-2*v.P*t)//(420*v.Y**2*v.Z**3*d**3*k*10**6))
            cubics.append((a,u,3*(c-a)-2*u-s,2*(a-c)+u+s))
        for j in range(N):
            Q=[0]*7
            for a,u,c,s in cubics:
                x=a*N**3+u*j*N*N+c*j*j*N+s*j**3
                y=u*N*N+2*c*j*N+3*s*j*j
                r=c*N+3*s*j
                for ell,t in enumerate((x*x,2*x*y,2*x*r+y*y,2*x*s+2*y*r,
                                         r*r+2*y*s,2*r*s,s*s)): Q[ell]+=t
            C.append((d,Q))
    assert E>0
    R=0
    for d,Q in C:
        base=E*(v.Z*v.Y*N**3)**2
        q=[t*b*v.P for t in Q];q[0]+=base
        mean=sum(F(x,i+1) for i,x in enumerate(q))
        lo=min(sum(F(q[j]*comb(i,j),comb(6,j)) for j in range(i+1))
               for i in range(7))
        assert lo>0
        var=sum(F(x*y,i+j+1) for i,x in enumerate(q) for j,y in enumerate(q))-mean*mean
        R+=math.ceil(2*d*base*v.P*(1/mean+var/(lo*mean*mean))/(v.Z*N))
    assert R>0
    return F(v.P,R)

def sum2(n):
    x=n;p=2
    while p*p<=x:
        e=0
        while x%p==0:x//=p;e+=1
        if p%4==3 and e%2:return False
        p=3 if p==2 else p+2
    return x%4!=3

def planar_upper(path):
    load_and_validate(path,3)
    real_open=open
    def redirect(name,*a,**kw):
        return real_open(path if name=='dim3-1000.json' else name,*a,**kw)
    v.open=redirect
    B=1000;N=10;shrink=999992
    cells=v.build(B,N,shrink,3)
    I=sum(2*d*g for d,g in cells);J=sum(2*d*g*g for d,g in cells)
    upper=F((J+(B*B//2)*v.Z*N*v.G**2)*v.Z*N,I*I)
    K=max(g for _,g in cells)**2//v.G**2
    calls=0;individual=[];bad=[]
    def trial(t,p=1,q=1):
        nonlocal calls
        calls+=1
        return v.check(cells,N,t,p,q)
    def block(a,b):
        if b-a>=3:
            p=4*a*b;q=(a+b)**2
            if trial(a,p,q) and trial(b,p,q):return
            m=(a+b)//2;block(a,m);block(m+1,b);return
        for t in range(a,b+1):
            if sum2(t):
                individual.append(t)
                if not trial(t):bad.append(t)
    a=1
    while a<=K:
        b=min(K,a+max(1,a//8));block(a,b);a=b+1
    assert not bad
    return upper,K,calls,individual

def main():
    for name,expected in EXPECTED.items():
        path=HERE/name
        got=digest(path);print('sha256',name,got);assert got==expected
    lower=primal_lower(HERE/'dim4-1000.json')
    upper,K,calls,individual=planar_upper(HERE/'dim3-1000.json')
    print('N3 upper exact',upper.numerator,upper.denominator)
    print('N3 upper decimal',float(upper))
    print('N4 lower exact',lower.numerator,lower.denominator)
    print('N4 lower decimal',float(lower))
    gap=lower-upper
    print('strict gap exact',gap.numerator,gap.denominator)
    print('strict gap decimal',float(gap))
    print('tail cutoff',K,'form calls',calls,'individual allowed leaves',individual)
    assert gap>0
    assert upper<F(271726725,10**6)<F(271726982,10**6)<=lower
    print('VERIFIED: N3(1000) < N4(1000)')

if __name__=='__main__':main()
