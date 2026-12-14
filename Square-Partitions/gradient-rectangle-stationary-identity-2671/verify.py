from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import runpy

def certify(r):
    I,Q,pt,PI,trig=(r[k] for k in ('I','Q','pt','PI','trig'))
    r['check'](F(1,10**31))
    rad=Q//10**31
    a,R,C,g,r0,b,u,v,t=[z+I(-rad,rad) for z in r['C0']]
    W=u+v
    def div(x,y):
        if y.b<0:return div(-x,-y)
        assert y.a>0
        return x*I(Q*Q//y.b,-(-Q*Q//y.a))
    def direction(x):
        for j in (-2,-1,0,1,2,3):
            d=x-(PI*abs(j)/2 if j>=0 else -PI*abs(j)/2)
            if d.mag()<=2*Q:
                c,s=trig('C',d)[0],trig('S',d)[0]
                return ((c,s),(-s,c),(-c,-s),(s,-c))[j%4]
        raise AssertionError
    def xproj(ell,theta,tau):
        c,s=direction(theta)
        cd,sd=direction(theta+tau)
        return ell*(1-(c*cd-s*sd)*trig('H',tau)[0])/2
    X=4*sum(xproj(*z) for z in ((R,PI/3,u),(C,2*PI/3+u,v),(r0,u,-u),(b,PI/2-t,t)))+4*g*(1-trig('H',2*W)[0])/2
    L=2*a+4*(R+C+r0+b+g)
    Y=L-X
    p0=[pt(0),div(W,g),-div(u,R),-div(v,C)]
    pm=(2*p0[0]+2*p0[1]+2*p0[2]+4*p0[3])/10
    pI,pH,pJ,pK=[k-pm for k in p0]
    Var=(2*pI*pI+2*pH*pH+2*pJ*pJ+4*pK*pK)/10
    pSum=4*a*pI+4*(R*(pI+pJ)+C*(pI+pK)+r0*(pJ+pK)+b*(pH+pK)+g*(pI+pH))
    sq3=I(isqrt(3*Q*Q),isqrt(3*Q*Q)+1)
    defect=Var-pSum/2
    formula=X*Y-defect-10*sq3/4
    assert formula.a<=0<=formula.b and formula.mag()<Q//10**26
    for name,w in [('X',X),('Y',Y),('X*Y',X*Y),('Var',Var),('half charge',pSum/2),('defect',defect),('L',L)]:
        print(name,w.a//(Q//10**12),-(-w.b//(Q//10**12)),'/ 10^12')
    print('Exact Cox identity residual enclosed within +/- 1e-26 (sanity control, not proof).')
if __name__=='__main__':
    certify(runpy.run_path(str(Path(__file__).resolve().parent/'root2544.py')))
