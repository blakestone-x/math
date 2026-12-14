from fractions import Fraction as F
D = F(1076568,1000000)
chi, psi, tau = F(54518,100000), F(37942,100000), F(26748,100000)
def cos_lower(x):
    assert 0 <= x <= 1
    return 1-x*x/2+x**4/24-x**6/720
assert D*D-1 < F(159,1000)
assert cos_lower(chi) > (3-D*D)/(2*D)
assert cos_lower(psi) > 1/D
assert cos_lower(tau) > (1+1/D)/2
assert chi+2*psi+tau == F(15715,10000) > F(11,7)
for n in (23,24):
    assert 2+11*(n+1)>n*(n-1)//2
print("Exact five-direction and original pair-budget guards passed")
