from fractions import Fraction as Q

def coslo(x):
    return 1-x*x/2+x**4/24-x**6/720

def atan8(x):
    return sum((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(8))

a,b=Q(1,5),Q(1,239)
assert 16*(atan8(a)+a**17/17)-4*atan8(b)<Q(22,7)
D=Q(109,100)
tau,gamma=Q(288,1000),Q(589,1000)
assert coslo(tau)>(D+1)/(2*D)
assert coslo(gamma)>(3-D*D)/(2*D)
assert Q(692,100)**2<48
assert Q(692,100)*tau+2*gamma>Q(22,7)
r3=Q(433,250)
assert r3*r3<3
w=Q(103,1000)
assert D*D-1 < w*w+r3*w
assert D+3*w<r3
assert 9*w<1
assert Q(10673,10000)**2-1 < Q(1,13)**2+r3/13
assert Q(1,26)/D>Q(32,1000)
assert Q(1,13)<Q(1,11)<w
assert 8+10*23>22*21//2
print("original retained-nine actual-cut scale, rank and boundary guards exact")
