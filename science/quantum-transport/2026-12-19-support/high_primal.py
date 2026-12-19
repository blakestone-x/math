"""Near-maximal primal witnesses at reference heat and unrestricted heat. Standard Python."""
from decimal import Decimal as D, getcontext
from fractions import Fraction as F
from math import factorial
if not __debug__:raise RuntimeError('Use Python with assertions enabled.')
getcontext().prec=46
ZERO=D(0)
ONE=D(1)

def sample(x,t,d):
    assert abs(x)<=65 and abs(t)<=D('.40') and abs(d)<=D('.50')
    u=x.exp()
    a=1/(1+u)
    h=u/(1+u)
    b=t*x+d
    z=b/2
    for _ in range(24):
        assert abs(z)<=27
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

def direct_reference():
    lo=D('1.14455444091190547020')
    hi=lo+D('1e-20')
    def err(x):
        t=(-x).exp()
        return (1+t).ln()-x*t/(1+t)
    assert err(lo)>D('1e-23') and err(hi)<-D('1e-23')
    t=(-lo).exp()
    assert t<D('.32')
    Q=2*lo*(1+t).ln()-3*sum((-t)**k/(k*k) for k in range(1,61))
    print('Reference heat',Q,flush=True)
    assert abs(Q-D('1.520925068455434'))<D('4e-16')

def trial(q,p,v,lo,hi,prices):
    q,p,v,lo,hi=map(D,[q,p,v,lo,hi])
    def direct(y):
        j=1/(1+(v+y).exp())-1/(1+(v+2*y).exp())
        return 2*j,4*(v+y)*j,2*y*j
    i0,q0,c0=band(lo,hi,direct)
    R=q/2-p-c0
    for k,(t,d) in enumerate(prices):
        T=2-k
        t,d=D(t),D(d)
        allmoments=whole(t,d)
        cut=band(v+2*lo/T,v+2*hi/T,lambda x:sample(x,t,d))
        charge,heat,cost,_=[a-b for a,b in zip(allmoments,cut)]
        R-=T*cost
        n,u=((p/v-i0)/2,(q-q0)/4) if T==2 else (-p/v+i0,p-q+q0-v*i0)
        print('Heat',q,'contact',T,'errors',charge-n,heat-u,flush=True)
        assert abs(charge-n)<D('2e-12') and abs(heat-u)<D('2e-12')
    print('Reserve before moment restoration',R,flush=True)
    assert R>D('9e-10')

if __name__=='__main__':
    from sys import argv
    direct_reference()
    task=argv[1]
    assert task in ('matched','free')
    if task=='matched':
        trial('1.520925068455434','.431622963','2.1398607294','.353601775763063','6.973519799358132',
            [('.215878822833935','.175431844626297'),('-.335384575059728','-.275621175947252')])
    else:
        trial('1.73242166','.438541827','1.81306497','.367755665919896','11.407324946156198',
            [('.249205128121588','.208742870407190'),('-.375397435963593','-.327127784669335')])
