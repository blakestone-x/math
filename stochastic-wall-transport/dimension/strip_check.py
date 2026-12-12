"""Independent scalar verification of integer-radius and integer-square upper tests.

Run 'python strip_check.py' beside verify.py and its witnesses. The only shared
step is construction of the step-function g. Python standard library only.
"""
import math
import os
from concurrent.futures import ProcessPoolExecutor
from fractions import Fraction
from verify import build

Z, G, U = 10**12, 10**8, 10**60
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

def chunk(args):
    cells,D,start,step,end=args
    return [k for k in range(start,end+1,step) if not scalar(cells,D,k*k,0)]

def intervals(cells,D,end):
    # Independent block test using a tangent line to t^2 at integral midpoint.
    count=leaves=0
    stack=[(1,end)]
    while stack:
        a,b=stack.pop()
        mid=(a+b)//2
        count+=1
        ok=scalar(cells,D,a,(a-mid)**2)
        if ok and a!=b:
            count+=1
            ok=scalar(cells,D,b,(b-mid)**2)
        if ok:
            leaves+=1
        else:
            assert a<b, (a,b)
            stack.extend([(a,mid),(mid+1,b)])
    return count,leaves

def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    jobs=min(6,os.cpu_count() or 1)
    for dim,B,N,shrink in ((2,100,16,999994),(2,1000,12,999978),
                           (0,100,10,999965),(0,1000,9,999930)):
        cells=build(B,N,shrink,dim)
        D=Z*N
        assert 2*sum(d for d,g in cells)==D
        assert all(type(g) is int and d>0 and g>=0 for d,g in cells)
        I=2*sum(d*g for d,g in cells)
        J=2*sum(d*g*g for d,g in cells)
        micro=math.ceil(Fraction(10**6*D*(J+B*B//2*D*G*G),I*I))
        tmax=max(g*g for d,g in cells)//G**2
        if dim==2:
            end=math.isqrt(tmax)
            with ProcessPoolExecutor(jobs) as pool:
                failures=sum(pool.map(chunk,[(cells,D,i,jobs,end) for i in range(1,jobs+1)]),[])
            assert not failures, failures
            print("PASS d=2 B",B,"individual radii 1 through",end,"upper micro",micro,flush=True)
        else:
            count,leaves=intervals(cells,D,tmax)
            print("PASS all B",B,"squared radii 1 through",tmax,"tests",count,
                  "leaves",leaves,"upper micro",micro,flush=True)

if __name__=="__main__":
    main()
