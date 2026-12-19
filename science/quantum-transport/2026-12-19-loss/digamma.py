"""Independent diagnostic of the adverse fixed point, with no real-line quadrature.

Requires mpmath. Optionally pass the directory holding adverse.json and loss.json.
"""
from pathlib import Path
from functools import lru_cache
import json
import sys
import mpmath as m
if not __debug__:
    raise RuntimeError("Run with assertions enabled")
m.mp.dps=68
F=m.mpf


def read(path):
    return json.loads(path.read_text(), parse_float=F)


def gate(data):
    p,t,g=data['s']
    A=lambda x:g*m.fprod(x-k for k in t)
    B=lambda x:m.fprod(x-k for k in p)
    P=lambda x:B(x)+1j*A(x)
    roots=[]
    for a,b in data['root_centers'][0]:
        z=m.findroot(P,m.mpc(a,b))
        assert abs(z-m.mpc(a,b))<F('1e-9') and abs(P(z))<F('1e-60')
        roots.append(z)
    assert len(roots)==len(p)==len(t)==3 and min(abs(z-y) for i,z in enumerate(roots) for y in roots[:i])>F('1e-5')
    D=lambda x:B(x)**2+A(x)**2
    lower=[z if z.imag<0 else m.conj(z) for z in roots]
    residues=[(z,A(z)**2/m.diff(D,z)) for z in lower]
    q=g*g/(1+g*g)
    for x in (-64,-5,0,1,2,4,6,64):
        assert abs(q+2*m.re(sum(c/(x-z) for z,c in residues))-A(x)**2/D(x))<F('1e-61')
    return q,roots,residues


def solve(folder):
    row=read(folder/'loss.json')[0]
    bad=read(folder/'adverse.json')
    v=bad['v']
    assert row['v']==v==F('1.538')
    _,roots0,_=gate(row)
    q,roots,residues=gate(bad)
    for z,u in zip(roots,roots0):
        assert z.imag*u.imag>0
        shift=(z-u)/abs(u.imag)
        print('fractional center and signed-imaginary shift',m.nstr(shift,16))
        assert max(abs(shift.real),abs(shift.imag))<F('.01')
    phase=m.atan(bad['s'][2])-m.atan(row['s'][2])
    print('static phase',m.nstr(phase,16))
    assert abs(phase)<F('.01')
    # Compute mean transmission constants from the physical transfer functions.
    th=m.pi/4+m.atan(F('.005'))
    z=m.atan(F('.01'))
    def route(s):
        u=s*m.exp(1j*z)
        t=m.exp(-1j*z)
        return abs(m.sin(th)*m.cos(th)*(u-t))**2
    base=F('.98')*route(1)
    gain=F('.98')*(route(-1)-route(1))
    # Each row lists the coefficients for a constant and for s(x) itself.
    cross=(base,gain)
    direct=(F('.981')-base,-gain)
    leak=(F('.001'),F('0'))
    T={(0,1):leak,(0,2):cross,(0,3):direct,(1,2):direct,(1,3):cross,(2,3):leak}
    assert abs(sum(a for a,b in (cross,direct,leak))-F('.982'))<F('1e-60')
    # Unshifted physical energy, poles translated by 2v. Each tuple contains
    # primitive values whose differences give the two full-line currents.
    @lru_cache(None)
    def primitives(mu,temp):
        one=mu
        E=mu**2/2 + m.pi**2*temp**2/6
        charge=q*one
        energy=q*E
        for zz,c in residues:
            p=zz+2*v
            J=m.digamma(F('.5')+1j*(p-mu)/(2*m.pi*temp))+m.log(temp)
            charge+=2*m.re(c*J)
            energy+=2*m.re(c*(mu+p*J))
        return (one,E,charge,energy)
    def out(ma,ta,mb,tb):
        temps=(2,ta,tb,1)
        mus=(0,ma,mb,v)
        V=[primitives(mu,t) for mu,t in zip(mus,temps)]
        F0=[[0,0] for _ in range(4)]
        for (i,j),(a,b) in T.items():
            for k in (0,1):
                current=a*(V[i][k]-V[j][k])+b*(V[i][k+2]-V[j][k+2])
                if (i,j,k)==(1,2,1):
                    current+=F('.05')*(ta-tb)
                F0[i][k]+=current
                F0[j][k]-=current
        return F0
    def balances(*args):
        J=out(*args)
        return J[1]+J[2]
    a,b,c,d=row['center']
    start=(2*v-a/b,-1/b,2*v-c/d,-1/d)
    sol=m.findroot(balances,start,tol=F('1e-57'))
    ma,ta,mb,tb=sol
    y=[(ma-2*v)/ta,-1/ta,(mb-2*v)/tb,-1/tb]
    print('center',*[m.nstr(x,38) for x in y])
    for design in (row,bad):
        print('maximum box fraction',m.nstr(max(abs(u-r)/h for u,r,h in zip(y,design['center'],design['radius'])),16))
        assert all(abs(u-r)<h for u,r,h in zip(y,design['center'],design['radius']))
    assert 1<ta<2 and 1<tb<2
    print('muA TA muB TB',*[m.nstr(x,28) for x in sol])
    assert max(map(abs,balances(*sol)))<F('1e-55')
    curr=out(*sol)
    P=v*curr[0][0]
    Q=curr[0][1]
    bias=m.findroot(lambda z:m.log1p(m.exp(-z))-z/(1+m.exp(z)),F('1.14'))
    pstar=bias*m.log1p(m.exp(-bias))
    qstar=2*pstar-3*m.polylog(2,-m.exp(-bias))
    print('direct P Q',m.nstr(pstar,35),m.nstr(qstar,35))
    print('adverse P Q',m.nstr(P,35),m.nstr(Q,35))
    print('relative shortfall',m.nstr(1-P/pstar,20))
    assert F('.3162032668')<P<F('.3162061473')<pstar
    assert F('1.4732642467')<Q<F('1.4732704770')<qstar


if __name__=='__main__':
    solve(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent)
