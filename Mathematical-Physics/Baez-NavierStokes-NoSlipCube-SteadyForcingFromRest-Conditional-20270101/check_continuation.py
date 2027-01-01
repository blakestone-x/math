"""Checks for the two continuing-flow papers.

Uses exact arithmetic. No time evolution or existence claim is tested here.
Run the two Lean modules separately as described in VERIFICATION.md.
"""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import math
import re
import sympy as S

def paths():
    for i,seq in enumerate([[F(3,2), F(5,4), F(7,8), F(5,16), F(0)],
                            [F(5,3),F(3,2),F(5,4),F(7,8),F(5,16),F(0)],
                            [F(7,4),F(13,8),F(23,16),F(37,32),F(47,64),F(13,128),F(0)]]):
        assert all(y==max(0,3*x/2-1) for x,y in zip(seq,seq[1:]))
        corr=[-F(5,2),-F(5,3),-F(8,5)][i]
        assert corr+F(3,2)<0
        assert all(x+corr<=max(0,3*x/2-1) for x in seq)
    assert F(3,5)*F(5,3)==1
    assert -F(5,3)>-F(7,3) and -F(8,5)>-F(5,3)
    assert -1+3*F(2,5)==F(1,5)
    assert -1+3*F(2,5)-2*F(1,20)==F(1,10)
    assert F(2,5)>F(1,3) and F(6,5)/3==F(2,5)
    assert F(19,20)*(-4)+3==-F(4,5)
    assert (3-F(1,20))/3 == 1-F(1,60) < F(199,200)
    assert F(9,10)*(2*F(19,40)-1)+F(1,10)*F(3,5)==F(3,200)
    assert F(3,5)+F(3,10)<1 and F(1,3)+F(1,10)<F(1,2)
    assert 27*F(2,100)<1
    print("E/D: all three energy iterations, volume, pressure, force and time margins passed.")

def flux():
    # Linear cutoff: contraction against v = u-b tested on arbitrary solenoidal jets.
    z=S.symbols('z')
    a=S.Function('a')
    A=S.Function('A')
    H=z*a(z)-A(z)/2
    assert S.simplify(S.diff(H,z).subs(S.diff(A(z),z),a(z))-a(z)/2-z*S.diff(a(z),z))==0
    u=S.Matrix(S.symbols('u0:3'))
    b=S.Matrix(S.symbols('b0:3'))
    U=S.Matrix(3,3,S.symbols('U0:9'))
    V=S.Matrix(3,3,S.symbols('V0:9'))
    U[2,2]=-U[0,0]-U[1,1]
    V[2,2]=-V[0,0]-V[1,1]
    th,dt=S.symbols('th dt')
    Z=u.dot(u)
    deriv=2*u.dot(U*u)
    divF=th*(U*u)+dt*deriv*u
    lhs=(u-b).dot(divF)
    div_flux=(th/2+Z*dt)*deriv-th*((V*u).dot(u)+b.dot(U*u))-dt*deriv*b.dot(u)
    rhs=div_flux+th*u.dot(V*u)
    assert S.expand(lhs-rhs)==0
    normal=div_flux.subs({th:1,dt:0})+u.dot(V*u)
    assert S.expand(normal-((u-b).dot((U-V)*u)+(u-b).dot(V*u)))==0
    # Linear pressure correction: subtract exactly the admissible test.
    A0,A1,G0,G1,N0,N1,N2,R=S.symbols('A0 A1 G0 G1 N0 N1 N2 R')
    momentum=(A0+A1)+(G0+G1)-(N0-N1+N2)
    # R is integral(P_E * div(psi)). Pairing +grad P_E with psi gives -R.
    expression=A0+G0-N0-R
    assert S.expand((expression-momentum).subs(R,-N1)-(-A1-G1+N2))==0
    print("E/D: nonlinear flux and harmonic subtraction passed on symbolic jets.")

def pressure():
    # Exact symbol test on [0,pi]^3. Two stream functions are products of
    # sin^3 in their plane and sin^2 in the remaining coordinate. These
    # yield odd-normal, even-tangential periodic reflections with no slip.
    # The velocity coefficients are i*a/256, with a real integral array.
    s3={1:-3,-1:3,3:1,-3:-1}    # i*s3/8
    s2={0:2,2:-1,-2:-1}        # s2/4
    a={}
    for i,j,z,c in [(0,1,2,1),(1,2,0,2)]:
        for u,v,w in product(s3,s3,s2):
            k=[0,0,0]
            k[i],k[j],k[z]=u,v,w
            p=a.setdefault(tuple(k),[0]*3)
            m=-c*s3[u]*s3[v]*s2[w]
            p[i]+=v*m
            p[j]-=u*m
    dot=lambda x,y:sum(t*u for t,u in zip(x,y))
    assert all(dot(k,p)==0 for k,p in a.items())
    for axis in range(3):
        for wall in (0,1):
            boundary={}
            for k,p in a.items():
                b=boundary.setdefault(k[:axis]+k[axis+1:],[0]*3)
                for i in range(3):
                    b[i]+=(-1 if (wall*k[axis])%2 else 1)*p[i]
                refl=k[:axis]+(-k[axis],)+k[axis+1:]
                assert all(a[refl][i]==(-p[i] if i==axis else p[i]) for i in range(3))
            assert all(not any(z) for z in boundary.values())
    # Pressure determined independently from the divergence of u.grad u.
    # Constants 256^-2 factor out of all quantities.
    A={}
    N={}
    for p,x in a.items():
        for q,y in a.items():
            k=tuple(i+j for i,j in zip(p,q))
            t=A.setdefault(k,[0]*3)
            for i in range(3):
                t[i]-=dot(x,q)*y[i]
            # Tensor tested against the Hessian of the opposite exponential.
            N[k]=N.get(k,0)+dot(x,k)*dot(y,k)
    modes=0
    for k,v in A.items():
        if not any(k):continue
        P=F(-dot(k,v),dot(k,k))
        R=-dot(k,k)*P
        assert R==-N[k] and -N[k]-R==0
        for i in range(3):
            t=k[:i]+(-k[i],)+k[i+1:]
            assert N[t]==N[k]
        modes+=bool(P)
    assert modes>0
    print(f"D: six zero boundary traces and {modes} nonzero Neumann pressure modes passed.")

def grids():
    # Every possible finer midpoint on a dyadic grid is separated from every
    # coarser one by an odd number of half steps on the fine grid.
    n=0
    for j in range(2,11):
        for k in range(1,j):
            for i in range(2**j):
                for t in range(2**k):
                    d=abs((2*i+1)-(2*t+1)*2**(j-k))
                    assert d>=1 and d%2
                    n+=1
    # Finite averaging identity for arbitrary backgrounds, all shifts shared.
    m=121
    h=[((k**3+5*k+9)%19)-9 for k in range(m)]
    total=sum(x*x for x in h)
    cases=0
    for centers in [(0,), (2,8,30,87),tuple(range(0,m,7)),tuple(range(0,m,4))]:
        for rad in range(0,29):
            z=sum(h[(c+dx+y)%m]**2 for c in centers
                  for dx in range(-rad,rad+1) for y in range(m))
            assert z==total*(2*rad+1)*len(centers)
            cases+=1
    print(f"E: {n} cross-level midpoint pairs and {cases} shared-translation tests passed.")

def finite():
    # All rows/columns are sub-stochastic after normalization. Any selected site
    # not covered by energy or a large tail must be marked, lead or be paid for.
    ids=range(4)
    k=[[F(1,(1+abs(i-j))**4) for j in ids] for i in ids]
    K=2
    assert max([sum(row) for row in k]+[sum(row) for row in zip(*k)])<=K
    n=0
    for x in product([F(0),F(1,8),F(3,4),F(4)],repeat=4):
        obs=[i for i in ids if sum(k[i][j]*x[j] for j in ids)>=1]
        assert F(len(obs),2)<=K*sum(s for s in x if s>F(1,4))
        for mask in range(16):
            bad=[j for j in ids if mask>>j&1]
            tail=[sum(k[i][j]*x[j] for j in bad) for i in ids]
            lost=set(bad)|{i for i in ids if tail[i]>1}
            for m in range(16):
                hits={i for i in ids if m>>i&1}
                remain=hits-lost
                leads={i for i in remain if i%2}
                q=len(remain-leads)
                assert len(hits)<=len(bad)+K*sum(x[j] for j in bad)+q+len(leads)
                assert not (hits and not remain and not bad)
                n+=1
    # Reversing the inequality on the complementary test would be invalid.
    whole,inside,work,left=3,0,3,1
    assert whole<=work and inside<=left and whole-inside>work-left
    print(f"E/D: {n} exact tail, cover and payment tests and one wrong-sign example passed.")

def reports():
    p=Path(__file__).resolve().parent
    s=(p/'continuation-lean-run.txt').read_text(encoding='utf-8')
    assert not re.search(r'\b(sorry|admit|warning|error|failed)\b',s,re.I)
    assert s.count('Exit 0')==3
    n=0
    for module in ['ControlCost','MarkedRegions','EpochCounts']:
        lean=(p/(module+'.lean')).read_text(encoding='utf-8')
        assert not re.search(r'\b(sorry|admit|axiom|unsafe)\b',lean)
        names=re.findall(r'^#print axioms ([\w.]+)',lean,re.M)
        for item in names:
            line = next(x for x in s.splitlines() if x.startswith("'"+module+'.'+item+"' depends on axioms: "))
            assert set(line.split('[')[1].rstrip(']').split(', '))<=set(['propext','Classical.choice','Quot.sound'])
            n+=1
    assert n==19
    print("D/E: 13 new and 6 prerequisite declarations matched the three Lean logs.")

if __name__=='__main__':
    paths()
    flux()
    pressure()
    grids()
    finite()
    reports()
    print("Scope: symbolic and finite examples and log consistency. Replay Lean separately.")
