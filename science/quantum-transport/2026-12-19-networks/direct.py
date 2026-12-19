"""Optional numerical quadrature of the two-state family. No proof imports."""
from pathlib import Path
import json
import mpmath as mp

mp.mp.dps=45
F=lambda t:1/(1+mp.exp(t))
u=mp.findroot(lambda t:mp.log1p(mp.exp(-t))-t*F(t),1)
P0=u*mp.log1p(mp.exp(-u))
Q0=2*P0-3*mp.polylog(2,-mp.exp(-u))

def check(row):
    m=row['m']
    left,*end=map(mp.mpf,row['ends'])
    z=mp.mpf(row['z'])
    y=list(map(mp.mpf,row['state']))
    v,a,b,d,e=y
    hot=lambda x:F(v+x/2)
    cold=lambda x:F(v+x)
    A=lambda x:F(a+b*x)
    B=lambda x:F(d+e*x)
    currents=[]
    probe=[]
    for t in [0,1]:
        h=mp.quad(lambda x:x**t*(hot(x)-B(x)),[-30,-10,-4,0,z])
        c=mp.quad(lambda x:x**t*(cold(x)-A(x)),[-30,-10,-4,0,z])
        direct=mp.quad(lambda x:x**t*(hot(x)-cold(x)),[z,4,10,21])
        if m is not None:
            internal=m*mp.quad(lambda x:x**t*(B(x)-A(x)),[left,end[0]])
        else:
            crossing=(d-a)/(b-e)
            internal=crossing**t*mp.diff(lambda x:B(x)-A(x),crossing)*left**2/2
        currents.append(h+direct)
        probe.extend([h-internal,c+internal])
    P=v*currents[0]
    probe.append(2*P+currents[1]-Q0)
    err=max(map(abs,probe))
    print('branches',m if m else 'limit','gain %',mp.nstr(100*(P/P0-1),16),'error',mp.nstr(err,3))
    assert err<mp.mpf('1e-18')


if __name__=='__main__':
    for row in json.loads(Path(__file__).with_name('split.json').read_text()):
        check(row)


if __name__=='__main__':
    # Independent central differences using the signed smooth extension.
    mp.mp.dps=65
    d=json.loads(Path(__file__).with_name('split.json').read_text())[-1]
    x0=list(map(mp.mpf,d['state']))
    z=mp.mpf(d['z'])
    w=mp.mpf(d['ends'][0])
    F=lambda t:1/(1+mp.exp(t))
    u=mp.findroot(lambda t:mp.log1p(mp.exp(-t))-t*F(t),1)
    P0=u*mp.log1p(mp.exp(-u))
    Q0=2*P0-3*mp.polylog(2,-mp.exp(-u))
    def moment(a,b,t):
     s=a+b*t
     I=-mp.log1p(mp.exp(-s))
     W=s*I+mp.polylog(2,-mp.exp(-s))
     return mp.matrix([I/b,(W-a*I)/b**2])
    def gain_at(r):
     def solve(v,a,b,d,e,out=False):
        c=(d-a)/(b-e)
        def q(i,j,t,u):
          return moment(i,j,u)-moment(i,j,t)
        h=q(v,.5,-30,z)-q(d,e,-30,z)
        l=q(v,1,-30,z)-q(a,b,-30,z)
        j=(q(d,e,c,c+r*w)-q(a,b,c,c+r*w))/(r*r)
        p=h+q(v,.5,z,21)-q(v,1,z,21)
        if out:return 100*(v*p[0]/P0-1)
        return 2*v*p[0]+p[1]-Q0, *(l+j),*(h-j)
     x=mp.findroot(solve,x0,tol=mp.mpf('1e-30'))
     return solve(*x,out=True)
    r=mp.mpf('1e-9')
    a,b=gain_at(r),gain_at(-r)
    print('independent symmetric differences near the extension')
    print('gain',mp.nstr((a+b)/2,18),'loss',mp.nstr((b-a)/(2*r),18))
    assert mp.mpf('44.9608169')<(b-a)/(2*r)<mp.mpf('44.9608171')
