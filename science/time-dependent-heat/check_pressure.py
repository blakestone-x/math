"""Diagnostics for pressure-and-actuators.tex, Python 3.10+ standard library.

Finite identities, controlled error examples, and one manufactured solution.
None verifies the continuum theorem, the inverse-function radius or stability.
"""
from fractions import Fraction as Q
from math import cos, sin, pi, fsum, log1p, sinh
from itertools import product


def require(condition, name):
    if not condition:
        raise AssertionError(name)


def quadrature(n=14):
    # Gauss-Legendre rule on (0,1). Exact through degree 2*n-1
    # up to rounding. We check its monomials before use.
    nodes = []
    for j in range(1, n+1):
        x = cos(pi*(j-.25)/(n+.5))
        for _ in range(10):
            a, b = 1., x
            for r in range(2, n+1):
                a, b = b, ((2*r-1)*x*b-(r-1)*a)/r
            derivative = n*(x*b-a)/(x*x-1)
            x -= b/derivative
        nodes.append(((x+1)/2, 1/((1-x*x)*derivative**2)))
    for k in range(2*n):
        require(abs(fsum(w*z**k for z,w in nodes)-1/(k+1))<1e-13, 'quadrature')
    return nodes


def fields(x,z,t):
    # psi=(2+sin t) sin(2x) z^2 (1-z)^2, p=z(1+cos t) cos(2x).
    # Compute each velocity derivative directly from the two components.
    f = z*z*(1-z)**2
    d = 2*z-6*z*z+4*z**3
    dd, ddd = 2-12*z+12*z*z, -12+24*z
    a, at, c, s = 2+sin(t), cos(t), cos(2*x), sin(2*x)
    v, w = -a*s*d, 2*a*c*f
    vx, vz, wx, wz = -2*a*c*d, -a*s*dd, -4*a*s*f, 2*a*c*d
    lv, lw = a*s*(4*d-ddd), 2*a*c*(dd-4*f)
    px, pz = -2*z*(1+cos(t))*s, (1+cos(t))*c
    ut = (-at*s*d, 2*at*c*f)
    adv = (v*vx+w*vz, v*wx+w*wz)
    force = (ut[0]+adv[0]+px-NU*lv, ut[1]+adv[1]+pz-NU*lw)
    omega = wx-vz
    grad2 = vx*vx+vz*vz+wx*wx+wz*wz
    slice_error = grad2-omega**2-8*a*a*c*c*(d*d+f*dd)
    # For the smooth test G=omega^p, -grad_perp G=-p omega^(p-1) Delta u.
    return (v,w),(lv,lw),ut,adv,force,px,omega,slice_error


NU = .375


def manufactured():
    grid = [2*pi*j/24 for j in range(24)]
    volume = {power: [[],[],[],[]] for power in (1,3)}
    boundary = {power: [] for power in volume}
    for z,wt in quadrature():
        err = []
        for x,t in product(grid,repeat=2):
            u,lap,ut,adv,F,px,w,e = fields(x,z,t)
            err.append(e)
            for power,arrays in volume.items():
                coeff = power*w**(power-1)
                values = [NU*(lap[0]**2+lap[1]**2),
                          -(F[0]*lap[0]+F[1]*lap[1]),
                          -(ut[0]*lap[0]+ut[1]*lap[1]),
                          -(adv[0]*lap[0]+adv[1]*lap[1])]
                for dst,value in zip(arrays,values):
                    dst.append(wt*coeff*value/len(grid)**2)
        require(abs(fsum(err)/len(err)) < 1e-11,'slice identity')
    for z,nz in [(0,-1),(1,1)]:
        for x,t in product(grid,repeat=2):
            u,_,_,_,_,px,w,_ = fields(x,z,t)
            require(max(map(abs,u))<1e-13, 'wall traces')
            for power,B in boundary.items():
                B.append(nz*px*w**power/len(grid)**2)
    for power,arrays in volume.items():
        cost,input_work,time,adv = map(fsum,arrays)
        wall = fsum(boundary[power])
        scale = max(1.,abs(cost))
        require(max(abs(cost-input_work+wall),abs(time),abs(adv)) < 1e-11*scale,
                'signed wall identity')
        require(abs(wall)>1 and abs(cost-input_work-wall)>1, 'wrong sign control')
        print(f'FLOAT  G=omega^{power}   viscous {cost:.7f}   force {input_work:.7f}   wall {wall:.7f}')
    print('PASS   slice and signed wall identities, both wrong-sign controls rejected')


def harmonic():
    # Ratio of the gradient energy of a centered hyperbolic mode
    # to its squared norm. The odd mode is the larger of the two.
    for j in range(-8,9):
        k = 2.**j
        worst = 2*k*k*sinh(k)/(sinh(k)-k)
        require(worst <= 2*k*k+12+1e-5, 'harmonic estimate')
    print('FLOAT  harmonic mode estimate at 17 wavenumbers')


def masks():
    count=0
    for N in [1,2,3,10,20,40,80,160,320]:
        r = [Q(1,(j+1)**2)+Q(1,1+N) for j in range(N+1)]
        require(sum(r)<3 and all(a>b for a,b in zip(r,r[1:])), 'collar')
        require((1-16*Q(1,1024))/16-2*Q(1,1024)*sum(r)>Q(1,32), 'margin')
        for j,b in enumerate(r):
            require(1/b<=min((1+j)**2,1+N), 'speed envelope')
            require(Q(1,2**j)*b**-3 <= Q((1+j)**6,2**j), 'gradient sum')
            if j < N:
                require((16*2**N) % (32*2**j) == 0, 'common period')
            count += 1
    print(f'EXACT  {count} collar and dyadic period cases with positive load margin')
    # phi=30 q^2(1-q)^2 on [0,1] for testing the mask moments only.
    for a in [Q(1,2),Q(1,100),Q(1,10**6)]:
        mass = 30*(Q(1,3)-Q(1,2)+Q(1,5))
        moment = 900*(Q(1,5)-Q(4,6)+Q(6,7)-Q(4,8)+Q(1,9))/a
        require(mass==1 and moment==Q(10,7)/a,'mask moments')
    print('EXACT  stripe mask normalization and second moment at three widths')
    for j in range(1,201):
        H = 48*2.**j
        M = (1+j)**9
        require((1+j)**8*log1p(H)/M < 5.,'mean-square correction')
        for z in (0.,1./H,.125,.5,.75,1.):
            D=H*min(z,1-z)
            y=H*z*(1-z)
            ell=1+log1p(y)
            b=ell**2*(1+j)/(ell**2+1+j)
            peak=b**4*(1+y/M)/(1+y)
            require(.499999*D<=y<=D*(1+1e-14),'wall comparison')
            require(peak<=ell**8/(1+y)+(1+j)**4/M+1e-8,'peak')
    print('FLOAT  envelopes at 200 dyadic heights, including both walls')
    print('PASS   diagnostics only, no asymptotic or stability certification')


if __name__ == '__main__':
    manufactured()
    harmonic()
    masks()
