"""Numerical finite-band diagnostics for third.md, using mpmath.

Widths are adjusted with Gauss integration and exact endpoint Jacobians.
An independent replay integrates each actual row of every permutation
with logarithm and dilogarithm antiderivatives. Not an interval proof.
"""
from mpmath import mp

mp.dps = 100
v = mp.findroot(lambda x: x*mp.tanh(x/2)-3, 3)
g = lambda x: 1/(4*mp.cosh(x/2)**2)
g0 = g(v)
def phi(f,r):
    return sum(k*u**2/mp.sqrt(g(v+f/u)) for u,k in
               ((1+r,1),(r-1,1),(r,mp.sqrt(2))))/mp.sqrt(f)

f, r = mp.findroot((lambda f,r: mp.diff(lambda s: phi(s,r), f),
                    lambda f,r: mp.diff(lambda s: phi(f,s), r)), (1.548,-.290))
C2 = 2*mp.sqrt(3*v*g0/2)*phi(f,r)
D3 = 4*(C2/12)**mp.mpf('1.5')
print('second-order C, third-order D', mp.nstr(C2,20), mp.nstr(D3,20))
nodes, weights = mp.gauss_quadrature(14,'legendre')
gauss = [((x+1)/2,y/2) for x,y in zip(nodes,weights)]


def trial(H, digit, s):
    # T_C=1. The four indices stand for H, 1, 2, C.
    c, h = 1-1/mp.mpf(H), 1/mp.mpf(H-1)
    U,V = H*v,(H-1)*v
    L0 = 3*c*U/2
    A,B = 3*g0*U/(2*c),g0/c**2
    R = C2/(2*mp.sqrt(L0))
    k = mp.sqrt(R/6)
    t = mp.mpf(2)**(-digit)
    d = 1-k*t**mp.mpf('.25') if s else 1+8*mp.sqrt(t)
    a = [0, -d*(1+r)*h/f, -d*(1-r)*h/f]
    b = [0, d, -d]
    intercept = [v+t*x for x in b]+[v]
    slope = [h+t*x for x in a]+[h+1]
    J0 = g0*t*t/2
    order = [2,0,1]
    pairs = [(i,3) for i in order]+[(0,1),(0,2),(1,2)]
    start = [(intercept[j]-intercept[i])/(slope[i]-slope[j]) for i,j in pairs]
    ret = [1+r,1-r,r]
    step = [t]*3+[mp.sqrt(t)*mp.sign(q/(a[j]-a[i])) for q,(i,j) in zip(ret,pairs[3:])]
    widths = mp.matrix([1]*3+[mp.sqrt(g0*abs(q)/(g(v+h*z)*abs(a[j]-a[i])))
                               for q,(i,j),z in zip(ret,pairs[3:],start[3:])])

    def density(i,j,z):
        x, y = (intercept[u]+slope[u]*z for u in (i,j))
        return mp.sinh((y-x)/2)/(2*mp.cosh(x/2)*mp.cosh(y/2)*J0)

    def adjust():
        # Three productive intervals, with late-current subtraction at
        # overlap, then the three independent return windows.
        out = mp.matrix(6,1)
        jac = mp.matrix(6,6)
        for n, (i,j) in enumerate(pairs):
            lo, hi = start[n], start[n]+step[n]*widths[n]
            def add_interval(src,left,right,sign,correction):
                charge = moment = 0
                for x,y in gauss:
                    z = left+(right-left)*x
                    amount = y*sign*(right-left)*density(src,j,z)
                    charge += amount
                    moment += amount*z
                edge = sign*step[n]*density(src,j,right)
                def add_row(index,value,derivative):
                    out[index] += value
                    jac[index,n] += derivative
                for row,ori in ((i,1),(j,-1)):
                    if row in (1,2):
                        add_row(2*row-2, ori*charge, ori*edge)
                        add_row(2*row-1, ori*moment, ori*right*edge)
                if j==3:
                    add_row(4,charge,edge)
                    if i==0 and not correction:
                        add_row(5,charge,edge)
            add_interval(i,lo,hi,mp.sign(step[n]),False)
            if s and n<2 and hi>start[n+1]:
                add_interval(order[n+1],start[n+1],hi,-1,True)
        out[4] -= 3
        out[5] -= 1
        return out,jac

    for _ in range(12):
        vec, jac = adjust()
        if mp.norm(vec) < mp.mpf('1e-55'):
            break
        widths -= mp.lu_solve(jac,vec)
    else:
        raise ArithmeticError('width solve did not converge')
    assert min(widths)>0
    end = [z+w*l for z,w,l in zip(start,widths,step)]
    assert all((end[i]>start[i+1])==bool(s) for i in (0,1))

    # Independent physical replay, explicitly assigning permutations.
    with mp.workdps(145):
        X = sorted(start+end)
        moments = [[0,0] for _ in range(4)]
        def prim(i,z):
            y = -mp.exp(-(intercept[i]+slope[i]*z))
            q = -mp.log1p(-y)/slope[i]
            return q, z*q+mp.polylog(2,y)/slope[i]**2
        cycles = 0
        for left,right in zip(X,X[1:]):
            z = (left+right)/2
            active = [i for i,(l,h) in enumerate(zip(start,end)) if (z-l)*(z-h)<0]
            perm = list(range(4))
            if len(active)==1:
                i,j = pairs[active[0]]
                perm[i],perm[j] = j,i
            elif len(active)==2:
                n,m = active
                assert s and m==n+1 and m<3
                i,j = order[n],order[m]
                perm[3],perm[i],perm[j] = i,j,3
                cycles += 1
            else:
                assert not active
            for i,j in enumerate(perm):
                if i==j:
                    continue
                terms = [prim(i,right),prim(i,left),prim(j,right),prim(j,left)]
                for ix,(a0,b0,c0,d0) in enumerate(zip(*terms)):
                    moments[i][ix] += a0-b0-c0+d0
        assert cycles==2*s
        assert max(abs(u) for i in (1,2) for u in moments[i]) < J0*t*mp.mpf('1e-28')
        J,Z = moments[0]
        assert abs(J/(3*J0)-1) < mp.mpf('1e-45')
        P,Q = V*J/c,U*J/c+Z/c**2
        tau = mp.sqrt(Q/A)
        delta = 1-P/(c*Q)
        K = 9*H*mp.mpf(H-1)**2*v**3*g0/8
        heat = (1+R*mp.sqrt(tau)/3-(Q-P/c)/(B*tau**3))/(tau**mp.mpf('.75')*2*k**3/3)
        eff = (P/(K*delta**2)-3+C2*mp.sqrt(delta))/(D3*delta**mp.mpf('.75'))
        return heat,eff


print('H s t=2^-n  heat term / directional term, deficit term / directional term')
for H in (2,5):
    for s in (0,1):
        for n in (24,48,72):
            heat, eff = trial(H,n,s)
            print(H,s,n,mp.nstr(heat,13),mp.nstr(eff,13),flush=True)
        assert max(abs(heat-s),abs(eff-s)) < mp.mpf('.02')
