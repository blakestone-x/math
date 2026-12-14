"""Auxiliary arithmetic for the minimum sibling-pair and three-leaf arguments."""
from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

# D in (1,5/4), sigma < 1/4.  Square only nonnegative quantities.
cap=Q(5,4)
lower=Q(173,100)
assert lower**2<3
r=Q(7,25)
assert cap**2-Q(1,4) < Q(3,4)+r*r+r*lower
assert 1+(1-r)**2+(1-r)>cap**2
assert (cap+1)**2/3 == Q(27,16) < Q(9,4)
assert Q(27,8)*(cap-1)<1
assert 2*r<1
assert 4-r*r>r*r and 4-1>r*r
assert 30-4*2>0
assert 15*cap**2-4*lower*cap-16<0

# Formal polynomials, no specialized samples. Variables m, sigma, F.
def plus(*args):
    out={}
    for d in args:
        for t,c in d.items():out[t]=out.get(t,0)+c
    return {t:c for t,c in out.items() if c}

def times(a,b):
    return plus(*({tuple(i+j for i,j in zip(u,v)):p*q}
                  for u,p in a.items() for v,q in b.items()))

def scale(x,a):return {u:p*x for u,p in a.items()}

m={(1,0,0):1}
s={(0,1,0):1}
f={(0,0,1):1}
p=plus(times(s,s),scale(2,s))
# (m+F)^2-F^2-p = 2(mF-sigma)+(m^2-sigma^2).
lhs=plus(times(plus(m,f),plus(m,f)),scale(-1,times(f,f)),scale(-1,p))
rhs=plus(scale(2,times(m,f)),scale(-2,s),times(m,m),scale(-1,times(s,s)))
assert lhs==rhs

# Accounting tuples as linear forms in (a,b,U,c), c = charged B isolates.
A=(1,0,0,0)
B=(0,1,0,0)
U=(0,0,1,0)
C=(0,0,0,1)
def add(*args):return tuple(map(sum,zip(*args)))
def neg(a):return tuple(-x for x in a)
assert add(add(A,neg(U)),add(B,neg(C)),add(U,C))==add(A,B)
# One extra star edge is paid by either an extra isolated B, a forest
# saving in uncharged B, or an extra unused active incidence.
for extra,active,layer in [(0,0,0),(1,0,1),(1,1,0)]:
    assert extra-active-layer==0
print('PASS: scale bounds; symbolic midpoint margin identity; sibling and three-leaf ledgers')
