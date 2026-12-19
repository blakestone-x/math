"""Directed rational upper bounds for all reciprocal routings in a five-dimensional box."""
from itertools import product
from math import lcm, factorial
from topology_check import F,P0,Q0,a,b,d,e,v,primal

Z = 10**45
A,B,C,D,L = map(F,(".23701319",".08795121","1.16290594","-.09217188",".05937004"))
TAIL = F(3,10**8)


def ex(x):
    assert abs(x) <= 64
    y = abs(x)/64
    s = u = F(1)
    for j in range(1,40):
        u *= y/j
        s += u
    low = (Z*s).__floor__()
    high = ((s+F(2,factorial(40)))*Z).__ceil__()
    for _ in range(6):
        low,high = low*low//Z,-((-high*high)//Z)
    if x<0:
        return Z*Z//high,-((-Z*Z)//low)
    return low,high


def occupation(i,s,G):
    low,high = ex(i-48*s)
    u,w = ex(s/G)
    for j in range(-48*G,48*G+1):
        # Complementary rounding for F=1/(1+exp(x)).
        yield Z*Z//(Z+high),-((-Z*Z)//(Z+low))
        low,high = low*u//Z,-((-high*w)//Z)


def edge(p, left, right):
    return max(0,p*(left[1]-right[0] if p >= 0 else left[0]-right[1]))


def bound(states,G,one_split=False):
    V,a0,b0,d0,e0 = states
    f = zip(occupation(V,F(1,2),G),occupation(a0,b0,G),
            occupation(d0,e0,G),occupation(V,F(1),G))
    coefs = [V*(1-2*L), -L/G, A,B/G,C,D/G]
    M = lcm(*(x.denominator for x in coefs))
    h0,h1,i0,i1,j0,j1 = (int(M*x) for x in coefs)
    full = short = long = 0
    for j,(h,fa,fb,c) in enumerate(f,-48*G):
        ph,pa,pb = h0+h1*j,i0+i1*j,j0+j1*j
        side = edge(ph-pb,h,fb)+edge(pa,fa,c)
        straight = edge(ph,h,c)+edge(pa-pb,fa,fb)
        other = edge(ph-pa,h,fa)+edge(pb,fb,c)
        top = max(side,straight,other)
        wt = 1 if abs(j)==48*G else 2
        full += wt*top
        if one_split:
            if j <= 8*G:
                wt = 1 if j in (-48*G,8*G) else 2
                short += wt*top
                long += wt*side
            if j >= 8*G:
                wt = 1 if j in (8*G,48*G) else 2
                short += wt*straight
                long += wt*top
    margin = L*Q0.hi + TAIL + F(5*96,12*G**2)
    return (margin+F(full,2*M*G*Z),margin+F(max(long,short),2*M*G*Z))


def interpolation():
    rho = F(1,100)
    # Use E[(a - logistic/(1-rho))^2] and an upper bound on absolute moments.
    c = 1/(1-rho)
    cost = F(0)
    for alpha,beta,external in [(v,F(1,2),True),(v,F(1),True),(a,b,False),(d,e,False)]:
        p0 = F(3,2)+2*external
        p1 = F(1,5)
        m1 = (alpha+c*F(14,10))/beta
        m2 = (alpha**2+c**2*F(33,10))/beta**2
        m3 = (alpha**3+3*alpha**2*c*F(14,10)+3*alpha*c**2*F(33,10)+12*c**3)/beta**3
        mass = c*F(26,25)/beta
        val = alpha**2*(p0+p1*m1)
        if not external:
            val += beta**2*(p0*m2+p1*m3)
        cost += mass*val*rho**2/2
    return cost


if __name__=="__main__":
    P = primal()
    point = [v,a,b,d,e]
    assert F(ex(F(-223,10))[1],Z)*4*23 < TAIL
    full,split = bound(point,8192,True)
    print("Power, unrestricted upper, split upper",P.brief(),float(full),float(split))
    print("Gains",float(P.lo/P0.hi-1),float(full/P0.lo-1))
    assert split < P.lo <= P.hi <= full
    assert split < F(".37036542") and full < F(".37038140")
    assert full < F("1.17080845")*P0.lo
    verts = [bound([z*F(n,100) for z,n in zip(point,w)],256)[0]
             for w in product([99,101],repeat=5)]
    cap = max(verts)+interpolation()
    print("Vertex cap, interpolation error, box cap, gain",float(max(verts)),
          float(interpolation()),float(cap),float(cap/P0.lo-1))
    assert cap < F(".377532") and cap < F("1.19341")*P0.lo
