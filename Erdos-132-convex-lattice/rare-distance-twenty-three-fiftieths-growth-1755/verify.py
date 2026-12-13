"""Exact ledger for the terminal-class transfer. Python 3.9+."""
from fractions import Fraction as F


def main():
    assert __debug__
    a,s,g,T=F(23,50),F(31,250),F(4957,10000),F(91,200)
    beta,eps=F(1,30),F(1,50000)
    h,k=5*(a+s)/14,1-a+s
    assert F(1,4)<a<F(1,2)-beta
    assert 0<s<F(1,4) and 2*a-s<1 and (a-s)/2<h
    assert 1+2*s<2
    assert k==F(83,125) and h==F(73,350)
    # Shell proof: check extraction and both types of weighted incidence.
    for u,lo,hi in [(F(13,250),g,F(57,100)),(F(11,50),F(57,100),F(3,4))]:
        assert 0<u<min(F(1,4),lo)
        ext=[2*a-u-1, a+(a-u)/2-1, hi+a-1-u]
        E=(a-u)/2
        r=1+u-a+E
        W=2*r+1-lo
        R=lo+E
        radial=[3*(E-1-2*r+(2+2*W+R)/3),
                11*(E-1-2*r+(6+9*W+2*R)/11+3*eps),
                2*E-2*r+hi,E-lo]
        M=1+u
        V=1+(a+u)/2
        W=M+1-lo
        ellipse=[(2*V+2*W+lo)/3-M-1,
                 (4*V+7*W+lo)/8+2*eps-M-1,
                 V+hi-M-1,W-M-1]
        assert max(ext+radial+ellipse)<0
        print("shell",u,"maxima",max(ext),max(radial),max(ellipse))
    # All-displacement motion count after shell deletion.
    cap=F(49,50)
    assert cap<2*g and cap-2*h>g
    assert g+2*h<cap
    # Pin once and use the terminal lemma.
    A,E=k,h/2
    assert F(4,9)<T<F(1,2) and g>=T and E>=0
    S=A+T-1
    terms=[T+2*E-A,A-2*T,max(g,1-T)+E-A,4-9*T+33*eps,
           11*(E-T)+4-4*S/3+33*eps]
    assert all(x<0 for x in terms)
    print("terminal differences",*terms)
    # Check envelope of all comparison terms other than same shape.
    M=1+2*s
    target=2*(M+1)-(1+a+s)
    costs=[]
    for rho in (F(0),g,g+2*h):
        v=min(rho,(rho+g)/2)
        b=M-rho
        assert M+v+1-target==v-k
        costs.append([M+v+x-target for x in
                      (b,2*(1+b)/3,(6+9*b)/11+2*eps)])
    costs=[max(v) for v in zip(*costs)]
    assert costs==[a+s-1,a+(s+g-2)/3,a+(7*s-7+2*g)/11+2*eps]
    assert max(costs)<0
    print("other collision differences",*costs)


if __name__=='__main__':
    main()
