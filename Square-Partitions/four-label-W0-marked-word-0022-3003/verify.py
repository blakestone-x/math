from fractions import Fraction as Q

p = Q(157,50)
P = Q(22,7)
s = Q(1733,1000)
a = Q(27,50)
K = Q(41,50)
c = Q(7,5)

def atan_bounds(x, k=12):
    t = sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(k))
    return t, t+x**(2*k+1)/(2*k+1)

u,U = atan_bounds(Q(1,5))
v,V = atan_bounds(Q(1,239))
assert p < 16*u-4*V < 16*U-4*v < P
assert s*s>3
assert (6-Q(2,3)*P-s)/4>a
assert Q(4,9)*P-1/s<K
assert 4*p/(3*s)-1>c
assert 2*a-K/4==Q(7,8)
assert p*(Q(7,8)-P/4)>Q(43,100)**2
assert p*(2*a-K/4)>Q(13,10)**2
assert p*(2*a-K)>Q(3,5)**2
assert p*a>1
assert a-K*Q(5,7)**2>0
print('0022: rational angle-coefficient and pocket endpoint margins pass')
