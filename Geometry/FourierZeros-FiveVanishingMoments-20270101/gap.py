"""Extra rational checks for competitors with five vanishing moments.
Run symmetric.py and check.py in the companion folders for the shared bounds.
"""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/
                      "FourierZeros-RotationalSymmetry-20270101"))
from symmetric import I,k,z,below,above,coef,kernel,critical,factorial,comb
if not __debug__:
    raise SystemExit("Enable assertions.")

def a(n):return I(1)/(4*n*n-1)
Q=I(23)/1000
_,M,_=kernel(12)
b=[coef(l,M) for l in range(12)]

def check():
    above(b[3],1967,1000)
    below(b[2].upper_abs(),937,10**6)
    # Convexity after extracting Taylor terms through degree three.
    R=I(2)/5
    below(Q/R*13/11,1,2)
    convex=12*b[4]-sum(l*(l-1)*b[l].upper_abs()*Q**(l-4)
                       for l in range(5,12))-4000*12*11*Q**8/R**12
    above(convex,70)
    # Two blocks suffice. Each further block also has nonnegative gain.
    eta=a(7)/a(6)
    gain=6*b[3]*a(6)*sum(a(6*r)*(a(6*r+6)-eta**2*a(6*r+8)) for r in (1,2))
    above(gain,669,10**9)
    # Tail uses a(6*r)<=a(6)/r^2 and sum_{r>100} 1/r^2<=1/100.
    v=2*sum(r*r*a(6*r)**2 for r in range(1,101))+2*a(6)**2/100
    below(v,161,10**6)
    # Improve the angular coefficient majorant by pairing r=6,7
    # at x degrees one through four. Majorant was evaluated at denominator one.
    def mag(r,l):
        return 2*z**r*comb(2*r+1+l,l)/((r+1)*factorial(r-6)*factorial(r+6))
    saved=I(0)
    for l in (1,2,3,4):
        above(mag(6,l)-mag(7,l),0)
        saved+=2*l*l*a(6)*Q**(l-1)*mag(7,l)/M**8
    angle=I(372)/10**9-saved
    below(angle,222,10**9)
    variation=I(372)/10**9/(2*Q*a(6))
    denominator=3/(1-Q)**4
    charge=I(937)/10**6+I(47)/10**5*denominator
    below(variation,12,10**4)
    below(charge,25,10**4)
    net=gain-angle-I(25)/10**4*v
    above(net,4,10**8)
    print("Convex residual lower bound",convex)
    print("Second-moment allowance",v,"radial charge",charge,"angular curvature charge",variation)
    print("Cubic gain x 10^6",gain*10**6,"angular cost x 10^6",angle*10**6)
    print("Net gain x 10^6",net*10**6)

if __name__=="__main__":
    critical()
    check()
    print("PASS")

