"""Standard library; use python3 verify.py. No floating point signs."""
from fractions import Fraction as Q
def test(t):
    # h=2, t=tan(alpha/4), z=cos(beta). Then cos(2x-beta)=-cos(5beta).
    z=(1-t*t)/(1+t*t)
    c=2*z*z-1
    assert 0<t<1 and 0<c<1 and 2*c*c>1
    R=1/(2*c);s=1/(2*z)
    u=16*z**5-20*z**3+5*z
    return R*R+s*s-2*R*s*u-1
l,r=Q(19,100),Q(39,200)
assert test(l)<0<test(r)
for _ in range(50):
    m=(l+r)/2
    if test(m)<0:l=m
    else:r=m
assert test(l)<0<=test(r)
print('h=2 sign bracket for tan(alpha/4)',l,r)
checks=0
# In beta units write displacements A*t+B, t=x/beta>2.
# Nonnegative for all t>2, equality iff A=B=0.
def weak(A,B):
    assert A>=0 and 2*A+B>=0
    return A==B==0
for h in range(2,129):
    hubs=[(2*j,0) for j in range(h)]
    leaves=[(2*j,b) for j in range(h) for b in (-1,1)]
    # within-row chord maxima
    for row,w in [(hubs,0),(leaves,2)]:
        hits=0
        for j,(a,b) in enumerate(row):
            for c,d in row[j+1:]:
                assert not weak(c-a,d-b)
                hits+=weak(2*(h-1)-(c-a),w-(d-b))
                checks+=1
        assert hits==1
    # mixed absolute deviations from antipodality
    hits=spokes=0
    for a,b in hubs:
        for c,d in leaves:
            if a==c:
                assert abs(b-d)==1
                spokes+=1
            else:
                u,v=(c-a,d-b) if c>a else (a-c,b-d)
                hits+=weak(u-2,v+1)
                weak(2*(h-1)-u,1-v)
            checks+=1
    assert spokes==2*h and hits==2*h-2
    N=hits+2+2*3*h
    assert N-3*h==5*h and N==3*h+3*h+2*h-1+1
print('chord checks h=2..128',checks)
for t in range(2,10001):
    h=5*(t//2)
    assert 2*t-(t>=3)<=h and (2*t-(t>=3)==h)==(t==3)
    if t>=3:assert (2*t>=h)==(t in (3,5))
print('matching ledger t=2..10000 passed')
