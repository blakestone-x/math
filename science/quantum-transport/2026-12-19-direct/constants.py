"""Rational checks for the analytic comparisons in variation.md."""
from fractions import Fraction as R

if not __debug__:
    raise RuntimeError("Assertions required")


def exp(x):
    # Bounds by adjacent truncations of exp(-x), x in [0,4].
    x=R(x)
    assert 0<=x<=4
    t=s=R(1)
    for n in range(1,61):
        t*=(-x)/n
        s+=t
    return s-t*x/61,s


def L(x):
    # Same for log(1+z), z=exp(-x).
    a,b=exp(x)
    return (sum((-1)**(k-1)*a**k/k for k in range(1,11)),
            sum((-1)**(k-1)*b**k/k for k in range(1,12)))


t=R('.55')
l,h=R('1.729'),R('1.730')
b=1+1/t
assert (1+t)*(1-exp(l*t)[1])>l*t
assert (1+t)*(1-exp(h*t)[0])<h*t
assert (1-exp(h*t)[0])/exp(b-l)[0] < R('.997')*(2-b*exp(b)[1])
assert 3*exp(3)[0]/(1-exp(3)[0])>R('.15')
assert exp(2)[1]/(2-exp(1)[1])<R('.09')
a=exp('1.5')[0]
assert 2*a*(1-R('.75')*a)>exp(1)[1]
print('PASS exponential comparison')

assert exp(b)[1]<R('.06')
# (1+z)(1-z/2+z^2/3)^2 - 1 = z²(-1/12+7z/12-2z²/9+z³/9).
assert 7*R('.06')<1
z=exp('1.7')[1]
assert R('2.1')*(L('1.7')[0]-L('3.57')[1])>R('1.87')*z/(1+z)
assert (1-z)/(1+z)>R('.69')
assert R('.47')*R('1.7')*R('.69')>t
a,b=exp(t)
assert 2-(2+2*t+t*t)*a < R('.6351')*t*(1-(1+t)*b)
assert R('.985')/R('1.55')>R('.6354') and 3*R('.985')>2*R('1.47')
print('PASS strict separation of slopes')
