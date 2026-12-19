"""Independent high precision finite-deficit diagnostic for second-order.md.

Requires mpmath. This numerical replay is separate from the exact proof.
It solves all four balances plus the efficiency equation at equality.
"""
import mpmath as mp

mp.mp.dps = 78
v = mp.findroot(lambda x: x*mp.tanh(x/2)-3, 3)
g = lambda x: 1/(4*mp.cosh(x/2)**2)
g0 = g(v)
f = mp.mpf("1.547904587828160832")
r = mp.mpf("-0.290303162566490029")
constant = mp.mpf("8.9168636931798211286031767196530")
orders = (12,24)
rules = {n:list(zip(*mp.gauss_quadrature(n,"legendre"))) for n in orders}


def demo(TH, delta):
    TC = mp.mpf(1)
    c = 1/TC - 1/TH
    h = 1/(TH*c)
    V = (TH-TC)*v
    U = TH*v
    eta = mp.mpf("1.5")*c*U*delta/(1-delta)
    K = mp.mpf("1.125")*(TH/TC)*(TH-TC)**2*v**3*g0
    # Let both gaps close more slowly than the return-window scale.
    d = 1+mp.root(delta,4)
    F = f/h
    a = [0,-d*(1+r)/F,-d*(1-r)/F]
    slopes = [h+eta*q for q in a] + [h+1]
    assert min(slopes) > 0
    prefactor = g0*eta**2/2

    def evaluate(u,w,t,bB,kappa,n=12,report=False):
        b = [0,d,bB]
        y = [v+eta*x for x in b] + [v]
        charge = [mp.mpf(0)]*4
        moment = [mp.mpf(0)]*4
        entropy = mp.mpf(0)
        intervals = []
        s = 1-kappa*mp.sqrt(eta)
        assert s > 0

        def integrate(i,j,z0,length):
            nonlocal entropy
            z1 = z0+length
            intervals.append((min(z0,z1),max(z0,z1)))
            for point,weight in rules[n]:
                z = z0+length*(1+point)/2
                xi,xj = y[i]+slopes[i]*z, y[j]+slopes[j]*z
                fi,fj = 1/(1+mp.exp(xi)),1/(1+mp.exp(xj))
                J = (fi-fj)*weight*abs(length)/2
                charge[i] += J
                charge[j] -= J
                moment[i] += z*J
                moment[j] -= z*J
                entropy += (xj-xi)*J

        for i in range(3):
            integrate(i,3,eta*b[i]/(1-eta*a[i]),eta*s)
        for i,j,q in ((0,1,u),(0,2,w),(1,2,t)):
            da = a[j]-a[i]
            Z = -(b[j]-b[i])/da
            length = mp.sign(q/da)*mp.sqrt(eta*g0*abs(q)/(g(v+h*Z)*abs(da)))
            integrate(i,j,Z,length)
        residuals = [charge[1]/prefactor,charge[2]/prefactor,
                     moment[1]/prefactor,moment[2]/prefactor,
                     (entropy+mp.mpf(2)/3*eta*charge[3])/(g0*eta**mp.mpf("3.5"))]
        if not report:
            return tuple(residuals)
        intervals.sort()
        assert all(x[1]<y[0] for x,y in zip(intervals,intervals[1:]))
        I = charge[0]/c
        Q = U*I+moment[0]/c**2
        P = V*I
        assert Q>0 and I>0
        assert abs(P/Q/(1-TC/TH)-(1-delta)) < mp.mpf("1e-28")
        assert max(abs(value) for value in residuals) < mp.mpf("1e-20")
        coeff = P/(K*delta**2)
        loss = (3-coeff)/mp.sqrt(delta)
        return coeff,loss

    k0 = constant*mp.sqrt(d)/(6*mp.sqrt(mp.mpf("1.5")*c*U))
    solution = mp.findroot(evaluate,(1+r,1-r,r,-d,k0),tol=mp.mpf("1e-58"),maxsteps=25)
    return evaluate(*solution,n=24,report=True)


if __name__ == '__main__':
    print("TH/TC  delta   P/(K*delta^2)  (3-P/(K*delta^2))/sqrt(delta)")
    for ratio in ("1.25","2","4"):
        for deficit in ("1e-8","1e-12","1e-16"):
            coeff,loss = demo(mp.mpf(ratio),mp.mpf(deficit))
            print(ratio,deficit,mp.nstr(coeff,14),mp.nstr(loss,14))
        assert abs(loss-constant)<mp.mpf("0.0005")
