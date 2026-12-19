"""Independent high-precision diagnostics of the one-ppm switch comparison.

Requires Python 3.11+ and mpmath. Place beside witness.json or supply
its path as the first argument. No imports from other research scripts.
This is a numerical cross-check. The rational certificate is separate.
"""
from pathlib import Path
import json
import sys

from mpmath import mp

if not __debug__:
    raise RuntimeError('Run with assertions enabled')

mp.dps = 88
f = mp.mpf
one = f(1)
J = mp.j


def pretty(x):
    return mp.nstr(x,24)


def load(path):
    row = json.loads(Path(path).read_text())
    a, b = [[f(x)/10**8 for x in row[k]] for k in ('a','b')]
    c,h = [f(row[k])/10**8 for k in ('c','h')]
    targets = [mp.mpc(f(x)/10**40,f(y)/10**40) for x,y in row['centers']]
    assert len(a)==len(b)==9 and len(targets)==11
    return a,b,c,h,targets


def direct(a,b,c,h):
    # Direct integration on the half-line, folded by inversion exterior
    # to [0,1]. No root disks, residues or complex arithmetic enter here.
    def W(z):
        t = z*z
        p = z*(t-h)*mp.fprod(t-1+j*(t+1) for j in a)
        q = c*mp.fprod(1-t+k*(1+t) for k in b)
        return q*q/(p*p+q*q)
    cuts = sorted([f(0),mp.sqrt(h),one]+[mp.sqrt((1-j)/(1+j)) for j in a+b])
    def moments(size):
        nodes,weights = mp.gauss_quadrature(size,'legendre')
        mass,second = [],[]
        for left,right in zip(cuts[:-1],cuts[1:]):
            width = right-left
            for t,w in zip(nodes,weights):
                x = left+width*(1+t)/2
                y = 1/x
                inner, outer = W(x),y*y*W(y)
                mass.append(w*width*(inner+outer))
                second.append(w*width*(x*x*inner+y*y*outer))
        return mp.fsum(mass),mp.fsum(second)
    coarse = moments(48)
    m0,m2 = moments(80)
    difference = max(abs(u-v) for u,v in zip(coarse,(m0,m2)))
    assert difference < f('1e-32'),difference
    scale = mp.sqrt(3*m2/m0)
    loss = 10**6*(1-m0/(2*scale))
    print('direct moment grids, largest difference',mp.nstr(difference,4))
    print('M0',pretty(m0),'  M2',pretty(m2))
    print('width scale',pretty(scale),'  loss ppm',pretty(loss))
    assert f('.995') < loss < f('.997')
    return W,scale,loss


def add(p,q):
    return [a+b for a,b in zip(p+[0]*max(0,len(q)-len(p)),
                               q+[0]*max(0,len(p)-len(q)))]


def mul(p,q):
    r = [f(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            r[i+j] += x*y
    return r


def derivative(p):
    return [k*x for k,x in enumerate(p) if k]


def roots(p):
    z = mp.polyroots(p[::-1],maxsteps=2000,extraprec=300)
    assert len(z)==len(p)-1
    assert max(abs(mp.polyval(p[::-1],x)) for x in z)<f('1.e-65')
    return z


def spectral(a,b,c,h,targets):
    # Recompute all roots without seeds. For A_- the upper roots of
    # P-iQ contribute delay. The reflected lower roots of P-iQ supply A_+.
    p,q = [0,-h,0,one],[c]
    for j,k in zip(a,b):
        p = mul(p,[j-1,0,1+j])
        q = mul(q,[1+k,0,k-1])
    all_minus = roots(add(p,[-J*x for x in q]))
    halves = {-1:[],1:[]}
    for z in all_minus:
        if z.imag>0:
            halves[-1].append(z)
        else:
            halves[1].append(mp.conj(z))
    assert len(halves[-1])==11 and len(halves[1])==10
    for sign,zs in halves.items():
        for z in zs:
            assert min(abs(x+mp.conj(z)) for x in zs)<f('1.e-70')
            assert z.imag>0
        assert max(abs(mp.polyval(p[::-1],z)/mp.polyval(q[::-1],z)+sign*J)
                   for z in zs)<f('1.e-55')
    errors = [min(abs(z-t) for z in halves[2*(j%2)-1]) for j,t in enumerate(targets)]
    print('maximum distance from supplied centers',mp.nstr(max(errors),7))
    assert max(errors)<f('1.e-39')
    return p,q,halves


def kernel(x,zs):
    return mp.fsum(2*z.imag/abs(x-z)**2 for z in zs)


def peak(zs):
    # Pair reflected zeros. The delay is p(y)/q(y), y=x^2, on x>=0.
    # Find all numerical roots of p'q-pq' and include y=0, with the
    # endpoint at infinity giving zero delay.
    p,q = [],[1]
    for z in zs:
        u,v = z.real,z.imag
        r = u*u+v*v
        if abs(u)<f('1.e-70'):
            pn,qn = [2*v],[v*v,1]
        elif u>0:
            pn,qn = [4*v*r,4*v],[r*r,2*(v*v-u*u),1]
        else:
            continue
        p,q = add(mul(p,qn),mul(pn,q)),mul(q,qn)
    assert len(q)==len(zs)+1
    critical = roots(add(mul(derivative(p),q),[-t for t in mul(p,derivative(q))]))
    assert all(z.imag==0 or abs(z.imag)>f('1.e-20') for z in critical)
    xs = [f(0)]+[mp.sqrt(z.real) for z in critical if z.imag==0 and z.real>0]
    D,x = max((kernel(x,zs),x) for x in xs)
    assert x>0 and abs(mp.diff(lambda y:kernel(y,zs),x))<f('1.e-60')
    assert mp.diff(lambda y:kernel(y,zs),x,2)<0
    return D,x,len(xs)-1


def matrix_test(p,q,halves,x,W):
    # Differentiate the actual four-port amplitudes. Recover the proper
    # delays as eigenvalues, checking signs against the two kernel sums.
    all_upper = halves[1]+halves[-1]
    def amplitudes(z):
        den = p[-1]*mp.fprod(z-mp.conj(u) for u in all_upper)
        return J*mp.polyval(q[::-1],z)/den,mp.polyval(p[::-1],z)/den
    def scatter(diag,off):
        return mp.matrix([[0,0,diag,off],[0,0,off,diag],
                          [diag,off,0,0],[off,diag,0,0]])
    a,b = amplitudes(x)
    S = scatter(a,b)
    dS = scatter(*(mp.diff(lambda t:amplitudes(t)[k],x) for k in range(2)))
    assert abs(abs(a)**2-W(x))<f('1.e-55')
    assert mp.norm(S.H*S-mp.eye(4))<f('1.e-55')
    Q = -J*S.H*dS
    assert mp.norm(Q.H-Q)<f('1.e-55')
    expected = sorted([kernel(x,zs) for zs in halves.values()]*2)
    delays = mp.eighe(Q,eigvals_only=True)
    assert max(abs(u-v) for u,v in zip(delays,expected))<f('1.e-55')
    for sign,zs in halves.items():
        eigenvalue = lambda t:amplitudes(t)[1]+sign*amplitudes(t)[0]
        d = mp.im(mp.diff(eigenvalue,x)/eigenvalue(x))
        assert abs(d-kernel(x,zs))<f('1.e-55')


def checks(a,b,c,h,targets,W,scale):
    p,q,halves = spectral(a,b,c,h,targets)
    peaks = []
    tests = [f(0), f('.37'), f('.999'), one, f('1.003'), f('1.4'),f(3)]
    for sign,zs in halves.items():
        D,z,count = peak(zs)
        peaks.append(D*scale)
        tests.extend((z,-z))
        print('A%s'%('+' if sign>0 else '-'),'positive stationary points',count,
              'peak',pretty(D*scale),'normalized |x|',pretty(z/scale))
    for x in tests:
        matrix_test(p,q,halves,x,W)
    print('four-port phase derivatives and eigenvalues match at',len(tests),'energies')
    assert max(peaks)<f('1640.05')
    return max(peaks)


def optimal(n,nodes,weights):
    # Independent elliptic forms. Differentiate the Cauchy representation
    # at 1 and compare against the power identity. The probability scale
    # of this optimizer is already standardized.
    rho = mp.sqrt(f(n)/2)
    nome = mp.exp(-mp.pi*rho)
    m = (mp.jtheta(2,0,nome)/mp.jtheta(3,0,nome))**4
    kappa = 4*m*mp.sqrt(1-m)/(2-m)**2
    K = mp.ellipk(m)
    assert abs(mp.ellipk(1-m)/K-rho)<f('1.e-70')
    power = mp.pi/((2-m)*K)*(mp.ellipe(1-m)-rho*mp.ellipe(m)
                                 +rho*K*(2-3*m)/(2-m))
    rmax = mp.sqrt(-mp.log(kappa))
    A0=A1=I0=I1=f(0)
    for t,w in zip(nodes,weights):
        r = rmax*(1+t)/2
        u = kappa*mp.exp(r*r)
        val = w*rmax*r*u*mp.sqrt(-mp.expm1(-r*r))*mp.ellipk(1-u*u)
        A0+=val
        A1+=u*val
        theta = mp.pi*(1+t)/4
        v = mp.cos(theta)**2
        val = w*mp.pi/4*mp.sin(theta)**2*mp.ellipk((kappa*v)**2)
        I0+=val
        I1+=v*val
    gamma = (2/mp.pi)*(A0+(n-1)*kappa*I0)
    slope = -gamma-(4/mp.pi)*(A1/kappa+(n-1)*kappa*I1)
    assert 0<gamma<mp.pi/2
    mismatch = abs(-mp.pi*kappa*slope/4-power)
    assert mismatch < f('1.e-32'),mismatch
    edge = mp.sin(gamma)/kappa+abs(slope)/2
    loss = 10**6*(1-power)
    if n>=21:
        assert edge>2693 and kappa<f('.0006073') and loss<1
    else:
        assert loss>1
    print('n=%2d'%n,'loss ppm',pretty(loss),'edge delay',pretty(edge),
          'power mismatch',mp.nstr(mismatch,3))
    return edge


def main():
    source = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('witness.json')
    a,b,c,h,centers = load(source)
    W,scale,loss = direct(a,b,c,h)
    peak_value = checks(a,b,c,h,centers,W,scale)
    nodes,weights = mp.gauss_quadrature(128,'legendre')
    edges = {n:optimal(n,nodes,weights) for n in (20,21,22,30,60)}
    print('relative saving vs n=21 edge evaluation, percent',
          pretty(100*(1-peak_value/edges[21])))
    print('PASS independent floating-point checks, no interval guarantees')


if __name__=='__main__':
    main()
