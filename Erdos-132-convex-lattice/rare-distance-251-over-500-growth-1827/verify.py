"""Exact exponent checks, in rational arithmetic, for the 251/500 transfer."""
from fractions import Fraction as F

eps = loss = F(1, 50000)
G, C = F('.5141'), F('.533')
sigma, gamma = F('.1078'), F('.2962')
q0, zcount, ztrim = F('.4966'), F('.0072'), F('.0075')
u0 = F('.0144')


def shells(a):
    for g,l,u,v in [(G,F(0),F(79,1000),F(27,100)),(C,ztrim,F(103,1000),F(285,1000))]:
        for s,lo,hi in [(u,g,F(57,100)),(v,F(57,100),F(751,1000))]:
            assert 0<s<min(lo,F(2,5))
            assert a<1-l and a>=F(1,2)
            X=a+4*l
            E=(X-s)/2
            ext=[a+X-s-1,a+E-1+l,hi+X-s-1]
            # Directly substitute shell cardinality m, k circles and
            # both caps on eta into the original radial overlap count.
            m=1-l
            r=1+s-X+E
            total=2*r+m-lo
            top=lo+E
            radial=[3*(E-m-2*r)+(2*m+2*total+top),
                    11*(E-m-2*r)+(6*m+9*total+2*top)+33*eps,
                    2*E-2*r+hi,E-lo]
            assert radial==[3*(X-s)-1-l-lo,33*eps+17*(X-s)/2-4*l-7*lo,
                            hi+2*(X-s)-2,(X-s)/2-lo]
            M=m+s
            V=1+l+(a+s)/2
            total=M+m-lo
            nonradial=[(2*V+2*total+lo)/3-M-m,
                       (4*V+7*total+lo)/8+2*eps-M-m,
                       V+hi-M-m,total-M-m]
            assert nonradial==[(X-lo)/3,(2+6*l+2*a+s-6*lo)/8+2*eps,
                               hi-1+(a-s)/2+3*l,-lo]
            assert max(ext+radial+nonradial)<0
            print('shell',s,'maxima',max(ext),max(radial),max(nonradial))


def phi(t):
    return min(t-G,t/4,(t-F(4,11))/2,(6*t-2)/15)


def auxiliary(delta):
    # 1809 §12 at t=0, estimated at both ends and the kink.
    target = 3-delta
    rows = []
    for rho in (F(0), G, F('.98')):
        nu = min(rho,(rho+G)/2)
        b = 1-rho
        assert 2+nu-target == nu-(1-delta)
        raw = [1+b,1+2*(1+b)/3,(2+2*(1+b)+1)/3,
               (10+19*(1+b)+2)/21+3*eps]
        rows.append([r+nu-target for r in raw])
    maxima = [max(c) for c in zip(*rows)]
    assert maxima == [delta-1,delta-F(2,3)+G/3,
                      delta+(-2+G)/3,delta+(-13+2*G)/21+3*eps]
    assert max(maxima)<0
    print('auxiliary comparison excesses',*maxima)


def dual(a,q,k):
    # 1822 (3) with a threshold chosen after the frequency layer.
    assert 0<eps<F(2,21)
    A,B = 10/(2-21*eps),21/(2-21*eps)
    M = 1+2*sigma
    target = 2*(M+1)-(1+a+sigma)
    assert target == 3+3*sigma-a and 2*M<3
    rows = []
    for rho in (F(0),q,F('.98')):
        nu = min(rho,(rho+q)/2)
        u = u0+max(F(0),rho-q)/14
        assert 0<u<sigma
        b = M-rho
        b0 = 1+4*sigma/3-rho
        H = 1+2*u
        assert 0<b0<=b and H<M
        assert M+1+nu-target == 2+2*sigma+nu-target == nu-k
        raw = [M+b, M+2*(1+b0)/3, (2+2*(M+b)+H)/3,
               (10+19*(M+b)+2*H)/21+3*eps, 2+(A-1)*sigma+(3-B)*u]
        rows.append([r+nu-target for r in raw])
    left = [(y-x)/q for x,y in zip(*rows[:2])]
    right = [(z-y)/(F('.98')-q) for y,z in zip(*rows[1:])]
    assert left == [0,F(1,3),F(1,3),F(2,21),1]
    assert right == [-F(1,2),-F(1,6),-F(1,6)+F(2,42),
                     -F(17,42)+F(4,294),F(1,2)+(3-B)/14]
    assert max(right)<0
    maxima = [max(c) for c in zip(*rows)]
    assert maxima == rows[1] == [
        a+sigma-1, a-F(2,3)-sigma/9+q/3,
        a+(2*u0-sigma-2+q)/3, a+(13*sigma+4*u0-13+2*q)/21+3*eps,
        q-k+(A-3)*sigma+(3-B)*u0]
    assert max(maxima)<0
    print('comparison target',target,'inverse exponents',A,B)
    print('comparison excesses',*maxima)
    print('right slopes',*right)


def threshold(A,E,T):
    L=A-2*E
    margins=(T-A/2,L-T,T-E,3*L-1-3*E/2,L+2*T-1,2*L+9*T-4)
    assert min(margins)>0
    print('pinned margins',*margins)


def powers(a):
    print("prefix exponent",a)
    assert F(2,5)<a<F(10,19) and F(0)<gamma<a<1
    displacement=max((a+2)/3,F(7,12)+19*a/24)
    assert displacement<1-F(1,100)
    print('displacement',displacement)
    shells(a)
    h=5*(a+sigma)/14
    k=1-a+sigma
    rim=F('.98')
    assert phi(rim)>h
    for t in (G,rim):
        assert phi(t)>=(t-G)/2
    aux=2*(a-gamma)
    haux=5*aux/14
    kaux=1-aux
    assert 0<haux<h and 0<kaux<1
    assert phi(kaux)>haux/2
    print("auxiliary",kaux,haux,'pin margin',phi(kaux)-haux/2)
    auxiliary(aux)
    ncircles=zcount+1-q0
    target=zcount+1-loss
    centers=[2+2*ncircles-3*target,6+9*ncircles+22*eps-11*target,
             1-target,ncircles-target]
    assert 0<zcount<ztrim and 0<ncircles<2
    assert max(centers)<0
    print('center excesses',*centers,'trim margin',ztrim-zcount)
    Frot=max(0,(gamma+3*G)/4,(2*a+2*gamma+7*G)/12,(gamma-a+2*G)/2)
    assert Frot==F('.459625')
    E=h/2
    q=k-E
    assert q0<q<G<C and 2*q>C+Frot and 0<k<1
    print('k h q F',k,h,q,Frot)
    print('danger / energy margins',q-q0,2*q-C-Frot)
    threshold(k,E,F('.38'))
    # A <= rim, E <= h, Lambda >= q suffice without a preliminary pin.
    T=F('.491')
    margins=(T-rim/2,q-T,T-h,3*q-1-3*h/2,q+2*T-1,2*q+9*T-4)
    assert min(margins)>0
    print('unpinned margins',*margins)
    assert 2*a-sigma-1<0 and (a-sigma)/2<h and 0<sigma<F(2,5)
    print('linear margins',1+sigma-2*a,h-(a-sigma)/2)
    dual(a,q,k)


if __name__=="__main__":
    assert __debug__
    powers(F(251,500))
