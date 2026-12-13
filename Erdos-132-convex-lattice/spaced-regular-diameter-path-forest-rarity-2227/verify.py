"""Exact guard and gap-count diagnostics. Run python3 -IB verify.py."""
from fractions import Fraction as F
def f(t): return F(str(t))
p=F(355,113)
d0=f(1.949)
a=f(.15)
r=f(.949)
K=f(.95)
c=f(.988)
assert p/21<a
assert c<1-a*a/2 and K<1-2*a*a and f(.898)<1-9*a*a/2
assert d0<2-9*a*a/4 and 2/d0<F(5,4)
assert 2-d0==f(.051) and r==d0-1 and 9*p*p/(20*21)<f(.212)
assert 1+f(1.05)**2+2*K*f(1.05)>4
assert 4*a<F(3,4)*d0
assert (f(.898)**2+d0*d0-f(1.05)**2)/4-f(.051)>f(.8)
assert 2+f(.212)<d0*f(1.2)
assert f(.75)**2+f(.8)**2>1
assert 6/(2+2*K)<f(1.54)
assert 6/(2*r+2*K)<f(1.59)
assert 2/(1+r+d0)<f(.52)
assert f(2.64)+F(3,4)*f(2.12)<f(4.4)<(4*c*c+4*c+1)/2
assert r*d0*d0/4>f(.90)
assert 3<1+r+2*c
assert 16/(1+r+2*c)<5
assert 50*(1-c)<2*r*r
assert 2*c-1/(2*c)>1+(1-r*r)/(r*(1+r+2*c))
assert 4*K*(1+c)>4
print('exact scalar guards pass')

def words(n,k):
    if k==1:
        if n>=5:yield(n,)
        return
    for j in range(5,n-5*(k-1)+1):
        for tail in words(n-j,k-1):yield(j,)+tail
cnt=0
for H in range(21,42,2):
    for h in range(4,H//5+1):
        for word in words(H,h):
            cnt+=1
            holes={sum(word[:j]) for j in range(h)}
            kept=set(range(H))-holes
            assert len(kept)==H-h
            assert all(sum((j+k)%H in kept for j in kept)==H-2*h for k in [1,3])
            assert sum(max(0,g-4) for g in word)==H-4*h
            assert all((j+k)%H in kept for j in holes for k in [-4,-3,-2,-1,1,2,3,4])
            assert sum((j-3)%H in holes and (j+3)%H in holes
                       for j in range(H))==word.count(6)
            assert H>=5*h+word.count(6)
            gaps={(j,(j+2)%H) for j in kept if (j+2)%H in kept}
            seams={((j-1)%H,(j+1)%H) for j in kept
                   if (j-1)%H in kept and (j+1)%H in kept}
            assert len(gaps)==H-2*h and len(seams)==H-3*h
            assert seams<=gaps
print('ordered cyclic gap samples:',cnt)

