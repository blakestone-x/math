"""Rigorous dyadic filters for the matched-heat three-probe network."""
from fractions import Fraction as Q
from pathlib import Path
import sys
import json

if not __debug__:
    raise RuntimeError("Enable assertions.")
networks=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'2026-12-19-networks'
sys.path.insert(0,str(networks.resolve()))
import circuit

LADDERS=[(5,25,44),(3,23,41),(1,19,39),(1,20,39),(2,20,40),(3,21,41),(5,24,42)]
ROOT=Q("1.414214")
SC=10**30
CAP=Q("0.00000004")

def ratio(s,M):
    # Bound a symmetric chain on 2^s <= t <= 2^(s+1).
    assert s>=0 and M>=1 and ROOT**2>2
    y=SC
    for j in range(-M,min(M,s)+1):
        if 2*s+1-j<=M:
            a=2**(s-j)*ROOT
            q=((a-1)/(a+1))**2
        else:
            a=2**(s+1-j)
            q=Q(a-1,a+1)
        y=-((-y*q.numerator)//q.denominator)
    return Q(y,SC)

def charge(width,ladder):
    length=60
    total=Q(0)
    for s in range(length):
        mass=Q(88)
        if s:
            mass=min(mass,32*width*(Q(1,2**s-1)-Q(1,2**(s+1)-1)))
        a,b,c=ladder
        total+=mass*(ratio(s,a)*ratio(s,b)*ratio(s,c))**2
    total+=32*width/(2**length-1)
    return 112*total

def verify():
    data=json.loads((networks/'circuits.json').read_text())
    d=next(case for case in data if case['n']==3)
    circuit.check(d)
    y=list(map(Q,d['state']))
    cuts=list(map(Q,d['cuts']))
    edges=d['edges']
    assert len(cuts)==8 and len(edges)==len(LADDERS)==7
    assert all([0,3] in band for band in edges[:3])
    assert all([0,4] in band for band in edges[3:])
    eps=Q(0)
    poles=det=0
    for i,(l,r,band,ladder) in enumerate(zip(cuts,cuts[1:],edges,LADDERS),1):
        assert all(a>=1 for a in ladder)
        n=sum(2*a+1 for a in ladder)
        rank=len(band)
        z=charge(r-l,ladder)
        poles+=n
        det+=5*n+2*rank-5
        eps+=z
        print('Band',i,'rank',rank,'degree',n,'charge upper',float(z))
    print('Uniform residual and power error upper',float(eps))
    assert eps<CAP and poles==937 and det==4674
    R=Q(1,10**6)
    v=y[0]
    assert 1<v-R and v+R<2 and all(abs(a)+R<2 for a in y[1::2])
    slopes=y[2::2]
    assert all(Q(1,2)<b-R and b+R<1 for b in slopes)
    assert all(abs(b-c)>2*R for i,b in enumerate(slopes) for c in slopes[i+1:])
    _,J,P,_=circuit.evaluate(y,edges,cuts)
    A=circuit.preconditioner(J)
    assert max(sum(map(abs,row)) for row in A)<17
    assert P.lo>Q(".3753190017")
    H=circuit.profile(v,Q(1,2),cuts[0],cuts[-1])
    C=circuit.profile(v,Q(1),cuts[3],cuts[-1])
    B=circuit.profile(y[5],y[6],cuts[0],cuts[3])
    grad=[H[0]-C[0]-B[0]+v*(C[2]-H[2]),v*B[2],v*B[3]]
    assert sum(map(circuit.mag,grad))<16
    hess=11000
    m1=5+2*2
    m2=25+20*2+4*4
    m3=125+150*2+60*4+8*12
    assert 10*(m3+3*m2+4*m1)<hess
    displacement=Q(1,2*10**15)+R/10+17*(hess*R*R/2+CAP)
    lower=P.lo-16*R-hess*R*R/2-CAP
    assert displacement<R and lower>Q(".3753029")
    print('Brouwer displacement upper',float(displacement))
    print('Distinct poles',poles,'determinant poles with multiplicity',det)
    print('Power above 0.3753029 at exact matched heat.')

if __name__=='__main__':
    verify()
