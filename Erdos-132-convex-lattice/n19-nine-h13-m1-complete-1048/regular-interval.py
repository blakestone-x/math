from fractions import Fraction as F
# 2 cos(2 pi/9) lies in (1,2) and solves x^3-3x+1=0.
x=(F('1.53208888623'),F('1.53208888625'))
f=lambda t:t**3-3*t+1
assert 1<x[0]<x[1]<2 and f(x[0])<0<f(x[1])
def plus(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return plus(a,neg(b))
def mul(a,b):
    q=[s*t for s in a for t in b]
    return min(q),max(q)
def c(a):return (F(a),F(a))
E=[c(2),x]
for i in range(2,5):E.append(sub(mul(x,E[-1]),E[-2]))
# E[i] = 2 cos(2 i pi / 9); d^2 = 2 - E[4].
core=[sub(c(2),z) for z in E[1:]]
d=(F('1.96961550'),F('1.96961551'))
assert d[0]**2<core[3][0]<core[3][1]<d[1]**2
a=sub(d,c(1));a2=mul(a,a)
incident=[plus(plus(c(1),a2),mul(a,z)) for z in E[1:]]
leafpair=mul(a2,core[0])
intervals=sorted(core+incident+[leafpair])
assert len(intervals)==9 and all(u[1]<v[0] for u,v in zip(intervals,intervals[1:]))
print('PASS nine pairwise disjoint exact rational squared-distance intervals')
for lo,hi in intervals:print(f'{float(lo):.9f}..{float(hi):.9f}')
