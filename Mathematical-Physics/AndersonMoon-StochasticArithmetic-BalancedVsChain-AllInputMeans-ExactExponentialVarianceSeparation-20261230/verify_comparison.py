"""Rational certificate for balanced-vs-chain fluctuation free energies.
No floating-point arithmetic is used in any success assertion.
Only the compact parameter interval is checked here; manuscript proves tails.
"""
from fractions import Fraction as F
from math import isqrt

# Spectral upper bounds: certify Bessel derivative nonnegative and absence of
# zeros at x<=2/sqrt(r), using alternating J series and exact order interval.
def spectral_upper(a,r):
    assert r>=1 and r>a
    scale=10**10
    sq=4*(1-a/r)*scale**2
    v=isqrt(sq.numerator//sq.denominator)
    lo=F(v,scale);hi=F(v+1,scale)
    assert lo>0 and r*(1+lo)>1
    # scaled derivative sign: sum (-1)^m (nu+2m)/(m!(nu+1)_m r^m)
    # m>=1 terms decrease: ratio <=2/(m+1)^2 since r>=1.
    # an odd truncation is a lower bound.
    low=F(0);dl=F(1);du=F(1)
    for m in range(12):
        if m: dl*=m*r*(lo+m);du*=m*r*(hi+m)
        if m%2==0:low+=(lo+2*m)/du
        else:low-=(hi+2*m)/dl
    assert low>0,(a,r,low)
    return low

# Uniform lower grid. Cell i centered at i/H, i=-M,...,M.
# Floor all values in fixed-point scale Q.
H=50; M=900; Q=1<<56
q0=F(1)-F(1,H)+F(1,2*H*H)-F(1,6*H**3) # lower exp(-1/H)
q=(q0*Q).numerator//(q0*Q).denominator
assert 0<q<Q
powers=[q]
for _ in range(M): powers.append(q*powers[-1]//Q)
E=[powers[abs(i)] for i in range(-M,M+1)]
assert len(E)==2*M+1

def floorrat(y):
    return y.numerator*Q//y.denominator

def lowerK(v):
    # integrate kernel min on each source/target cell; outside ignored.
    L=[];l=0
    for x in v:
        l=x+q*l//Q;L.append(l)
    R=[];r=0
    for x in reversed(v):
        r=x+q*r//Q;R.append(r)
    R.reverse()
    return [q*(l+r-x)//(2*H*Q) for l,r,x in zip(L,R,v)]

def certify_lower(a,normalized_rate,Mmax=12):
    # normalized f=Fano if a<=1, relative if a>=1; agree at a=1.
    if a<=1: x=E.copy(); c=floorrat(a)
    else:x=[v*a.denominator//a.numerator for v in E];c=floorrat(1/a)
    for m in range(1,Mmax+1):
      if a<=1:
        h0=Q;cm=c
      else:
        c=c*c//Q  # lower a^{-2^m}
        h0=c;cm=Q
      v=[(z*z+2*cm*z)//Q for z in x]
      y=lowerK(v)
      x=[z+h0*e//Q for z,e in zip(y,E)]
      if a<=1:c=c*c//Q
      k=1<<m
      rate=normalized_rate
      if x[M]*rate.denominator**k>3*Q*rate.numerator**k:
          return m
    return None

def segment(l,r,bound,depth=0):
    # monotonic profile and spectral bounds at adverse endpoints.
    worst=r if l>=1 else l
    rate=bound(l,r)
    m=certify_lower(worst,rate)
    if m is not None:
        print('pass',l,r,'m',m,'rate',rate)
        return [(l,r,m,rate)]
    assert depth<12,(l,r,rate)
    mid=(l+r)/2
    return segment(l,mid,bound,depth+1)+segment(mid,r,bound,depth+1)

def verify():
    for a,r in [(F(2,3),F(1)),(F(1),F(13,10)),(F(2),F(9,4)),(F(3),F(16,5))]:
        val=spectral_upper(a,r)
        print('spectral certificate',a,r,'scaled derivative lower >0')
    intervals=[]
    for low,high,bound in [
        (F(2,3),F(1),lambda l,r:max(F(1),r+F(1,3))),
        (F(1),F(2),lambda l,r:1+F(3,10)/l),
        (F(2),F(3),lambda l,r:1+F(1,4)/l),
        (F(3),F(5),lambda l,r:1+F(1,5)/l),
        (F(5),F(200),lambda l,r:1+1/l**2),
    ]:
        intervals.extend(segment(low,high,bound))
    assert intervals[0][0]==F(2,3) and intervals[-1][1]==F(200)
    assert all(intervals[i][1]==intervals[i+1][0] for i in range(len(intervals)-1))
    print('EXACT ALL-INTERVAL COVERAGE PASS:',len(intervals),'intervals, maximum m',max(m for _,_,m,_ in intervals))
if __name__=='__main__':verify()
