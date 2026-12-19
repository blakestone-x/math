"""Three-probe correction at exact Carnot deficit, using mpmath.

Finite-width calculations only. The leading coefficient is proved analytically.
The solver works with signed particle integrals and the three moment equations.
An independent pass reconstructs physical currents by direct quadrature.
"""
import mpmath as m

m.mp.dps = 180
R = m.mpf
F = lambda x: 1/(1+m.exp(x))
w = lambda x: F(x)*F(-x)
v = m.findroot(lambda x: x*m.tanh(x/2)-3, 3)
f = R('-1.547904587828160832')
r = R('0.290303162566490029')
C2 = R('8.9168636931798211286031767196530')
A0 = 6*m.sqrt(3)
A1 = 2*m.sqrt(2)*C2
Tstar = (R('6.75')*(A0*A1)**4/4**8)**(R(1)/9)
alpha = -(4*Tstar/A0)**2

def rule(n):
    nodes, weights = m.gauss_quadrature(n, 'legendre')
    return [((1+x)/2, q/2) for x,q in zip(nodes,weights)]

rule1, rule2 = rule(6), rule(16)

def simulate(TH, t):
    TC = R(1)
    g = 1/TC - 1/TH
    h = 1/(TH*g)
    E0 = TH*v
    V = (TH-TC)*v
    K = R(9)/8*(TH/TC)*(TH-TC)**2*v**3*w(v)
    L0 = 3*v/(2*h)
    L = -L0*(1-5*Tstar*t**2/18+t**3)
    B = L0*(4*Tstar/A1)**2
    scale = f/h
    G0 = w(v)*L0**2/2
    U0 = 3*L0/(2*alpha*B)

    # Ports are H0, H1, H2, C0, C1. Every productive edge goes from H to C.
    base = [v, v+B*t**4, v-B*t**4, v, v+L*t**9]
    slope = [h, h-B*(1+r)*t**4/scale, h-B*(1-r)*t**4/scale,
             h+1, h+1+alpha*t**4]
    assert min(slope[1],slope[2],slope[4])>h and max(slope[1],slope[2],slope[4])<h+1
    pairs = [(i,j) for j in (3,4) for i in range(3)] + [(4,3),(1,2),(0,1),(0,2)]
    edges = []
    for k,(i,j) in enumerate(pairs):
        d = slope[j]-slope[i]
        z0 = (base[i]-base[j])/d
        x0 = base[i]+slope[i]*z0
        length_scale = t**(9 if k<6 else 7)
        edges.append((z0,x0,d,length_scale,slope[i],slope[j]))

    def edge(data,q,G):
        z0,x0,d,b,si,sj = data
        # Positive length and signed displacement pick the correct side of each cut.
        s = m.sign(q/d)
        l = m.sqrt(2*G*t**18*abs(q/d)/w(x0))/b
        def current(u):
            y = s*b*u
            return (F(x0+si*y)*F(-x0-sj*y)*(-m.expm1(-d*y)))*b/(G*t**18)
        for _ in range(4):
            J = l*sum(c*current(u*l) for u,c in rule1)
            l += (q-J)/current(l)
        assert l>0
        m1 = s*b*l*l*sum(c*u*current(u*l) for u,c in rule1)
        return z0*q + m1, d*m1, sorted([z0,z0+s*l*b])

    def residual(U,W,Y,G,report=False):
        q0=1+t**2*17*Tstar/18
        qA=1-t**2*Tstar/6
        qR=1+t**2*25*Tstar/36
        qB=1-t**2*13*Tstar/12
        qs = [q0,qR+t*W,qR-t*W,qA,qB+t*U,qB-t*U,qA+2*qB,Y,
              qR+qB+t*(U+W)+Y,qR+qB-t*(U+W)-Y]
        Z,S,bands = zip(*(edge(data,q,G) for data,q in zip(edges,qs)))
        if report:
            return bands
        cold = sum(Z[3:6])-Z[6]
        hot1 = Z[1]+Z[4]+Z[7]-Z[8]
        hot2 = Z[2]+Z[5]-Z[7]-Z[9]
        return (cold/t**5, ((1+r)*hot1+(1-r)*hot2)/t,
                hot1, (1-t**9)*sum(S)/t**9-6*g*E0)

    sol = m.findroot(residual, (U0,-U0,2*r,G0), tol=R('1e-65'))
    bands = residual(*sol, report=True)
    sorted_bands = sorted(bands)
    gap = min(d[0]-a[1] for a,d in zip(sorted_bands,sorted_bands[1:]))
    assert gap>0

    # Independent integration, using the original states and direct Fermi differences.
    N = [R(0)]*5
    Q = [R(0)]*5
    S = R(0)
    for (i,j),(lo,hi) in zip(pairs,bands):
        for u,c in rule2:
            z = lo+u*(hi-lo)
            xi,xj = base[i]+slope[i]*z,base[j]+slope[j]*z
            charge = (F(xi)-F(xj))*c*(hi-lo)/g
            moment = (E0+z/g)*charge
            N[i]+=charge; N[j]-=charge
            Q[i]+=moment; Q[j]-=moment
            S+=(xj-xi)*charge
    assert N[0]>0 and Q[0]>0
    P = V*N[0]
    power = P/(K*t**18)
    deficit = 1-(P/Q[0])/(1-TC/TH)
    relerr = abs(deficit/t**9-1)
    balance = max(abs(data[i]) for data in (N,Q) for i in (1,2,4))/N[0]
    enterr = abs(S/(g*(Q[0]-E0*N[0]))-1)
    assert max(relerr,balance,enterr)<R('1e-20')
    return power,(6-power)/t**2,relerr,balance,enterr,gap/t**10


if __name__=='__main__':
    target = 9*Tstar
    g2 = 3*alpha/2 + 3*v*(4*Tstar/A1)**2/f -2*Tstar*m.sqrt(-alpha/3) + Tstar**2/96 - 3*Tstar**2/4
    e0,eA,eR,eB = R(17)/18, -R(1)/6, R(25)/36,-R(13)/12
    g2 -= R(3)/8*Tstar**2*(e0**2+eA**2+2*eR**2+2*eB**2)
    correction=target**2/8-2*g2
    print('target coefficient at t^4',m.nstr(correction,18),flush=True)
    print('TH/TC   t   loss/t^2    coefficient at t^4   gap/t^12',flush=True)
    for ratio in ('1.25','2','4'):
        for t in ('.001','.00001','.0000001'):
            t=R(t)
            ans = simulate(R(ratio),t)
            c=(target-ans[1])/t**2
            print(ratio,t,m.nstr(ans[1],16),m.nstr(c,15),m.nstr(ans[-1]/t**2,12),flush=True)
        assert abs(c-correction)<R('1e-5')
