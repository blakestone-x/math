"""Integer verification of elastic and probed one-pole examples.
Quadrature and contraction formulas adapted from ../2026-12-19-two-poles/certify.py.
"""
from fractions import Fraction as F
from math import factorial

if not __debug__:
    raise RuntimeError("Assertions must be enabled")


I=range(4)
S=10**30
B=10**8
G=10**14
h=8
N=96*h


def scaled(x,s):
    assert (x*s).denominator==1
    return int(x*s)


def fermi(a,b,j):
    # Ordered Taylor magnitudes for exp(-y), 0<=y<=1.
    x=a*h+b*j
    y=abs(x)
    den=128*h*G
    assert y<=den
    total=S
    term=S
    for k in range(1,34):
        term=term*y//(den*k)
        total+=(-1)**k*term
    assert 0<total<=S
    for _ in range(7):
        total=total*total//S
    f=S*total//(S+total)
    return f if x>=0 else S-f


def matrix_norm(A):
    return max(sum(map(abs,row)) for row in A)


def test(direct,cool=False):
    if direct:
        v=F(".92668968")
        A=124153233
        W=276090448
        r=-170936864
        states=[(v,F(".5"))]*3+[(v,F(1))]
    else:
        v=F("1.09")
        A=241000000
        W=198000000
        r=-3*B
        a,b,c,d=map(F,["1.20968684428740",".53053897463616",".81768582968798",".84754488767377"])
        if cool:
            v=F("1.11")
            W=193000000
            r=-310000000
            a,b,c,d=map(F,["1.22830359719218",".52980883228056",".83955658277152",".85038011472937"])
        radius=F(1,10**10)
        assert radius<a<2-radius and radius<c<2-radius
        assert F(".5")+radius<min(b,d)<=max(b,d)<1-radius
        states=[(v,F(".5")),(a,b),(c,d),(v,F(1))]
    assert 0<v<2 and 3*B>W>19*B//10
    states=[(scaled(u,G),scaled(w,G)) for u,w in states]
    flow=[0]*6
    deriv=[[0]*4 for _ in range(6)]
    for j in range(-N,N+1):
        X=B*j//h-A
        denom=(B*B+r*r)*(X*X+W*W)
        t=S*(B*X-r*W)**2//denom
        u=0 if direct else S*(B*W+r*X)**2//denom
        Tlist=[[0,u,0,t],[u,0,t,0],[0,t,0,u],[t,0,u,0]]
        f=[fermi(u,w,j) for u,w in states]
        g=[t*(S-t)//S for t in f]
        for i in range(3):
            for l in I:
                if i==l:
                    continue
                T=Tlist[i][l]
                assert 0<=T<=S
                for m in (0,1):
                    idx=2*i+m
                    weight=T*j**m
                    flow[idx]+=weight*(f[i]-f[l])
                    for node,sign in ((i,-1),(l,1)):
                        if node in (1,2):
                            for e in (0,1):
                                deriv[idx][2*node-2+e]+=weight*sign*g[node]*j**e
    flow=[F(t,S*S*h**(i%2+1)) for i,t in enumerate(flow)]
    J=[[F(t,S*S*h**(i%2+l%2+1)) for l,t in enumerate(u)] for i,u in enumerate(deriv)]
    J=J[2:]
    err=F(1,10**12)
    current,moment=flow[:2]
    if direct:
        assert v*(current-err)>F(".21799281600")
        assert F("1.4929")<moment-err+2*v*(current-err)
        assert moment+err+2*v*(current+err)<F("1.493")
        print("elastic center display",float(v*current),float(moment+2*v*current))
        print("elastic P above .21799281600, 1.4929 < heat < 1.493")
        return
    Y=[[F(x,10**8) for x in row] for row in [
        [-92790367,-14063872,-30302047,-11988451],
        [-13691979,-5310718,-6093788,-2548839],
        [-47836641,-10626687,-119294236,-24848154],
        [-21928977,-5244385,-25978298,-21802028],
    ]]
    if cool:
        Y=[[F(x,10**8) for x in row] for row in [
            [-92971369,-14056712,-30006533,-11827899],
            [-13706095,-5257762,-5996155,-2494179],
            [-47670461,-10504641,-120270721,-25295768],
            [-21712272,-5135236,-26376415,-21890900],
        ]]
    y=matrix_norm(Y)
    fixed=max(abs(sum(Y[i][j]*flow[2+j] for j in I)) for i in I)+y*err
    linear=[[int(i==l)-sum(Y[i][j]*J[j][l] for j in I) for l in I] for i in I]
    contraction=matrix_norm(linear)+y*(4*err+10000*radius)
    assert fixed+contraction*radius<radius and contraction<F(".01")
    dev=err+1000*radius
    lower=v*(current-dev)
    upper=moment+dev+2*v*(current+dev)
    if cool:
        assert lower>F(".2454409")
        assert upper<F("1.488244") and moment-dev+2*lower>0
        assert F(".2454409")>F("1.1259")*F(".21799281601")
        print("cooler switch center display",float(v*current),float(moment+2*v*current))
        print("contraction terms (rounded)",float(fixed),float(contraction))
        print("cooler switch P above .2454409, heat below 1.488244")
        print("gain over one-pole elastic bound exceeds 12.59%")
        return
    assert lower>F(".2456197")
    assert upper<F("1.520019") and moment-dev+2*lower>0
    assert F(".2456197")>F("1.1267")*F(".21799281601")
    print("switch center display",float(v*current),float(moment+2*v*current))
    print("contraction terms (rounded)",float(fixed),float(contraction))
    print("switch P above .2456197, heat below 1.520019")
    print("gain over one-pole elastic bound exceeds 12.67%")


if __name__=="__main__":
    assert B%h==0 and factorial(34)>S
    assert sum(F(48**j,factorial(j)) for j in range(100))>10**20
    test(True)
    test(False)
    test(False,True)

    # Constants in the uniform elastic certificate.
    target=F(".21799281600")
    assert F(1,4)*F(".7")<target
    assert sum(F(".7")**j/factorial(j) for j in range(5))>2
    assert F("2.5")<target*sum(F("2.5")**j/factorial(j) for j in range(10))
    assert F("2.5")*(F(10,2)+F("1.5")*F("2.5")**2)<target*170
    # Bernoulli, real log and arctangent truncation constants.
    assert F(3617,510)/(16*12**16)<F(3e-18)
    assert 2*F(1,3)**37/(37*(1-F(1,9)))<F(1e-17)
    assert 2*F(.42)**45/45<F(1e-17)
    # Trigamma bounds for |d_bb I|, zeta(3) from first four terms and an integral.
    zeta=sum(F(1,j**3) for j in range(1,5))+F(1,32)
    assert F(3,2)*F("3.142")<5
    assert 2*F(5,4)*14*zeta/(4*F("3.14")**2)<F(1.1)
    print("elastic constants verified")
