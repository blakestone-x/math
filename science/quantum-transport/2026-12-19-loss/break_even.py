"""Exact electrical break-even at zero auxiliary heat for the adverse example."""
from fractions import Fraction as F
from math import factorial
from adverse import load, witness, weights, enclose, ALL
from integrate import S, NX, N, NODES, WEIGHTS, safe, gate, fermi, integers
from heat_intervals import Box, positive

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def evaluate(r):
    # Refined point in the small certified box. Its residual bounds its distance
    # to the true equilibrium via the previously checked contraction.
    v = r["v"]
    center = list(map(F, (
        "-1.208596169380692296887529082430",
        "-0.851229758899211673128017967125",
        "-1.679365030339732557219347518124",
        "-0.530202952268615495443116013931")))
    radius = F("1e-5")
    assert r["radius"] == [radius]*4
    assert all(abs(x-y)<radius for x,y in zip(center,r["center"],strict=True))
    old = enclose(r,True)
    assert all(b-a < 2*radius for a,b in old[4:])
    states = [(v,F(1,2)),(-center[0],-center[1]),(-center[2],-center[3]),(v,F(1))]
    assert all(abs(a)<2 and F(1,2)<=b<=1 for a,b in states)
    scale=10**30
    lines=[(integers(a,scale),integers(b,scale)) for a,b in states]
    p,z,g = r["s"]
    profile=([integers(x,1000) for x in p],[integers(x,1000) for x in z],integers(g,1000))
    constants = [(int(S*a),int(S*b)) for a,b in weights()]
    assert ALL==((0,2),(0,3),(1,2),(1,3),(2,3),(0,1))
    result=[0]*6
    count=0

    def panel(c,q):
        nonlocal count
        # center c/q, half-length 1/q, analytic disk radius 16/q
        if not safe(c,16,q,(profile,),()):
            panel(2*c-1,2*q)
            panel(2*c+1,2*q)
            return
        count+=1
        d=q*NX
        totals=[0]*6
        for t,weight in zip(NODES,WEIGHTS,strict=True):
            x=c*NX+t
            s,_=gate(x,d,*profile)
            f=[fermi(a*d+b*x,d*scale) for a,b in lines]
            J=[0]*4
            for e,(i,j) in enumerate(ALL):
                a,b=constants[e]
                prob=b+a*(S-s if e in (1,2) else s)//S
                flow=prob*(f[i]-f[j])
                J[i]+=flow
                J[j]-=flow
            for k in range(3):
                totals[2*k]+=weight*J[k]
                totals[2*k+1]+=weight*J[k]*x
        for k,m in enumerate(totals):
            result[k]+=m//(q*S*S*(d if k%2 else 1))

    for c in range(-125,126,2):
        panel(c,1)
    print("refined panels",count)
    assert N==28 and S==10**36 and count<10**5
    analytic=2*F(16,15)*(42*127)/16**N
    rounding=F((3*41000+28*3)*126,S)
    assert sum(F(61**j,factorial(j)) for j in range(151))>3*10**26
    tail=F(6*2*128,3*10**26)
    eps=F("6e-24")
    assert 252*(analytic+rounding)+F(count,S)+tail < eps
    values=[F(x,S) for x in result]
    leak=F(".05")*(1/states[1][1]-1/states[2][1])
    values[3]+=leak
    values[5]-=leak
    J=[Box(a-eps,a+eps) for a in values]
    adjusted=[sum((b*x for b,x in zip(line,J[2:],strict=True)),Box(F(0),F(0)))
              for line in r["Y"]]
    distance=10*max(max(abs(b.lo),abs(b.hi)) for b in adjusted[:4])
    print("equilibrium distance upper",float(distance))
    assert distance<F('2e-22')
    err=Box(-distance,distance)
    P=v*J[0]+adjusted[4]+err
    Q=2*v*J[0]+J[1]+adjusted[5]+err
    return P,Q


def fermi_aux(x):
    if x<=64:
        return positive(x)
    # All three positive auxiliaries are bounded by exp(-x).
    assert sum(F(64**j,factorial(j)) for j in range(151))>10**27
    return (Box(F(0),F("1e-27")),)*3


def direct(Q):
    # A dual heat price and a feasible finite window at a slightly higher bias.
    c=F(".01843429231152201711481817621")
    A=1/(2*c)
    B=1/c-1
    assert 27<A<28 and 53<B<55
    assert 4*29+2*56 < F(26**5,factorial(5))/100
    def slope(v):
        f,L,_=fermi_aux(v)
        _,La,_=fermi_aux(A*v)
        _,Lb,_=fermi_aux(B*v)
        return (1+c)*L-(1-2*c)*v*f-2*La+(1-c)*Lb

    lo=F("1.2024016916590870504792377")
    hi=F("1.2024016916590870504792378")
    assert 1<lo<hi and slope(lo).lo>0>slope(hi).hi
    assert positive(F(1))[1].hi<F(".31327")
    bound=((1-2*c)*hi*fermi_aux(lo)[1].hi - 3*c*fermi_aux(hi)[2].lo
           +4*c*fermi_aux(A*lo)[2].hi - c*fermi_aux(B*hi)[2].lo + c*Q.hi)
    v=F("1.202401691659087050481")
    _,L,D=fermi_aux(v)
    _,La,Da=fermi_aux(A*v)
    _,Lb,Db=fermi_aux(B*v)
    P0=v*(L-2*La+Lb)
    Q0=2*v*L+3*D-(v/c)*(2*La-Lb)-4*Da+Db
    assert Q0.hi<Q.lo and Q.hi<(2*v*L+3*D).lo and P0.lo>F(".31327")
    print("feasible heat slack lower",float(Q.lo-Q0.hi))
    return Box(P0.lo,bound)


def display(name,interval):
    assert 0<interval.lo<=interval.hi<2
    scale=10**24
    def form(x):
        return f'{x//scale}.{x%scale:024d}'
    print(name,form((scale*interval.lo).__floor__()),form((scale*interval.hi).__ceil__()))


if __name__=='__main__':
    bad=witness(load(0))
    P,Q=evaluate(bad)
    D=direct(Q)
    gap=P-D
    gap.inside(".000301260071922069179",".000301260071922069182")
    f0=gap/P
    f1=(gap-F(".0001"))/P
    f0.inside(".00095273746763413777",".00095273746763413779")
    f1.inside(".00063648664104580892",".00063648664104580894")
    assert F(".001")*P.lo>gap.hi
    for name,value in (("adverse gross",P),("adverse heat",Q),("direct frontier",D),
                       ("absolute margin",gap),("fraction at C=0",f0),("fraction at C=.0001",f1)):
        display(name,value)
