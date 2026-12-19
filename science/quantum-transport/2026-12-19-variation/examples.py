"""Illustrative numerical examples. Separate from the exact checker. Requires mpmath."""
import mpmath as mp

mp.mp.dps=55
f=lambda x:1/(1+mp.exp(x))
L=lambda x:mp.log1p(mp.exp(-x))
D=lambda x:-mp.polylog(2,-mp.exp(-x))
def example(r,gamma):
    r=mp.mpf(r)
    s=1-r
    gamma=mp.mpf(gamma)
    a=2-gamma
    def obj(m,v):
        Y=(1+r)*m
        p=1+Y
        t=1+Y/r
        G=m*v*L(v)-D(v)
        J=(D(p*v)-r**2*D(t*v))/(1-r**2)
        Gv=(1+m)*L(v)-m*v*f(v)
        Jv=(-p*L(p*v)+r**2*t*L(t*v))/(1-r**2)
        return G+J,J,Gv+Jv,Jv
    def F(w,d,m):
        hw,_,fw,_=obj(m,w)
        hd,jd,fd,kd=obj(m,d)
        return fw,fd-a*kd,hd-a*jd-(1-a/2)*hw
    w,d,m=mp.findroot(F,(2.2,2.2+1.2*a,.57-.17*a))
    Y=(1+r)*m
    c=s/(1+Y)
    def moments(v,h,t):
        x0=v*Y
        H=lambda x:f(v+x)-f(v+x/r)
        def integ(k):
            return h*mp.quad(lambda x:H(x)*x**k,[0,x0])+t*mp.quad(lambda x:H(x)*x**k,[x0,mp.inf])
        I=integ(0)
        return s*v*I,v*I+integ(1)
    p,q=moments(w,1-a/2,0)
    P,Q=moments(d,1,a)
    assert Q>q and d>w and abs((P-p)-c*(Q-q))<mp.mpf('1e-44')
    print(' '.join(mp.nstr(t,11) for t in (r,gamma,m,c,w,d,q,Q,(Q-q)/a)))

if __name__=='__main__':
    print('r gamma m c w d q_minus q_plus gap/(2-gamma)')
    for r in ['.1','.5','.9']:
        for gamma in ['1.01','1.5','1.9','1.99','1.999']:
            example(r,gamma)
