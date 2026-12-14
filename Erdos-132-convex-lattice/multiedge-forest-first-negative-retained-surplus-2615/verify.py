"""Exact auxiliary checks for the seam-column and one-pin proof."""
from fractions import Fraction as F
from itertools import product
from collections import Counter

if not __debug__:
    raise RuntimeError("Run with assertions.")

# Multiplication and squares only use explicitly positive operands here.
assert F(4,3) < F(7,6)**2
assert 13**2 < 3*(12*F(71,100)-1)**2   # (13/sqrt(3)+1)/12 < .71
assert F(71,100)**2+F(7,10)**2 < 1
assert 19**2 < 3*11**2
assert F(2,3)**2+F(37,50)**2 < 1
assert 3*(1+F(37,250))**2 > F(99,50)**2
assert F(4,5)**2 < F(3,4) and F(1,3) < F(3,5)**2
assert F(4,5)*F(1,9)*F(2,5) == F(8,225)
assert (1+F(63,500)+F(8,225))**2 > F(4,3)
assert F(7,10)/F(9,50) > F(37,10)
assert (F(37,10)-F(3,2))*F(6,13)>1
assert F(37,10)-1>1
assert F(4,3)-1==F(1,3)

# Pin cone and projective-gap application.
assert F(1)-F(28,100)>F(2,3)
assert 1+F(72,100)**2+F(72,100) > F(4,3)
x=F(22,49)
assert 1-x*x/2+x**4/24-x**6/720>F(9,10)
assert F(10,9)**2-1==F(19,81)
assert F(173,100)**2<3
assert F(13,100)*(F(173,100)+F(13,100)) > F(19,81)
assert (F(10,9)+F(13,300))**2 < F(4,3)

# Sparse polynomials with rational coefficients. Variables x,z,A,h,F,y.
def plus(*p):
    r=Counter()
    for q in p:r.update(q)
    return {k:v for k,v in r.items() if v}
def mul(a,b):
    return plus(*({tuple(i+j for i,j in zip(u,v)):p*q}
                 for u,p in a.items()for v,q in b.items()))
def sq(a):return mul(a,a)
def scale(c,p):return {k:c*v for k,v in p.items()}
def sub(a,b):return plus(a,scale(-1,b))
x,z,A,h,f,y=({tuple(int(i==j)for i in range(6)):1}for j in range(6))
half=scale(F(1,2),x)
one={(0,)*6:1}
f2=sub(one,sq(half))
# LV^2-YV^2 = xz+x^2/2-1+2Fh after F^2 substitution.
lhs=sub(plus(sq(plus(z,half)),sq(h)),plus(sq(z),f2,sq(h),scale(-2,mul(f,h))))
rhs=plus(mul(x,z),scale(F(1,2),sq(x)),scale(-1,one),scale(2,mul(f,h)))
assert lhs==rhs
# QV^2-YV^2 = (RQ^2-1)-Ax+2Az+2h(F-y).
lhs=sub(plus(sq(plus(A,z)),sq(sub(y,h))),plus(sq(z),f2,sq(h),scale(-2,mul(f,h))))
rhs=plus(sq(plus(A,half)),sq(y),scale(-1,one),scale(-1,mul(A,x)),scale(2,mul(A,z)),scale(2,mul(h,sub(f,y))))
assert lhs==rhs
# RQ^2-LQ^2 from horizontal coordinates.
assert sub(sq(plus(A,half)),sq(sub(A,half)))==scale(2,mul(A,x))

# Complete integer debit profiles, using b=b_leg+b_sw.
P=[v for v in product((0,1),repeat=7) if sum(v)==1]
assert len(P)==7
mid=[]
for fextra,leg,switch,u,i,w,ell in P:
    # In the exceptional Omega=1 case, w=2q, ell=switch=0;
    # no leg credit B_* is possible when leg<=1.
    if w%2 or ell or switch or leg:continue
    mid.append((fextra,u,i))
assert set(mid)=={(1,0,0),(0,1,0),(0,0,1)}
assert sum(v[4]for v in P)==1
assert all(v[2]==v[3]==0 for v in P if v[4]) # one pin: marked, no hidden
assert all(2*w-abs(w-2)>=-2 for w in range(5))
print("PASS: rational scale and projection guards; three formal identities")
print("PASS: 7 one-debit profiles; 3 exceptional intermediate profiles; 1 high one-pin profile")
