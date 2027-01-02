# Exact, finite arithmetic diagnostic for the split-digit proof.
# No floating-point rank/test, no statistical claims.
from fractions import Fraction as F
from math import factorial, comb, isqrt

# Admissible scalar r and strict coefficient certificate.
r=F(93,25); delta=1/r
e_upper=sum(F(1,factorial(j)) for j in range(7))+F(1,factorial(7))/(1-F(1,8))
assert r>1+e_upper
z={}
for h in (2,3,4,5):
    S=sum(F(1,j**h) for j in range(1,101))
    z[h]=(S+F(1,(h-1)*101**(h-1)),S+F(1,(h-1)*100**(h-1)))
assert z[2][0]>F(1644,1000)
assert z[3][1]<F(1203,1000)
assert z[4][0]>F(1082,1000)
assert z[5][1]<F(1037,1000)
gain=delta/2*F(1644,1000)-delta**2/3*F(1203,1000)+delta**3/4*F(1082,1000)-delta**4/5*F(1037,1000)
assert gain==F(1173914833,5984416080) and gain>F(196,1000)

# Verify the pointwise product of two Bonferroni brackets for
# exact integer occurrence counts, including negative lower brackets.
def partial(b,R): return sum((-1)**j*comb(b,j) for j in range(min(b,R)+1))
cases=0
for b in range(15):
  for c in range(15):
    for R in range(1,16,2):
      for S in range(1,16,2):
        L1,U1=partial(b,R),partial(b,R+1)
        L2,U2=partial(c,S),partial(c,S+1)
        i1,i2=int(b==0),int(c==0)
        assert L1<=i1<=U1 and L2<=i2<=U2
        val=L1*U2+U1*L2-U1*U2
        assert val<=i1*i2
        assert val==i1*i2-(i1-L1)*i2-(i2-L2)*i1-(i1-L1)*(U2-i2)-(i2-L2)*(U1-i1)-(U1-i1)*(U2-i2)
        cases+=1

# Check the actual local period and independent digit counts for
# representative small k,p with p²>k, in both progression cases.
digit_cases=0
for k in range(2,151):
  for p in range(2,k+1):
    if any(p%d==0 for d in range(2,isqrt(p)+1)): continue
    if p*p<=k: continue
    a0,a1=k%p,k//p
    # Arbitrary unit coefficient in t; verify bijective two-digit pair
    nvals=[(k+(p+1)*t)%(p*p) for t in range(p*p)]
    assert len(set(nvals))==p*p
    assert sum(v%p<a0 for v in nvals)==a0*p
    assert sum(v//p<a1 for v in nvals)==a1*p
    assert sum(v%p<a0 and v//p<a1 for v in nvals)==a0*a1
    # p divides the progression modulus exactly once.
    vals=[(k+p*(p+1)*t)%(p*p) for t in range(p)]
    assert all(v%p==a0 for v in vals)
    assert sum(v//p<a1 for v in vals)==a1
    digit_cases+=1
print("PASS rational gain",gain,"brackets",cases,"digit pairs",digit_cases)
