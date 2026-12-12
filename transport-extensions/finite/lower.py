"""Exact lower bounds using reflected cubic Hermite profiles. Python 3 only."""
from math import comb
from pathlib import Path
Z=10**14
G=10**18
D=Z*G
S=10**34
def ceil(n,d):
    if d<=0: raise ArithmeticError()
    return -(-n//d)
def gram(p):
    return sum(a*b*(420//(i+j+1)) for i,a in enumerate(p) for j,b in enumerate(p))
def derivative(p):return [i*v for i,v in enumerate(p) if i]
def mass(v):
    return [sum(v[i]*v[j] for i in range(4) for j in range(4) if i+j==h) for h in range(7)]
def segments(B):
    rows=[list(map(int,line.split())) for line in Path(__file__).with_name(f'lower{B}.txt').read_text().splitlines()]
    K=rows[0]; pts=rows[1:]
    assert min(K)>0 and all(len(p)==2*len(K)+1 for p in pts)
    assert not any(pts[0]) and pts[-1][0]==Z//2 and not any(pts[-1][2::2])
    for row,other in zip(pts,pts[1:]):
        h=other[0]-row[0]
        assert h>0
        q=[0]*7
        E=0
        for j,k in enumerate(K):
            a,b=row[1+2*j:3+2*j]
            c,d=other[1+2*j:3+2*j]
            p=[Z*a,h*b,3*Z*(c-a)-h*(2*b+d),2*Z*(a-c)+h*(b+d)]
            assert sum(p)==Z*c and sum(derivative(p))==h*d
            q=[l+r for l,r in zip(q,mass(p))]
            dp=derivative(p)
            num=(k*h)**4*gram(p)+2*(k*h*Z)**2*gram(dp)+Z**4*gram(derivative(dp))
            E+=ceil(2*S*num,420*k*k*h**3*Z*D**2)
        yield h,E,q
def certify(B,cuts=32):
    cells=list(segments(B))
    E=sum(row[1] for row in cells)
    # Replace E_true by this upper bound E/S in E_true/(E_true+b q).
    A=E*(2*cuts)**6 *D**2
    fac=B*B*S//2
    # Integrate the quadratic majorant for each subinterval using exact moments.
    J=45045 # divisible by all odd positive integers through 13
    R=0
    for h,_,q in cells:
        for m in range(cuts):
            # transform t=(2m+1+x)/(2*cuts). q has denominator D^2.
            v=[fac*sum(q[i]*comb(i,j)*(2*m+1)**(i-j)*(2*cuts)**(6-i)
                       for i in range(j,7)) for j in range(7)]
            a=A+v[0]
            v[0]=0
            d=a-sum(map(abs,v))
            if d<=0:raise ArithmeticError("subdivide more")
            M=sum(v[i]*(J//(i+1)) for i in (2,4,6))
            N=sum(v[i]*v[j]*(J//(i+j+1)) for i in range(1,7) for j in range(1,7) if (i+j)%2==0)
            R+=ceil(S*2*h*A*(J*a*d-M*d+N),Z*cuts*J*a*a*d)
    return E,R,S*10**6//R
if __name__=='__main__':
    if not __debug__:raise RuntimeError("enable assertions")
    for B in (100,1000):
        E,R,F=certify(B)
        print(B,"energy upper",E,"resistance upper",R,"both divided by",S,"Nu lower in millionths",F)
