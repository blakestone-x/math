"""Independent rational guards for the finite-cylinder transition; no floating arithmetic."""
from fractions import Fraction as Q
from math import comb

def positive_sqrt(q):
    q=Q(q)
    lo,hi=Q(0),max(q,Q(1))+1
    for _ in range(100):
        x=(lo+hi)/2
        if x*x<q: lo=x
        else: hi=x
    assert lo>0 and lo*lo<q<=hi*hi
    return lo,hi
def r(q): return positive_sqrt(q)[0]

# arcsin(1/2) by integrating the central binomial series term-by-term.
# Dropping the central binomial probability and 2j+1 denominators bounds the tail.
n=40
l=3*sum(Q(comb(2*j,j),(2*j+1)*16**j) for j in range(n))
u=l+Q(4,4**n)
lo,hi=positive_sqrt(3)
cl,cu=l/6+lo/4,u/6+hi/4
assert Q('0.5807535960')<5/(9*cu)<5/(9*cl)<Q('0.5807535961')
assert Q('.577')*hi<1 and 9*cl>4*hi
assert 0<l/6-hi/4<u/6-lo/4<Q('0.1')
assert Q('1.6')*2*cl>3
assert Q('.577')>Q('.1')*Q('1.6')**2
assert Q(2,3)+(1-lo/2)*Q('1.6')<1
A=Q(11,10)
assert l*A*(6+4*r(2))>36
assert 4*l/3>hi and 8*(u/3-lo/4)<A*(4*l/3-hi)**2
assert 2*u/3<3 and 2*l/3>2
assert 3-l/3-lo/2<A
a=Q(577,1000); h=3*a; L=Q('3.001'); d=Q(1,20); e=Q(1,50); b=a-d
assert a-e>A/2 and h*h<2*l*b and 2*h>L
assert h*h>2*u*d
z=r(2*l)
checks=[
 h+r(l*b)-L,
 h+z*(r(b)+r(d)+r(a))-2*L,
 z*(r(a-e)+r(e)+2*r(a))-2*L,
 (2+r(2))*r(2*l*b)-2*L,
 h+(1+r(2))*r(2*l*b)-2*L]
assert min(checks)>Q(13,1000)
X=Q(11,10); x=h-X
assert L-X<r(2*l*a) and x>Q('.63') and X<2*x*Q('.88')
assert 1/x-1/X<Q('.68')
assert 1/x+1/X<Q('2.5')
assert L-h<=Q('1.27') and 8**2*d<h*h*l/2
gain=b/(1/x+1/X)
loss=(1+Q('0.27')**3)/(3*(1+r(1-Q('.68')**2)))
assert gain>Q('.21') and loss<Q('.20') and gain-loss>Q('.014')
print('Independent arcsin/bisection guards passed; every branch margin > .013, quadratic gain minus loss > .014.')
