from fractions import Fraction as Q

def coslo(x):
    return 1-x*x/2+x**4/24-x**6/720

def atan8(x):
    return sum((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(8))

a,b=Q(1,5),Q(1,239)
assert 16*(atan8(a)+a**17/17)-4*atan8(b)<Q(22,7)
D=Q(111,100)
tau,gamma=Q(316,1000),Q(649,1000)
assert coslo(tau)>(D+1)/(2*D)
assert coslo(gamma)>(3-D*D)/(2*D)
assert 6*tau+2*gamma>Q(22,7)
r3=Q(433,250)
assert r3*r3<3
assert D*D-1 < Q(1,8)**2 + r3/8
assert D+3*Q(1,8)<r3
assert D+(2+Q(1733,1000))*(D-1)<r3
assert Q(1733,1000)**2>3
assert 9*(D-1)<1
assert Q(10673,10000)**2-1 < Q(1,13)**2+r3/13
assert Q(1,26)/D>Q(32,1000)
assert 7+10*23>22*21//2
print("original retained-eight actual-cut scale and two-route bounds exact")
