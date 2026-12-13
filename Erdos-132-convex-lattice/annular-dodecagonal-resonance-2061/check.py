"""Independent rigid cap and cyclic charge verification for batch 2061."""
from math import isqrt
from itertools import product
from fractions import Fraction as F

M=10**7
C=isqrt(3*M*M)//2
assert 4*C*C<=3*M*M<4*(C+1)**2
P=((-M//2,0),(0,-C),(M//2,0))
Q=((M//2+C,M//2),(3*M//2+C,M//2),(M+C,M//2+C))
V=((M+C,3*M//2+C),(3*M//2+C,3*M//2+2*C),(M//2+C,3*M//2+2*C))

def cap(points,bound):
    # Domain contains all eligible centers: |x|<.28, 1.51<y<2.117.
    # Rectangular closed boxes, alternate the wider dimension.
    stack=[(0,2*M,2**22,2**23)]
    cold=done=0
    while stack:
        x,y,a,b=stack.pop()
        cold+=1
        # Using floor sqrt plus a generous 30 units for floors, coordinates.
        e=isqrt(a*a+b*b)+30
        qs=[isqrt((x-u)**2+(y-v)**2) for u,v in points]
        low=max(qs)-e-(C+1)
        high=min(qs)+e
        if low>high or high<=bound:
            done+=1
            continue
        if a>=b:
            assert a>1 and a%2==0
            stack.extend((x+s*(a//2),y,a//2,b) for s in (-1,1))
        else:
            assert b>1 and b%2==0
            stack.extend((x,y+s*(b//2),a,b//2) for s in (-1,1))
    return cold,done

print('independent full/shared cap',cap(P+Q+((-M//2-C,M//2),),2011*M//1000))
print('independent two shared links cap',cap(P+Q+V,196*M//100))

# The three rows of (5), with all finite extremal subcase inequalities
# obtained from the displayed cyclic restrictions.
rows=((355,468,489,695,210),(348,459,477,683,207),(336,442,455,658,199))
def potentials(row):
    A,P,E,D,a=row
    return [D-A-k*(P-A)-(2-k)*(A-a) for k in range(3)]
calls=0
for N in range(19,101):
    for t in range(N//3+1):
        for h in range(t+1):
            if N>19 or h<=4:
                A,P,E,_,_=rows[0]
                assert A*N+(E+2*P-4*A)*t-(P-A)*h > F(44000,7)
                calls+=1
            if 2*h<=t:
                A,P,E,_,_=rows[1]
                assert A*N+(E+2*P-4*A)*t-(P-A)*h > F(44000,7)
                calls+=1
            Q=potentials(rows[2])
            assert min(Q)>=0 and Q[1]>=53 and Q[2]>=106
            A,P,E,_,_=rows[2]
            assert A*N+(E+2*P-4*A)*t>F(44000,7)
            calls+=1
assert all(min(potentials(r))>=0 for r in rows)
print('finite angle-budget extremals',calls)

# A second exact check of the N=18 angle guards. Each rational angle is
# compared by evaluating alternating cosine partial sums through power 10/12.
def cos_sum(t,n):
    term=F(1)
    s=term
    for j in range(1,n+1):
        term *= -t*t/F((2*j-1)*2*j)
        s+=term
    return s
def cos_rule(x,y,z):return (x*x+y*y-z*z)/(2*x*y)
l,b,zhi=F('1.931'),F('2.26'),F('2.33')
for y,t in ((l,F('1.297')),(F('2.4'),F('1.120'))):
    assert cos_rule(l,y,zhi)>cos_sum(t,6)
for H,t in ((F('2.4'),F('.848')),(F('2.984'),F('.685'))):
    assert max(cos_rule(x,y,l) for x,y in product((l,b),(l,H))) < cos_sum(t,5)
print('independent near-chord bounds PASS')
