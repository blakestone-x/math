from fractions import Fraction as Q

def coslo(x):
    return 1-x*x/2+x**4/24-x**6/720

def sinlo(x):
    return x-x**3/6

def sinhi(x):
    return sinlo(x)+x**5/120

lo=Q(10673,10000)
h=Q(57,50)
q=Q(149,1000)
s3=Q(433,250)
assert s3*s3<3
assert h*h-1 < Q(4,25)**2+s3*Q(4,25)
assert lo*lo-1 < Q(1,13)**2+s3/13
assert Q(1,26)/h>Q(32,1000)
assert h+3*Q(4,25)<s3
assert q/h>Q(13,100)

# Exact angular scale in the actual occupied half period.
tau, gamma=Q(35,100),Q(728,1000)
assert coslo(tau)>(h+1)/(2*h)
assert coslo(gamma)>(3-h*h)/(2*h)
c=Q(489,100)
assert c*c<24
assert c*tau+2*gamma>Q(22,7)

# Exact inexpensive rational bounds for pi and the cut cycle.
def atan8(t):
    return sum((-1)**k*t**(2*k+1)/Q(2*k+1) for k in range(8))
a,b=Q(1,5),Q(1,239)
alo,blo=atan8(a),atan8(b)
pilo=Q(314159,100000)
assert pilo<16*alo-4*(blo+b**17/17)
assert 16*(alo+a**17/17)-4*blo<Q(22,7)
assert 2*sinlo(pilo/42)>q
assert Q(1131,1000)**2<1+q*q+s3*q

for top,bottom,selected,cut in [
    (Q(1139,1000),Q(1131,1000),Q(687,1000),Q(705,1000)),
    (Q(57,50),Q(1139,1000),Q(652,1000),Q(726,1000))
]:
    f=(top*top-1-q*q)/(2*q)
    assert 0<f<1
    assert 1-f*f > top*top*sinhi(selected/2)**2
    assert coslo(cut)>(3-bottom*bottom)/(2*bottom)
    assert 2*selected+3*Q(13,100)+2*cut>Q(22,7)
print("retained-seven actual-cut angle, root, and 14-cycle bounds exact")
