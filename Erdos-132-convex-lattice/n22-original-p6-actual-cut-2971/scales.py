from fractions import Fraction as Q

def cos_lower(x):
    return 1-x*x/2+x**4/24-x**6/720

def sin_lower(x):
    return x-x**3/6

upper, lower = Q(293,250), Q(10673,10000)
tau, gamma = Q(385,1000), Q(803,1000)
assert cos_lower(tau) > (upper+1)/(2*upper)
assert cos_lower(gamma) > (3-upper*upper)/(2*upper)
assert 4*tau+2*gamma > Q(22,7)

root3 = Q(1732,1000)
assert root3*root3 < 3
assert Q(1688,1000) < root3
assert Q(1367,1000) < root3
assert upper + 3*(upper-1) == Q(1688,1000)
w_upper = Q(195,1000)
assert upper-1 == Q(172,1000)
assert upper**2-1 < w_upper**2 + root3*w_upper
assert lower**2-1 < Q(1,13)**2 + root3*Q(1,13)
assert Q(1,26)/upper > Q(32,1000)
assert 2*(1-lower**-2)/8 > Q(25,1000)

# Machin's identity gives rigorous rational bounds for pi.
def atan8(x):
    return sum(((-1)**k*x**(2*k+1))/Q(2*k+1) for k in range(8))
a,b = Q(1,5), Q(1,239)
ap,bp = atan8(a),atan8(b)
pi_lower = Q(314159,100000)
assert pi_lower < 16*ap-4*(bp+b**17/17)
assert 16*(ap+a**17/17)-4*bp < Q(22,7)
assert 2*sin_lower(pi_lower/36) > Q(1742,10000) > upper-1
assert 2*sin_lower(pi_lower/42) > Q(149,1000)
assert Q(1,2*13**3) > Q(1,2**23)
print("rational angle, support, seam, and cut-cycle comparisons pass")
