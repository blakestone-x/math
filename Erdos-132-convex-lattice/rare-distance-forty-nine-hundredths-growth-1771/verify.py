"""Exact ledger for the confocal comparison transfer. Python 3.9+."""
from fractions import Fraction as F



def telescope():
    # Parametrisations in order on a line, an ellipse/circle without its
    # omitted point, a parabola and both components of a hyperbola.
    def unit(t):
        return (1-t*t)/(1+t*t),2*t/(1+t*t)
    U=list(map(F,range(-40,40)))
    parts=[
        [(t,F(0)) for t in U],
        [unit(t/10) for t in U],
        [(3*x,2*y) for x,y in map(unit,[t/10 for t in U])],
        [(t,t*t) for t in U],
        [(v,1/v) for v in [t+41 for t in U]],
        [(v,1/v) for v in [t-41 for t in U]]]
    def d2(p,z):
        return sum((x-y)**2 for x,y in zip(p,z))
    checks=ties=equal=0
    for idx,P in enumerate(parts):
        assert len(P)==len(set(P))
        k=2 if idx==0 else 5
        h=len(P)//k
        Z=P+[(F(i,2),F(j,3)) for i in range(-7,8) for j in range(-6,7)]
        distances=[[d2(p,z) for p in P] for z in Z]
        ranks={d:j for j,d in enumerate(sorted(set(sum(distances,[]))))}
        for z,dist in zip(Z,distances):
            r=[ranks[d] for d in dist]
            good=0
            for j in range(k):
                block=r[h*j:h*(j+1)]
                if idx==0:
                    a,b=P[h*j][0],P[h*(j+1)-1][0]
                    ok=abs(2*z[0]-a-b)>=b-a
                    assert ok==(z[0]<=a or z[0]>=b)
                    equal+=int(abs(2*z[0]-a-b)==b-a)
                if block!=sorted(block) and block[::-1]!=sorted(block):
                    if idx==0:
                        assert not ok
                    continue
                cost=sum(max(block[i:i+3])-min(block[i:i+3])
                         for i in range(h-2))
                assert cost<=2*abs(block[-1]-block[0])
                ties+=int(max(block)==min(block))
                good+=1
            assert good and (good==5 if idx==1 and z==(0,0) else True)
            checks+=1
    # Four monotone blocks would not always suffice: put one
    # interior extremum in each block of an ellipse.
    E=[]
    for j in range(4):
        for i in range(-5,6):
            x,y=unit(F(i,20))
            for _ in range(j):
                x,y=-y,x
            E.append((3*x,2*y))
    assert len(set(E))==44
    D=[d2(p,(0,0)) for p in E]
    assert [j for j,v in enumerate(D) if v in (4,9)]==[5,16,27,38]
    cuts=list(range(0,45,11))
    for a,b in zip(cuts,cuts[1:]):
        assert D[a:b]!=sorted(D[a:b]) and D[a:b][::-1]!=sorted(D[a:b])
    assert ties>=5 and equal>=4
    print("monotone block tests",checks,"constant blocks",ties,
          "projection endpoint equalities",equal)
    print("four disjoint nonmonotone ellipse blocks: passed")


def main():
    assert __debug__
    telescope()
    a,s,g,T=F(49,100),F(11,100),F(51,100),F(49,50)
    beta,eps=F(1,200),F(1,50000)
    h,k=5*(a+s)/14,1-a+s
    assert F(1,4)<a<F(1,2)-beta
    assert 0<s<F(1,4) and 2*a-s<1 and (a-s)/2<h
    assert 1+2*s<2
    assert k==F(31,50) and h==F(3,14)
    assert (a-s)/2==F(19,100) and 5*(a-s)/14==F(19,140)
    # Shell proof: check extraction and both types of weighted incidence.
    for u,lo,hi in [(F(9,125),g,F(57,100)),(F(49,200),F(57,100),F(3,4))]:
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
        expected=([-F(3,250),-F(817,50000),-F(3,3125)] if lo==g else
                  [-F(1,200),-F(179,400),-F(4867,200000)])
        assert [max(ext),max(radial),max(ellipse)]==expected
        print("shell",u,"maxima",max(ext),max(radial),max(ellipse))
    def bounds(x):
        return (x-g,(3*x-1)/8,(11*x-4)/26)
    # One pin to frequency k, then the envelope.
    B=bounds(k)
    assert B==(F(11,100),F(43,400),F(141,1300))
    assert min(B)-h/2==F(1,2800)
    assert bounds(T)==(F(47,100),F(97,400),F(339,1300))
    assert min(bounds(T))-h==F(79,2800)
    print('pinned envelope',*B,'margin',min(B)-h/2)
    print('cropped envelope',*bounds(T),'margin',min(bounds(T))-h)
    for rho in (g,T):
        assert min(bounds(rho))>=(rho-g)/2
        assert 2*bounds(rho)[1]-(rho-g)==(4*g-1-rho)/4
        assert 2*bounds(rho)[2]-(rho-g)==(13*g-4-2*rho)/13
    # Both branches: use raw powers of M,V,b,b0,H and compare
    # the entire global inequality against the CS lower power.
    assert 2*(1+2*s)<3
    for name,mu,width,cap,t in [
        ('sparse',1+2*s,(a+s)/2,1+s,s),
        ('conic',F(1),(a-s)/2,F(1),F(0))]:
        delta=a-s+t
        lower=2*(mu+1)-(1+2*width)
        assert lower==3+3*t-delta
        assert 5*width/7<=h
        diffs=[]
        for rho in (F(0),g,T):
            # v also satisfies the strict v<k, not needed for other terms.
            v=min(rho,(rho+g)/2)
            b=mu-rho
            b0=1+4*t/3-rho
            assert 0<b0<=b
            assert mu+1+v-lower==v-k
            exponents=[mu+b,mu+2*(1+b0)/3,(2+2*(mu+b)+cap)/3,
                       (10+19*(mu+b)+2*cap)/21+3*eps]
            diffs.append([p+v-lower for p in exponents])
        costs=[max(v) for v in zip(*diffs)]
        assert costs==[delta+t-1,delta-F(2,3)-t/9+g/3,
                       delta-F(2,3)+g/3,delta+(15*t-13+2*g)/21+3*eps]
        assert max(costs)<0
        print(name,"target",lower,"differences",*costs)


if __name__=='__main__':
    main()
