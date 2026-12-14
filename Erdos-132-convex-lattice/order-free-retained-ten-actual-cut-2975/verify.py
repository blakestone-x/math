from fractions import Fraction as Q

def coslo(x):
    return 1-x*x/2+x**4/24-x**6/720

def atan8(x):
    return sum((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(8))

a,b=Q(1,5),Q(1,239)
assert 16*(atan8(a)+a**17/17)-4*atan8(b)<Q(22,7)
lo,hi=Q(10673,10000),Q(2147,2000)
for D,t,g in [(lo,Q(1,4),Q(51,100)),(hi,Q(262,1000),Q(534,1000))]:
    assert coslo(t)>(D+1)/(2*D)
    assert coslo(g)>(3-D*D)/(2*D)
assert 8*Q(262,1000)+2*Q(534,1000)>Q(22,7)
assert hi*(hi-1)<1
q=Q(1,13)
r3=Q(433,250)
assert r3*r3<3
assert lo*lo-1 < q*q+r3*q
theta=Q(57,100)
assert (hi*hi-1+q*q)/(2*hi*q)<Q(959,1000)<1-(theta/2)**2/2
assert theta+Q(1,16)/theta+6*Q(1,4)+2*Q(51,100)>Q(22,7)
assert all(9+10*(n+1)>n*(n-1)//2 for n in (21,22))
print("original nine-edge window, strict angular comparisons, and pair budgets exact")
