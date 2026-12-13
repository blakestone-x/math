"""Exact ledger for the projected-row transfer. Python 3.9+."""
from fractions import Fraction as F


def main():
    assert __debug__
    a,s,g,T=F(9,19),F(719,9500),F(251,500),F(49,50)
    beta,eps=F(1,40),F(1,50000)
    h,k=(a-s)/2,1-a+s
    assert F(1,4)<a<F(1,2)-beta
    assert 0<s<F(1,4) and 2*a-s<1 and 5*(a+s)/14<h
    assert 1+2*s<2
    assert k==F(301,500) and h==F(199,1000)
    # Shell proof: check extraction and both types of weighted incidence.
    for u,lo,hi in [(F(61,1000),g,F(57,100)),(F(23,100),F(57,100),F(3,4))]:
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
        expected=([-F(329,19000),-F(328,59375),-F(1573,3800000)] if lo==g else
                 [-F(3,475),-F(1703,3800),-F(57549,1900000)])
        assert [max(ext),max(radial),max(ellipse)]==expected
        print("shell",u,"maxima",max(ext),max(radial),max(ellipse))
    def bounds(x):
        return (x-g,(3*x-1)/8,(11*x-4)/26)
    # One pin to frequency k, then the envelope.
    B=bounds(k)
    assert B==(F(1,10),F(403,4000),F(1311,13000))
    assert min(B)-h/2==F(1,2000)
    print('pinned envelope',*B,'margin',min(B)-h/2)
    assert bounds(T)==(F(239,500),F(97,400),F(339,1300))
    assert min(bounds(T))-h==F(87,2000)
    print('cropped envelope',*bounds(T),'margin',min(bounds(T))-h)
    for rho in (g,T):
        assert min(bounds(rho))>=(rho-g)/2
        assert 2*bounds(rho)[1]-(rho-g)==(4*g-1-rho)/4
        assert 2*bounds(rho)[2]-(rho-g)==(13*g-4-2*rho)/13
    assert 5*(a+s)/14==F(5219,26600)<h
    print('triple cap',5*(a+s)/14,'collinear cap',h)
    # Check envelope of all comparison terms other than same shape.
    M=1+2*s
    target=2*(M+1)-(1+a+s)
    costs=[]
    for rho in (F(0),g,T):
        v=min(rho,(rho+g)/2)
        b=M-rho
        assert M+v+1-target==v-k
        costs.append([M+v+x-target for x in
                      (b,2*(1+b)/3,(6+9*b)/11+2*eps)])
    costs=[max(v) for v in zip(*costs)]
    assert costs==[a+s-1,a+(s+g-2)/3,a+(7*s-7+2*g)/11+2*eps]
    assert costs==[-F(4281,9500),-F(1,2375),-F(121241,5225000)]
    assert max(costs)<0
    print("other collision differences",*costs)


if __name__=='__main__':
    main()
