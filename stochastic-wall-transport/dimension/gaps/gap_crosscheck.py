"""Independent primal and dual checks. Run beside the three JSON witnesses."""
from fractions import Fraction
from math import ceil, floor, isqrt, comb, lcm
from itertools import product
from pathlib import Path
import json
F=Fraction

U = 10**60
pairs = [(i,j) for i in range(4) for j in range(i,4)]

def gram(polys):
    def inner(p,q):
        result = 420*sum(Fraction(a*b,i+j+1) for i,a in enumerate(p)
                         for j,b in enumerate(q))
        assert result.denominator == 1
        return result.numerator
    return [[inner(p,q) for p in polys] for q in polys]

def der(polys):
    return [[j*a for j,a in enumerate(p) if j] for p in polys]

basis = [[1,0,-3,2],[0,1,-2,1],[0,0,3,-2],[0,0,-1,1]]
mass, slope, bend = map(gram,(basis, der(basis), der(der(basis))))

def scalar(cells,D,t,loss):
    # t=k^2. Replace the constant term t^2 by t^2-loss.
    constant = (t*t-loss)*G**2
    neg = [j for j,(_,g) in enumerate(cells) if constant<t*g*g]
    if not neg:
        return True
    x=y=z=0
    den = G**2*D**4
    for j,(d,g) in enumerate(cells):
        # A/den=2tL^2 and C/den=(t^2-loss-tg^2)L^4, L=d/D.
        A = 2*t*G**2*d*d*D**2
        C = (constant-t*g*g)*d**4
        H = 97*den+min(0,C)
        if H<=0:
            return False
        b0, b1, b2 = C*(H-2*C), A*H, den*H-2*A*A
        divisor = H*den*d**3
        a,b,c,e,f,l,n,p,q,r = [
            U*d**(i%2+k%2)*(b0*mass[i][k]+b1*slope[i][k]+b2*bend[i][k])//divisor
            -3*(i==k) for i,k in pairs]
        if j:
            a+=x
            b+=y
            f+=z
            if a<=0:
                return False
            f-=b*b//a+3
            l-=b*c//a
            n-=b*e//a
            p-=c*c//a+3
            q-=c*e//a
            r-=e*e//a+3
            if f<=0:
                return False
            p-=l*l//f+2
            q-=l*n//f
            r-=n*n//f+2
        x,y,z=p,q,r
        if j>=neg[-1] and x>0 and x*z>y*y:
            return True
    return min(x,z)>=0

Z, Y, G, P = 10**12, 10**20, 10**8, 10**25
weights = [41,216,27,272,27,216,41]
if not __debug__:
    raise RuntimeError("Run with assertions enabled")
for power in range(7):
    assert sum(w*F(i,6)**power for i,w in enumerate(weights))/840 == F(1,power+1)

def diff(ctrl):
    degree = len(ctrl)-1
    return [degree*(y-x) for x,y in zip(ctrl,ctrl[1:])]

def sample(ctrl,i,h):
    # Bernstein evaluation at i/h, scaled by h^degree.
    n=len(ctrl)-1
    return sum(c*comb(n,j)*i**j*(h-i)**(n-j) for j,c in enumerate(ctrl))

def multiply(x,y):
    out=[0]*(len(x)+len(y)-1)
    for i,a in enumerate(x):
        for j,b in enumerate(y):
            out[i+j]+=a*b
    return out

def mean(q):
    h=lcm(*range(1,len(q)+1))
    return F(sum(v*(h//(i+1)) for i,v in enumerate(q)),h)

def reciprocal_bound(q,base):
    # Q=q/base>=1. Integrate the first six Taylor terms around its
    # left endpoint; the remaining sixth power is multiplied by 1/Q <= 1.
    power=[1]
    total=0
    for order in range(6):
        total+=mean(power)*F(base,q[0]**(order+1))
        power=multiply(power,[0]+[-x for x in q[1:]])
    return total+mean(power)/q[0]**6

def run(dim,B,N,stretch,upper_target,lower_target):
    path=Path(__file__).with_name(f"dim{dim}-{B}.json")
    z,[vec],scale,[row]=json.loads(path.read_text())
    assert all(type(v) is int for v in z+vec+[scale]+row)
    assert len(vec)==dim-1 and len(row)==2*len(z)
    assert z[0]==0 and 2*z[-1]==Z and row[:2]==[0,0] and row[-1]==0
    t=sum(v*v for v in vec)
    assert t>0
    divisor=3*Z*Y
    units=0
    pieces=[]
    for j,(left,right) in enumerate(zip(z,z[1:])):
        d=right-left
        assert d>0
        L=F(d,Z)
        a,u,b,v=row[2*j:2*j+4]
        ctrl=[3*Z*a,3*Z*a+d*u,3*Z*b-d*v,3*Z*b]
        # Compute the exact panel energy of (w''-tw)^2/t.
        curv=diff(diff(ctrl))
        values=[F(sample(curv,i,6),6)/L**2-t*F(sample(ctrl,i,6),216)
                for i in range(7)]
        en=L*sum(w*x*x for w,x in zip(weights,values))/(840*divisor**2*t)
        units+=ceil(2*P*en)
        for i in range(N):
            # Three applications of the affine interpolation formula.
            poly=[[a0] for a0 in ctrl]
            for _ in range(3):
                nextpoly=[]
                for x,y in zip(poly,poly[1:]):
                    leftpoly=multiply(x,[N-i,-1])
                    rightpoly=multiply(y,[i,1])
                    nextpoly.append([p+q for p,q in zip(leftpoly,rightpoly)])
                poly=nextpoly
            pieces.append((d,multiply(poly[0],poly[0])))
    assert units>0
    base=units*(divisor*N**3)**2
    D=Z*N
    b=F(B*B,2)
    assert b.denominator==1
    R=I=J=0
    cells=[]
    for d,sq in pieces:
        q=[int(b)*P*x for x in sq]
        q[0]+=base
        width=F(2*d,D)
        R+=width*reciprocal_bound(q,base)
        g=floor(F(scale*stretch*base,10**6)/mean(q))
        assert g>0
        cells.append((d,g))
        I+=width*F(g,G)
        J+=width*F(g,G)**2
    assert sum(d for d,g in cells)*2==D
    upper=ceil(10**6*(J+b)/I**2)
    lower=floor(10**6/R)
    cutoff=max(g*g for d,g in cells)//G**2
    allnorms={sum(i*i for i in v) for v in
              product(range(isqrt(cutoff)+1),repeat=dim-2)}
    candidates=sorted(t0 for t0 in allnorms if 1<=t0<=cutoff)
    assert t <= cutoff and t not in allnorms
    for norm in candidates:
        assert scalar(cells,D,norm,0),norm
    print(f"B={B}, witness t={t}, cutoff={cutoff}, tests={len(candidates)}, "
          f"d={dim-1} upper {upper}, d={dim} lower {lower} in millionths",flush=True)
    assert upper==upper_target and lower>=lower_target>upper

if __name__=='__main__':
    run(3,14,6,1000100,1834571,1834683)
    run(4,8,5,1000400,1359067,1359298)
    run(5,4,6,1000050,1107090,1107099)
