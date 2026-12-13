"""Independent physical-coordinate and cubic interpolation checks.
Usage: python3 -IB independent.py path/to/directory/with/profiles
"""
from fractions import Fraction as Q
from itertools import product
from math import isqrt
from pathlib import Path
from sys import argv
if not __debug__: raise RuntimeError("assertions disabled")

def lowerroot(x,s=10**26):
    assert x>0
    return Q(isqrt(x.numerator*s*s//x.denominator), s)
def upperroot(x):
    return lowerroot(x)+Q(1,10**26)
a=Q(57,100)
b=Q(53,100)
pi_l=Q(333,106)
r2lo,r2hi=lowerroot(Q(2)),upperroot(Q(2))
r3lo,r3hi=lowerroot(Q(3)),upperroot(Q(3))
w=Q(139,50)
# Winding guard and a direct check of the same-side estimate at every vertex pair.
g=[(Q(x,100),Q(z,100)) for x,z in [(0,100),(60,90),(90,78),(110,47),(120,0)]]
for (p,d),(q,e) in product(g,g):
    assert (p-q)**2+(d+e)**2<=4
    assert p*p+d*d<=Q(36,25)
    assert p*p+(d+1)**2<=4
integral=sum((g[i][0]-g[i-1][0])*(g[i][1]+g[i-1][1]) for i in range(1,len(g)))/2
assert integral==Q(1941,2000) and w**2<=min(8*integral, Q(64,25)*pi_l)
assert w*w<16*b and w*w*a>Q(201,100)**2 and 144*Q(4,100)<2*pi_l
B=lowerroot(2*pi_l*b)
guarantees=[
    3*lowerroot(2*pi_l*a)+B+lowerroot(2*pi_l)/5,
    Q(4,5)*4*a+3*w*lowerroot(a), 8*a+2*B,
    2*lowerroot(pi_l*b)+3*B, 2*((2+4*a)/r2hi+2*(1-1/r2lo)*B)]
assert all(x>Q(8002,1000) for x in guarantees)
print("guards in millionths, satellite/one winding/two winding/interior/LLRR:",
      [int(x*10**6) for x in guarantees])
def twice(y,step=Q(1,12)):
    return step*sum(y[j-1]+y[j] for j in range(1,len(y)))
for code,targets in (('11',[Q(401,200)]*2),('21',[Q(47,20),Q(133,100)])):
    lines=(Path(argv[1])/f'profiles-{code}.txt').read_text().splitlines()
    ext=[Q(int(x),10000) for x in lines[0].split()]
    assert len(ext)==13 and min(ext)>=0 and twice(ext)>=2
    prof={}
    for row in lines[1:]:
        w,i,r,*y=map(int,row.split())
        assert (w,i) not in prof and len(y)==i+1 and 0<=r<=50000 and min(y)>=0
        prof[w,i]=(Q(r,10000),[Q(j,10000) for j in y])
    assert set(prof)==set(product((0,1),range(3,13)))
    # Test all possible physical node pairs, orienting x in one global coordinate.
    # At the right wall the horizontal vector has negative sign.
    gaps=[]
    for (side,i),(r,y) in prof.items():
        for j in range(i+1):
            z=j if side==0 else 12-j
            u=Q((1-2*side)*j,12)*r
            gaps.append(4-u*u-(y[j]+ext[z])**2)
            for (other,k),(s,d) in prof.items():
                if other==side and (code=='11' or side==1):continue
                if side==1 and other==0:continue
                jj=z if other==0 else 12-z
                if jj>k:continue
                v=Q((1-2*other)*jj,12)*s
                gaps.append(4-(u-v)**2-(y[j]+d[jj])**2)
    assert min(gaps)>0
    print(code, "mass", twice(ext)/2, "edge tests", len(gaps), "squared slack",min(gaps))
    # Reconstruct the full cubic using four rational samples of actual area payment.
    for w,target in enumerate(targets):
        sl=[a*prof[w,3][0]-target]
        for i in range(3,12):
            r,y=prof[w,i]
            s,d=prof[w,i+1]
            def value(t):
                alpha=(i+1)*t/(i+t)
                lam=r+(s-r)*alpha
                start=[z+alpha*(zz-z) for z,zz in zip(y,d)]
                end=y[-1]+t*(d[-1]-y[-1])
                assert (i+t)*lam==(1-t)*i*r+t*(i+1)*s
                return (i+t)*(a*lam+twice(start)+t*(start[-1]+end)/12-target)
            A,B,C,D=map(value,[Q(q,3) for q in range(4)])
            U=27*B-8*A-D
            V=27*C-A-8*D
            co=[A,(2*U-V)/18,(2*V-U)/18,D]
            for t in (Q(1,2),Q(1,7)):
                assert value(t)==sum(j*x*t**l*(1-t)**(3-l) for l,(j,x) in enumerate(zip([1,3,3,1],co)))
            sl.extend(co)
        assert min(sl)>0
        print("side",w,"target",target,"tests",len(sl),"min coefficient or short-width margin",min(sl))
# Explicit unequal transition: interval fixed-point check with rational endpoints.
assert 4/r3lo-3*a<Q(3,5)
assert Q(43,100)<lowerroot(a/r3hi) and 1-lowerroot(a/r3hi)<Q(43,100)
assert Q(3,5)/r3lo+Q(43,100)**2<1
def image(areas,v,r3,root):
    return [1-root(A/r3+(v[i-1]**2+v[(i+1)%4]**2)/2) for i,A in enumerate(areas)]
lo,hi=[Q()]*4,[Q(43,100)]*4
for _ in range(190):
    lo,hi=image([a]*3+[4/r3lo-3*a],hi,r3lo,upperroot),image([a]*3+[4/r3hi-3*a],lo,r3hi,lowerroot)
assert all(0<l<u<Q(43,100) and u-l<Q(1,10**18) for l,u in zip(lo,hi))
def prefix(l,u):
    assert int(l*10**13)==int(u*10**13)
    return f"0.{int(l*10**13):013d}"
print("unequal transition inward distances (shared decimal prefixes)",[prefix(l,u) for l,u in zip(lo,hi)])
print("independent checks passed")
