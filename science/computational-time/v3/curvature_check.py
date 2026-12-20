"""Reproduce qubit curvature and pair-law examples. Python 3 with NumPy.

Gauss quadrature integrates eigenvalue and direction data independently of the
hyperbolic coupling proof. A second sampler runs the actual four-loop rule on
Haar QR proposals. Numerical checks do not prove strict monotonicity.
"""
import numpy as np
from numpy.polynomial.legendre import leggauss


def F(u, v, f):
    f0, f1, fm = f
    return f0*(1-u)*(1-v) + f1*u*v + fm*(u+v-2*u*v)


def ordering_fraction(f, n):
    # Uniform qubit effect in eigenvalues u>v has density proportional to (u-v)^2.
    # For two such effects X=(u,v), Y=(r,s), a necessary condition for Y>X
    # is r>u and s>v. If s>=u all directions work. If v<s<u<r, integrating
    # the uniform relative cosine gives (r-u)(s-v)/((r-s)(u-v)).
    nodes, weights = leggauss(n)
    nodes, weights = (nodes+1)/2, weights/2
    u = nodes[None, :]
    v = nodes[:, None]*u
    mass = (weights[None,:]*weights[:,None]*u*(u-v)**2 / F(u,v,f)**4).sum()
    # Quadrature on 0<a<b<c<d<1 with triangular Jacobian.
    w1, w2, w3 = (weights[:,None,None], weights[None,:,None], weights[None,None,:])
    t1, t2, t3 = (nodes[:,None,None], nodes[None,:,None], nodes[None,None,:])
    weight = w1*w2*w3*t2*t3**2
    numerator = 0
    for d, wd in zip(nodes, weights):
        c = d*t3
        b = c*t2
        a = b*t1
        # Labels (v,u,s,r) and (v,s,u,r) in order.
        total = (b-a)**2*(d-c)**2 / (F(b,a,f)*F(d,c,f))**4
        partial = (c-a)*(d-b)*(d-c)*(b-a) / (F(c,a,f)*F(d,b,f))**4
        numerator += wd*d**3*(weight*(total+partial)).sum()
    return 2*numerator/mass**2


def feedback(f, rng, proposals=150000):
    f = np.array(f,dtype=float)/max(f)
    delta = f.min()*0.95
    # Only the two columns of the Haar unitary that are used are needed.
    z = rng.normal(size=(proposals,4,2))+1j*rng.normal(size=(proposals,4,2))
    block = np.linalg.qr(z)[0][:,:2,:]
    E = block.conj().transpose(0,2,1)@block
    P = np.linalg.det(E).real
    Q = np.linalg.det(np.eye(2)-E).real
    keep = np.arange(proposals)
    for _ in range(4):
        passed = []
        while keep.size:
            now = rng.random(keep.size) < delta
            passed.append(keep[now])
            keep = keep[~now]
            toss = rng.random(keep.size)
            kind = np.where(toss<Q[keep],0,np.where(toss<Q[keep]+P[keep],1,2))
            keep = keep[rng.random(keep.size)<(1-f[kind])/(1-delta)]
        keep = np.concatenate(passed)
        # Restore proposal order. Concatenation groups by stopping time, which
        # can depend on the effect and should not determine subsequent pairing.
        keep.sort()
    k = len(keep)//2
    a = E[keep[:2*k:2]]
    b = E[keep[1:2*k:2]]
    return k, (np.linalg.det(a-b).real>0).mean()


def main():
    previous = 1
    for lam in (0.25, 0.5, 0.75, 1., 1.5, 2., 4.):
        f = (lam,lam,1.)
        p = ordering_fraction(f,32)
        low = ordering_fraction(f,24)
        assert abs(p-low)<2e-7, (lam,p,low)
        assert 0<p<previous
        previous = p
        if lam==1:
            assert abs(p-0.1)<1e-13
        asym = ordering_fraction((lam*1.3,lam/1.3,1.),32)
        assert abs(asym-p)<1e-8, (p,asym)
        print(f"lambda={lam:.2f} p={p:.10f} quadrature gap={abs(p-low):.2e} asymmetry gap={abs(asym-p):.2e}")
    rng = np.random.default_rng(19622026)
    for lam in (0.5,1.,2.):
        f = (lam,lam,1.)
        n,p = feedback(f,rng)
        predicted = ordering_fraction(f,24)
        se = np.sqrt(predicted*(1-predicted)/n)
        assert abs(p-predicted)<6*se
        print(f"lambda={lam:.2f} QR singlet loop n_pairs={n} p={p:.6f} predicted={predicted:.6f} MC_SE={se:.6f}")
    # Null-direction Hessian and curvature identities for random positive laws.
    for _ in range(300):
        f0,f1,fm = rng.uniform(.1,1,3)
        a,b,c = f0,2*(fm-f0),f0+f1-2*fm
        t = rng.uniform(.1,.9)
        r = rng.normal(size=3)
        r *= min(t,1-t)*rng.random()/np.linalg.norm(r)
        n = rng.normal(size=3)
        n /= np.linalg.norm(n)
        def profile(s):
            return a+b*(t+s)+c*((t+s)**2-np.sum((r+s*n)**2))
        assert abs(profile(.05)-2*profile(0)+profile(-.05))<2e-14
        assert abs(b*b-4*a*c-4*(fm**2-f0*f1))<1e-13
    print("Curvature and order checks passed")


if __name__=="__main__":
    main()
