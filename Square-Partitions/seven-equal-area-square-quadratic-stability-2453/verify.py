#!/usr/bin/env python3
"""Sensitivity of seven-cell wheel equations. Rational arithmetic, no solver."""
from fractions import Fraction as F
from pathlib import Path
import json, sys, hashlib

D=Path(__file__).resolve().parent
name='seven-equal-area-square-exact-wheel-2425'
base=D.parent/name
if not base.is_dir(): base=D.parent.parent/'freeze_2425'/name
manifest=(D/'2425.sha256').read_bytes()
if not __debug__:raise RuntimeError('Enable assertions')
assert hashlib.sha256(manifest).hexdigest()=='2dca46329f02805ebcbfca7f0771062f2081838ed5f5cc2f857ad2dbbdaad2c1'
for line in manifest.decode().splitlines():
    h,p=line.split()
    assert hashlib.sha256((base/p).read_bytes()).hexdigest()==h,p
sys.path.insert(0,str(base))
from lengths import initial,GRID,PI,ERR,upper
from contract import advance,relaxation
from unique import Z,N,jets,inverse,Ball

def robust(l,u,eta):
    rows=relaxation(l,u)
    assert len(rows)==477
    relax={97+8*i+j for i in range(12) for j in range(4)}
    relax.update(range(373,385))
    k=385
    for i in range(6):
        k+=10 if i in (0,3) else 18
        relax.update((k-2,k-1))
    assert k==len(rows) and len(relax)==72
    for j in relax:
        a,b=rows[j]
        rows[j]=a,b+eta/2
    return rows

def solve(l,u,eta):
    pad=[0]*12+[14*eta]*12+[31*eta]*12
    l=[a-b for a,b in zip(l,pad)];u=[a+b for a,b in zip(u,pad)]
    assert all(-3<a<b<3 for a,b in zip(l,u))
    assert max(map(abs,l[12:24]+u[12:24]))<1
    data=json.loads((D/'supports.json').read_text())
    assert len(data)==7
    for k,proof in enumerate(data):
        l,u=advance(l,u,robust(l,u,eta),proof)
        print('round',k+1,'max width in 1e-8',int(GRID*max(b-a for a,b in zip(l,u))))
    rho=F(1,10**31)
    assert len(Z)==N and all(a<=c-rho and c+rho<=b for a,b,c in zip(l,u,Z))
    R=[max(c-a,b-c) for a,b,c in zip(l,u,Z)]
    J=[[g.g.get(i,Ball()) for i in range(N)] for g in jets(R)[0]]
    C=inverse(J)
    assert max(u[:6])<F('.35') and max(u[6:12])<F('.34')
    assert max(u[i] for i in (7,8,10,11))<F('.21')
    assert max(map(abs,l[12:18]+u[12:18]))<F('.42')
    # M >= |I - C DF|, entry by entry throughout the centered box.
    M=[[abs(F(int(i==j))-sum(p*v.c for p,v in zip(row,col)))+
        sum(abs(p)*v.r for p,v in zip(row,col)) for j,col in enumerate(zip(*J))] for i,row in enumerate(C)]
    r=max(map(sum,M))
    assert r<F('.30')
    print('upper bound on max row sum of M (1e-8):',int(upper(r)*GRID))
    # Actual nonlinear residuals, ordered as in unique.jets().
    w=[F('.06')]*6+[F('.09')]*6+[F('.35')]*12+[0]*12
    cost=[sum(abs(p)*q for p,q in zip(row,w)) for row in C]
    assert max(cost)<12*(1-r)
    v=[F(12)]*36
    for k in range(12):
        v=[upper(c+sum(p*q for p,q in zip(row,v))) for row,c in zip(M,cost)]
    lim=list(map(F,['.75','.89','1.20','1.40','4','4']))
    V=[max(v[j:j+6]) for j in range(0,36,6)]
    assert all(a<b for a,b in zip(V,lim))
    print('bounds on d,l,t,f,k,q deviations divided by eta (1e-8):',
          *[int(a*GRID) for a in V])

def scalars():
    # Network and pressure margins.
    eta=F('.001')
    pi=PI-ERR
    assert 16*(9+eta)**2/700<pi
    assert F('8.894')+6*eta<9
    # Coarse errors valid before box tightening.
    x=F('.42')
    assert x*F('31.75')<14
    assert 5*x*x/3<F('.5') and 7*x**3/3+5*x**3/6<F('.5')
    # Refined endpoint and area estimates.
    x=F('.35');y=F('.34');z=F('.21')
    h=F('.009');b=F('.039');a=F('.015')
    assert F('.42')+2*eta*x<F('.421')
    assert F('.421')*x*x/6<h and y*y/3<b and z*z/3<a
    assert 2*h+2*a+b<F('.09')
    cap=x*b+y*h
    corner=2*x*h+2*(z*h+x*a)+z*a
    assert max(cap,corner)+2*x**3/3+y**3/6<F('.06')
    # Sweep of corresponding arcs and far-competitor bound.
    H=F('.75')+x*F('1.2')/2+h
    W=F('.89')+z*F('1.2')+a
    R=F('2.34')
    assert H*H+(H+W)**2<R*R
    B=F('.89')+x*(F('1.2')+x/2)
    T=F('3.2808')
    assert (R+B/2)*T<10
    upper_L=F('3.280726464272935999978909166')
    assert T-upper_L>F(1,10000)*F(6,7)**2
    print('PASS: scalar margins, sweep constant 10, global constant 1/10000.')

if __name__=='__main__':
    solve(*initial(),F(1,1000))
    scalars()
