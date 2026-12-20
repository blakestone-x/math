"""Integer enclosures for the two coupled triangle allocations.
Requires 2026-12-19-support on PYTHONPATH. Use Python 3 with assertions.
"""
from single_band import Box, fixed, power, proposal, residual, S
from matched_saddle import terms,v0,t0,s0,d0,e0
from math import exp
if not __debug__: raise RuntimeError('enable assertions')
B=Box.of
rad=fixed('.0000002')
v,t,s,d,e=[a+Box(-rad,rad) for a in (v0,t0,s0,d0,e0)]
one=B(1)
def shift(x,w):
    lo=Box(proposal(x.h/S,w.l/S)-10**15)
    hi=Box(proposal(x.l/S,w.h/S)+10**15)
    assert residual(Box(x.h),Box(w.l),lo).h<0,(x,w,lo)
    assert residual(Box(x.l),Box(w.h),hi).l>0,(x,w,hi)
    return Box(lo.l,hi.h)
def sign(x):
    return terms(v,t,s,d,e,(Box.of(x)-v)/2)[0]
left=B(('2.84705','2.84708'))
right=B(('16.08','16.10'))
assert sign(Box(left.l)).h<0 and sign(Box(left.h)).l>0
assert sign(Box(right.l)).l>0 and sign(Box(right.h)).h<0
def f(x):
    return 1/(1+power(x))
def param(h):
    return (t,d) if h else (s,e)
def body(x,h):
    a=(x+v)/2 if h else x
    r,p=param(h)
    ell=shift(a,r*a+p)
    z=a+ell
    j=(2*h-1)*(f(a)-f(z))
    return j,z*j,x*j
def derivative(x,h):
    a=(x+v)/2 if h else x
    r,p=param(h)
    ell=shift(a,r*a+p)
    z=a+ell
    fa=f(a);fz=f(z)
    ga=fa*(1-fa);gz=fz*(1-fz)
    dz=((1+r)+ga/gz)/((1+h)*(1+(1-fa)*power(ell)+fa*power(-ell)))
    j=(2*h-1)*(fa-fz)
    dj=(2*h-1)*(gz*dz-ga/(1+h))
    return dj,dz*j+z*dj,j+x*dj
def integrate(lo,hi,n,h):
    out=[B(0)]*3
    dx=(hi-lo)/n
    for i in range(n):
        a,b=[Box((lo.l*(n-j)+hi.l*j)//n,-(-(lo.h*(n-j)+hi.h*j)//n)) for j in (i,i+1)]
        m=(a+b)/2
        z=Box(a.l,b.h)
        for j,(u,w) in enumerate(zip(body(m,h),derivative(z,h))):
            out[j]+=dx*u+dx*dx*Box(w.l-w.h,w.h-w.l)/8
    return out
def moments():
    xh=-v-2*d/t
    xc=e/(-s)
    assert xh.h<fixed('-3.7') and xc.l>fixed('-.9')
    hot=integrate(xh,left,1000,1)
    cold=integrate(xc,left,600,0)
    neg=integrate(B(-32),xc,3800,0)
    tail=integrate(right,B(32),1500,0)
    err=Box(-fixed('.0000002'),fixed('.0000002'))
    sat=[a+b+err for a,b in zip(neg,tail)]
    for tag,row in zip(('HP','CP','CS'),(hot,cold,sat)): print(tag,*row,flush=True)
    return hot,cold,sat
def solve(z,h):
    # Float proposal only. R(a,z)=-residual(a,r*a+p,z-a).
    r,p=param(h)
    x=z/S
    slope=(r.l+r.h)/(2*S)
    b=(p.l+p.h)/(2*S)
    y=1/(1+exp(x));u=x
    for _ in range(10):
        f0=1/(1+exp(u))
        u-=((1+slope)*u+b-x-(f0-y)/(y*(1-y)))/(1+slope+f0*(1-f0)/(y*(1-y)))
    m=round(u*S)
    a=Box(m-10**17);b=Box(m+10**17)
    assert residual(a,r*a+p,Box(z)-a).l>0
    assert residual(b,r*b+p,Box(z)-b).h<0
    return Box(a.l,b.h)
def inverse(z,h):
    a=Box(solve(z.l,h).l,solve(z.h,h).h)
    r,p=param(h)
    ell=z-a
    fa=f(a);fz=f(z)
    den=1+r+(fa*(1-fa))/(fz*(1-fz))
    dx=(1+h)*(1+(1-fa)*power(ell)+fa*power(-ell))/den
    return (2*a-v if h else a),dx*(fa-fz)*(2*h-1)
def basis(k=200):
    out=[]
    for l,h,q in [(-5,20,[15,26,36,43,47,47,45,41,35,29,22]),(-50,-12,[25,33,45,60,78,100,122,141,151,139,94])]:
        l=B(l)/10;h=B(h)/10
        w=(h-l)/10
        prob=w*(2*sum(q)-q[0]-q[-1])/2
        avg=sum((w/6)*((l+i*w)*(2*a+b)+(l+(i+1)*w)*(a+2*b)) for i,(a,b) in enumerate(zip(q,q[1:])))/prob
        vals=[]
        for i,(a,b) in enumerate(zip(q,q[1:])):
            for j in range(k):
                y=Box(j*S//k,-(-(j+1)*S//k))
                z=l+w*(i+y)
                dens=(a+(b-a)*y)/prob
                xH,jH=inverse(z,1)
                xC,jC=inverse(z,0)
                assert xH.h<xC.l and xC.h<left.l and xH.h<left.l
                if l.l==fixed('-.5'):
                    assert xH.l>fixed('-3.5') and xC.h<fixed('2.85')
                else:
                    assert xC.h<fixed('-1.1')
                vals.append((z,dens,w/k,xH,xC,jH,jC))
        print('anchor mean',avg)
        out.append((avg,vals))
    return out
def inspect(sect,D,L,K,sgn):
    avg,vals=sect
    R=[B(0) for _ in range(3)]
    minlo=S;maxhi=0
    for z,p,dz,xH,xC,jH,jC in vals:
        a=p*(L+D*xH+(z-avg)*K)/(xC-xH)
        b=a+D*p
        for w,q in [(b,jH),(a,jC)]:
            y=(sgn*w)/(sgn*q)
            minlo=min(minlo,y.l);maxhi=max(maxhi,y.h)
        for i,x in enumerate((one,z,xC)):
            R[i]+=dz*x*a
    assert minlo>fixed('.28') and maxhi<fixed('.8')
    print('ratio',Box(minlo,maxhi))
    return R
def check(vals,mesh):
    hot,cold,sat=vals
    (a,_),(b,_)=mesh
    q,m,x=[u-w for u,w in zip(hot,cold)]
    D=(m-b*q)/(a-b)
    E=D-q
    L=B('.14');M=L+x
    print('D',D,E,'L',L,M)
    K=B(('.032','.041'));J=B(('.021','.031'))
    def other(sect,raw,D,L,K,E,M,mean,sign):
        paired=inspect(sect,D,L,K,sign)
        q0,m0,x0=[x-y for x,y in zip(raw,paired)]
        return (-E*x0-M*q0)/(m0-mean*q0)
    for target,value,bound in [
        (J,other(mesh[0],cold,D,L,K,E,M,b,1),B(('.0251','.0270'))),
        (K,other(mesh[1],sat,E,M,J,D,L,a,-1),B(('.0339','.0392'))),
    ]:
        assert target.l<bound.l<value.l and value.h<bound.h<target.h
        print('want',target,'mapped',value)
if __name__=='__main__':check(moments(),basis())
