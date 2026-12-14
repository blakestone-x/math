from fractions import Fraction as F

def atan_interval(x, n):
    a = sum((-1)**j * x**(2*j+1) / (2*j+1) for j in range(n))
    b = a + (-1)**n * x**(2*n+1) / (2*n+1)
    return min(a,b), max(a,b)

assert __debug__
p, P = atan_interval(F(1,5), 8)
q, Q = atan_interval(F(1,239), 8)
p, P = 16*p-4*Q, 16*P-4*q
assert F(157,50)<p<P<F(22,7)
w, beta = F(13,6), F(13,10)
assert beta<w and 2>beta and F(3,2)**2>2
assert F(3,2)*beta<2*(w+1) and F(3,2)*(beta-1)<F(1,2)
assert p*w/4>beta**2
print('nonopposite-area, winding, and trace guards PASS')
S=(6-beta-2)**2+beta**2+2
assert S==F(549,50) and F(17,10)**2<3
assert S<3*F(17,10)*w
assert 3<F(26,15)**2 and 6-2*P/3-F(26,15)>w
print('S <= 549/50; N <= 2; W0 > 13/6 PASS')
