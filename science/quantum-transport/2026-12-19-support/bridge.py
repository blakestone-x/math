"""Constant-slope supporting line through the exact matched saddle."""
from matched_saddle import *
from single_band import shift
from fractions import Fraction
rho=Box.of('0.0000002')
diff=Box(-rho.h,rho.h)
V0=v0+diff
T=t0+diff
D=d0+diff
E=e0+diff
S0=s0+diff
lam=(1-T+2*S0)/(2*(1+S0+(D-E)/V0))
lam0=Box.of('.06474287333')

def bound(B):
    return Box(0,max(-B.l,B.h))

def endpoint(v,t,s,d,e,l,h,sign):
    L=Y=fixed(l)
    X=H=fixed(h)
    for _ in range(9):
        mid=(L+X)//2
        if (sign*terms(v,t,s,d,e,Box(mid))[0]).h<0:L=mid
        else:X=mid
        mid=(Y+H)//2
        if (sign*terms(v,t,s,d,e,Box(mid))[0]).l>0:H=mid
        else:Y=mid
    W=curvature_term(v,t,s,d,e,Box(L),Box(H),sign)
    y=Box(L,H)
    B,Bv,By,f,k,z,C,Cp,w=terms(v,t,s,d,e,y)
    r=-(sign*Bv)/(sign*By)
    x=v+2*y
    e0=shift(x,s*x+e)
    j=k-1/(1+power(x+e0))
    Wvs=-x*(2*f-k+2*(f-k)*r)-(1+2*r)*x*j
    Bs=-x*(f-k+j)
    Wss=2*Bs*Bs/(sign*By)
    return W,Wvs,Wss

def bridge(n):
    assert bound(lam-lam0).h<fixed('5e-7')
    print('Supporting slope',lam)
    left,right=fixed('2.105'),fixed('2.175')
    # Direct interval certificates on coarser boxes.
    for i in range(7):
        L=Fraction(2105+10*i,1000)
        R=L+Fraction(1,100)
        interval_check(str(L),(L,R),('-.3357','-.3350'),('.2157','.2160'),('.175','.176'),('-.276','-.275'),('.32','.39','6.8','7.2'),10)
    top=[-2*S]*4
    for i in range(n):
        v=Box(left+(right-left)*i//n,left+(right-left)*(i+1)//n)
        s=S0+lam*(D-E)/(1-lam)*(1/v-1/V0)
        assert s.l>=fixed('-.3357') and s.h<=fixed('-.3350')
        lo=endpoint(v,T,s,D,E,'.32','.39',1)
        hi=endpoint(v,T,s,D,E,'6.8','7.2',-1)
        vv=hi[0]-lo[0]-2*p*(D-E)/(v*v*v)
        vs=Box.of(('0','.25'))+hi[1]-lo[1]
        ss=31+hi[2]+lo[2]
        sp=-lam*(D-E)/((1-lam)*v*v)
        spp=-2*sp/v
        assert bound(vs).h<fixed('.8') and ss.h<fixed('36') and bound(sp).h<fixed('.0075')
        # |E_s| <= (0.8+.0075*36)*.036 < .04, by stationarity at v*.
        out=vv+2*sp*vs+sp*sp*ss+spp*Box.of(('-.04','.04'))
        assert out.h<0,(i,vv,vs,ss,sp,spp,out)
        top=[max(x,y.h) for x,y in zip(top,[vv,bound(vs),ss,out])]
    print('Upper bounds vv, |vs|, ss, path curvature',*[z/S for z in top],'over',n,'cells')

def outer_bridge():
    from pathlib import Path
    import high_support as H
    F=H.F
    H.lam=F('.06474287333')
    H.target=F('.3331507')
    assert H.target+H.lam*F('1.52092508')+F('.0000005')*F('5.1')<F('.431622963')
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
        if L>=F('2.105') and U<=F('2.175'):continue
        panel=H.Sweep(L,U,h,k,s)
        leaves,score=panel.verify(L,U)
        assert type(score) is F
        total+=leaves
        points+=panel.samples
        top=max(top,score)
    assert left==6 and top<0
    print('Exterior large-voltage intercept',float(lim))
    print('Exterior cells, samples, largest score',total,points,float(top))

if __name__=='__main__':
    import sys
    bridge(128)
    if '--outer' in sys.argv:outer_bridge()
