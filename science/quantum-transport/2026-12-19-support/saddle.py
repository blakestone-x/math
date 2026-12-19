"""Exact local concavity and central-point checks. Run with assertions enabled."""
from single_band import Box,shift,power,interval_check,fixed,S

v0,s0,d0,e0=map(Box.of,('1.81306497','-.375397435963593','.208742870407190','-.327127784669335'))
p=Box.of(('.438541827','.43854186'))
radius=Box.of('0.00005')
u=Box(-radius.h,radius.h)
s,d,e=s0+u,d0+u,e0+u
t=1+2*s
v=Box.of(('1.811','1.815'))
def contact(x,r,f):
    z=power(-x)
    w=r*x+f
    ell=shift(x,w)
    j=z*(1-power(-ell))/((1+z)*(1+z*power(-ell)))
    g=z/((1+z)*(1+z))
    return z/(1+z),g,(w-ell)*j,(1+r)*j-(w-ell)*g

def terms(v,s,d,e,y):
    t=1+2*s
    b=(t-s)*v+d-e
    f,g,H,Hp=contact(v+y,t,d)
    k,l,C,Cp=contact(v+2*y,s,e)
    W=b*(f-k)-H-C
    Wv=(t-s)*(f-k)+b*(-g+l)-Hp-Cp
    Wy=b*(-g+2*l)-Hp-2*Cp
    return W,Wv,Wy,f,k,l,C,Cp,b

def curvature_term(v,s,d,e,l,h,sign):
    yy=Box(l.l,h.h)
    assert (sign*terms(v,s,d,e,Box.of(l))[0]).h<0
    assert (sign*terms(v,s,d,e,Box.of(h))[0]).l>0
    W,Wv,Wy,f,k,z,C,Cp,b=terms(v,s,d,e,yy)
    assert (sign*Wy).l>0
    r=-(sign*Wv)/(sign*Wy)
    return (1+s)*(2*f+2*(f-k)*r)+(Cp-b*z)*(1+2*r)

def certify(l,h,n):
    result=[]
    for i in range(n):
        v=Box(l+(h-l)*i//n,l+(h-l)*(i+1)//n)
        # Locate both roots using scalar endpoint tests over this price box.
        def bracket(x,y,sign):
            L=Y=fixed(x)
            X=H=fixed(y)
            for _ in range(12):
                mid=(L+X)//2
                if (sign*terms(v,s,d,e,Box(mid))[0]).h<0:L=mid
                else:X=mid
                mid=(Y+H)//2
                if (sign*terms(v,s,d,e,Box(mid))[0]).l>0:H=mid
                else:Y=mid
            return curvature_term(v,s,d,e,Box(L),Box(H),sign)
        L=bracket('.34','.40',1)
        H=bracket('11.2','11.6',-1)
        r=H-L-2*p*(d-e)/(v*v*v)
        assert r.h < fixed('-.01'),(i,n,L,H,r)
        result.append(r)
    print("Curvature upper",max(x.h for x in result)/S,"over",n,"cells")

def log_occ(x):
    z=power(-x)
    assert z.l>0 and z.h<fixed('.2')
    P=Box.of(1)
    A=Box.of(0)
    for k in range(1,22):
        P=P*z
        A+=((-1)**(k+1))*P/k
    return Box((A-P*z/22).l,A.h)

def corner(v,s,d,e):
    L=Box.of(('.36775566591','.36775566594'))
    H=Box.of(('11.40732494','11.40732496'))
    def B(x,sign):
        assert (sign*terms(v,s,d,e,Box(x.l))[0]).h<0
        assert (sign*terms(v,s,d,e,Box(x.h))[0]).l>0
        W,Wv,Wy,f,k,z,C,Cp,b=terms(v,s,d,e,x)
        return b*k+C
    i=2*(log_occ(v+L)-log_occ(v+H))-log_occ(v+2*L)+log_occ(v+2*H)
    ev=(1+s)*i+B(H,-1)-B(L,1)+p*(d-e)/(v*v)
    print("Central charge",i,"voltage derivative",ev)
    assert ev.l>fixed('-1e-8') and ev.h<fixed('1e-8')
    assert (1+s+(d-e)/v).l>fixed('.91')

if __name__=="__main__":
    interval_check('free',('1.811','1.815'),('-.3755','-.3753'),('.2490','.2494'),('.208','.209'),('-.328','-.326'),('.34','.40','11.2','11.6'),12)
    corner(v0,s0,d0,e0)
    certify(v.l,v.h,16)

def outer():
    # The compact interval is covered by the strict saddle bound.
    from pathlib import Path
    import high_support as H
    F=H.F
    H.lam=F(0)
    H.target=F('.438541827')
    s=F('-.355')
    t=1+2*s
    lim=(2*H.whole_high(H.scaled(t,H.P),0)+H.whole_high(H.scaled(s,H.P),0)+6*(t-s)*H.exp_hi(F(6)))/(1+s)
    assert lim<H.target
    left=F(0)
    total=points=0
    top=F(-1)
    for line in Path(__file__).with_name('free_prices.txt').read_text().splitlines():
        L,U,h,k,s=map(F,line.split())
        assert left==L<U<=6
        left=U
        if L>=F('1.811') and U<=F('1.815'):continue
        panel=H.Sweep(L,U,h,k,s)
        leaves,score=panel.verify(L,U)
        assert type(score) is F
        total+=leaves
        points+=panel.samples
        top=max(top,score)
    assert left==6 and top<0
    print('Exterior large-voltage bound',float(lim))
    print('Exterior cells, samples, largest score',total,points,float(top))

if __name__=="__main__":
    import sys
    if "--outer" in sys.argv:outer()
