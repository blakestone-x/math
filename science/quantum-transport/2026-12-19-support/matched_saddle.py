"""Matched heat variant of saddle.py. Standard library, assertions enabled."""
from single_band import Box,power,interval_check,fixed,S
from saddle import contact,log_occ
v0,t0,s0,d0,e0=map(Box.of,('2.1398607294','.215878822833935','-.335384575059728','.175431844626297','-.275621175947252'))
p=Box.of(('.431622963','.431623000'))
r=Box.of('.00005')
u=Box(-r.h,r.h)
v=Box.of(('2.135','2.145'))
t,s,d,e=t0+u,s0+u,d0+u,e0+u

def terms(v,t,s,d,e,y):
    a=1-t+2*s
    w=(t-s)*v+d-e-a*y
    f,g,H,Hp=contact(v+y,t,d)
    k,l,C,Cp=contact(v+2*y,s,e)
    W=w*(f-k)-H-C
    Wv=(t-s)*(f-k)+w*(-g+l)-Hp-Cp
    Wy=-a*(f-k)+w*(-g+2*l)-Hp-2*Cp
    return W,Wv,Wy,f,k,l,C,Cp,w

def curvature_term(v,t,s,d,e,l,h,sign):
    yy=Box(l.l,h.h)
    assert (sign*terms(v,t,s,d,e,l)[0]).h<0
    assert (sign*terms(v,t,s,d,e,h)[0]).l>0
    W,Wv,Wy,f,k,z,C,Cp,w=terms(v,t,s,d,e,yy)
    assert (sign*Wy).l>0
    r=-(sign*Wv)/(sign*Wy)
    return (1+s)*(2*f+2*(f-k)*r)-(1-t+2*s)*k/2+(Cp-w*z)*(1+2*r)

def certify(l,h,n):
    result=[]
    for i in range(n):
        v=Box(l+(h-l)*i//n,l+(h-l)*(i+1)//n)
        def bracket(x,y,sign):
            L=Y=fixed(x)
            X=H=fixed(y)
            for _ in range(12):
                mid=(L+X)//2
                if (sign*terms(v,t,s,d,e,Box(mid))[0]).h<0:L=mid
                else:X=mid
                mid=(Y+H)//2
                if (sign*terms(v,t,s,d,e,Box(mid))[0]).l>0:H=mid
                else:Y=mid
            return curvature_term(v,t,s,d,e,Box(L),Box(H),sign)
        L=bracket('.32','.39',1)
        H=bracket('6.8','7.2',-1)
        r=H-L-2*p*(d-e)/(v*v*v)
        assert r.h < fixed('-.01'),(i,n,L,H,r)
        result.append(r)
    print("Curvature upper",max(x.h for x in result)/S,"over",n,"cells")

def corner(v,t,s,d,e):
    L=Box.of(('.35360177576','.35360177577'))
    H=Box.of(('6.97351979934','6.97351979938'))
    def B(x,sign):
        assert (sign*terms(v,t,s,d,e,Box(x.l))[0]).h<0
        assert (sign*terms(v,t,s,d,e,Box(x.h))[0]).l>0
        W,Wv,Wy,f,k,z,C,Cp,b=terms(v,t,s,d,e,x)
        return b*k+C-2*(1+s)*log_occ(v+x)+(1+t)*log_occ(v+2*x)/2
    ev=B(H,-1)-B(L,1)+Box.of(('.43162296413','.43162296414'))*(d-e)/(v*v)
    print("Central voltage derivative",ev)
    assert ev.l>fixed('-5e-10') and ev.h<fixed('5e-10')
    assert (1+s+(d-e)/v).l>fixed('.8754')
    assert (1+s+(d-e)/v).h<fixed('.87541')

def outer():
    from pathlib import Path
    import high_support as H
    F=H.F
    H.lam=F('.06474287333')
    H.target=F('.33315390')
    assert H.target+H.lam*F('1.52092508')<F('.431622963')
    s=F('-.33')
    t=H.up(1+2*s-2*H.lam*(1+s))
    assert 0<t<F('.3') and 0<=1-t+2*s<=2*H.lam*(1+s)
    lim=(2*H.whole_high(H.scaled(t,H.P),0)+H.whole_high(H.scaled(s,H.P),0)+6*(t-s)*H.exp_hi(F(6)))/(1+s)
    assert lim<H.target
    left=F(0)
    total=points=0
    top=F(-1)
    for line in Path(__file__).with_name('matched_prices.txt').read_text().splitlines():
        L,U,h,k,s=map(F,line.split())
        assert left==L<U<=6
        left=U
        if L>=F('2.135') and U<=F('2.145'):continue
        panel=H.Sweep(L,U,h,k,s)
        leaves,score=panel.verify(L,U)
        assert type(score) is F
        total+=leaves
        points+=panel.samples
        top=max(top,score)
    assert left==6 and top<0
    print('Exterior large-voltage intercept',float(lim))
    print('Exterior cells, samples, largest score',total,points,float(top))

if __name__=="__main__":
    import sys
    interval_check('matched',('2.135','2.145'),('-.3355','-.3352'),('.2157','.2160'),('.175','.176'),('-.276','-.275'),('.32','.39','6.8','7.2'),10)
    corner(v0,t0,s0,d0,e0)
    certify(v.l,v.h,32)
    if "--outer" in sys.argv:outer()
