"""Finite-gap numerical checks with mpmath 1.3.0. Proof is analytic."""
from mpmath import mp

mp.dps = 75
v = mp.findroot(lambda x:x*mp.tanh(x/2)-3,3)
V,U,c = v,2*v,mp.mpf("0.5")
F = lambda x: 1/(1+mp.exp(x))
K = mp.mpf("2.25")*v**3*F(v)*(1-F(v))
nodes,weights = mp.gauss_quadrature(32,"legendre")


def replay(L):
    a,s = mp.mpf(7)/30,mp.mpf(7)/10
    X = (-L/3,mp.zero)
    Y = (L,4*L/3)
    Z = (-10*L-L/1500,-10*L)
    band = (mp.zero,L)
    anchors = {"P":("C","H",(-3,-1)), "R":("H","C",(-3,-1))}
    states = {"H":(v,c), "C":(v,mp.one), "A":(v+c*a*L,c*(1+s)),
              "B":(v-c*a*L,c*(2-s))}

    def moments(pair,interval):
        lo,hi = interval
        (a,b),(d,e) = (states[i] for i in pair)
        I = D = mp.zero
        for x,w in zip(nodes,weights):
            y = lo+(hi-lo)*(x+1)/2
            dI = w*(hi-lo)*(F(a+b*y)-F(d+e*y))/2
            I += dI
            D += y*dI
        return mp.matrix([I,D])

    for probe,(reference,contact,J) in anchors.items():
        a0,b0 = states[reference]
        def residual(dx,dy):
            states[probe] = (a0+L**2*dx,b0+L**2*dy)
            return (moments(probe+reference,J)+moments(probe+contact,band))/L**2
        u,w = mp.findroot(residual,(0,0))
        residual(u,w)
        assert states[probe][1]>0

    def solve(pairs):
        e0,e1,e2 = [moments(pair,W) for pair,W in zip(pairs,(X,Y,Z))]
        return mp.lu_solve(mp.matrix([[e0[i],e1[i]] for i in (0,1)]),-e2)

    xA,yA = solve(["AH","AC","AH"])
    xB,yB = solve(["BC","BH","BC"])
    assert min(xA,xB,yA,yB)>0 and max(xA,xB,yA,yB)<1
    # Accumulate every physical terminal current, including both anchor bands.
    total = {name:mp.matrix(2,1) for name in states}
    for cycle,interval,t in [("HP",band,1), ("CR",band,1),
        ("PC",(-3,-1),1),("RH",(-3,-1),1),("HA",X,xA),("BC",X,xB),
        ("HB",Y,yB),("AC",Y,yA),("HACB",Z,1)]:
        for src,dst in zip(cycle,cycle[1:]+cycle[0]):
            total[dst] += t*moments(dst+src,interval)
    I,D = total["H"]
    err = max(mp.norm(total[k],mp.inf) for k in "ABPR")
    err = max(err,mp.norm(total["H"]+total["C"],mp.inf))/L**3
    assert err<mp.mpf("1e-45")
    P = V*I
    Q = U*I+D
    gap = D/Q
    ratio = P/(K*(gap/(1-gap))**2)
    assert ratio>2
    return (L,P,Q,gap,ratio,err)


if __name__ == "__main__":
    print("L, power, heat, Carnot deficit, power divided by K*(gap/(1-gap))^2, balance error/L^3")
    for exponent in (4,5,6):
        print(" ".join(mp.nstr(x,14) for x in replay(mp.mpf(10)**(-exponent))))
