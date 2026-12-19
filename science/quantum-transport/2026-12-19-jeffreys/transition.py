"""One rigorously profitable finite bias at q=1.066, and slope bounds. Standard Python."""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from math import factorial
if not __debug__:raise RuntimeError('Use Python with assertions enabled.')
getcontext().prec=46
ZERO=D(0)
ONE=D(1)

def sample(x,t,d):
    assert abs(x)<=65 and abs(t)<=D('.30') and abs(d)<=D('.20')
    u=x.exp()
    a=1/(1+u)
    h=u/(1+u)
    b=t*x+d
    z=b/2
    for _ in range(24):
        assert abs(z)<=21
        e=z.exp()
        R=h*e
        L=a/e
        err=(z-b)+(R-h)+(a-L)
        if abs(err)<D('1e-29'):break
        z-=err/(1+R+L)
    assert abs(err)<D('1e-29')
    j=a-1/(1+u*e)
    return j,x*j,z*j,(b-z)*j

def whole(t,d='0'):
    t,d=D(t),D(d)
    sums=[ZERO]*4
    for i in range(-6400,6401):
        for k,w in enumerate(sample(D(i)/100,t,d)):
            sums[k]+=w
    return [x/100 for x in sums]

# Exact interpolatory quadrature at 21 equally spaced points of [-1,1].
def weights():
    for j in range(-10,11):
        p=[F(1)]
        for k in range(-10,11):
            if k==j:continue
            q=[F(0)]*(len(p)+1)
            for i,w in enumerate(p):
                q[i]-=w*F(k,j-k)
                q[i+1]+=w*F(10,j-k)
            p=q
        a=sum(2*p[i]/(i+1) for i in range(0,len(p),2))
        yield D(a.numerator)/a.denominator
W=list(weights())
assert sum(map(abs,W))<2000

def band(a,b,f):
    n=int((b-a)*50)+1
    width=(b-a)/(2*n)
    assert 0<width<=D('.01')
    sums=None
    for i in range(n):
        center=a+(2*i+1)*width
        for j,w in enumerate(W):
            vals=f(center+(j-10)*width/10)
            if sums is None:sums=[ZERO]*len(vals)
            for k,x in enumerate(vals):sums[k]+=w*x
    return [x*width for x in sums]

def direct(y):
    h=1/(1+(v+y).exp())
    c=1/(1+(v+2*y).exp())
    j=h-c
    return 2*j,4*(v+y)*j,2*y*j

q=D('1.066')
p=D('.37273030')
v=D('3.11')
lo,hi=D('.33603923920853'),D('3.61623630635806')
if __name__=='__main__':
    up=whole('.2')[1]
    down=whole('-.3')[1]
    print('Slope checks',up,down,flush=True)
    assert up>D('.269') and down<D('-.760')
    t,s=D('.19727761'),D('-.28238690')
    p0=D('.37273019')
    R=q/2-p0-(t*q/2-2*whole(t)[3])-(s*(p0-q)-whole(s)[3])
    print('Zero-charge reserve upper test at p =',p0,R,flush=True)
    assert R<D('-2e-9')
    i0,q0,c0=band(lo,hi,direct)
    reserve=q/2-p-c0
    for T,t,d,lower,upper,i,u in [
        (2,'.158659936424712','.111588039510727',v+lo,v+hi,p/v-i0,q-q0),
        (1,'-.259782788154070','-.177791084282943',v+2*lo,v+2*hi,-p/v+i0,p-q+q0-v*i0)]:
        t,d=D(t),D(d)
        all_moments=whole(t,d)
        cut=band(lower,upper,lambda x:sample(x,t,d))
        n,h,c,_=[x-y for x,y in zip(all_moments,cut)]
        reserve-=T*c
        errors=n-i/T,h-u/T**2
        print('Contact',T,'dimensionless errors',*errors,flush=True)
        assert max(map(abs,errors))<D('1e-11')
    print('Uncorrected entropy reserve',reserve)
    assert reserve>D('3.6e-7')
