from fractions import Fraction as F

# The root t=2 cos(40 degrees) lies above 1 and is unique there.
t=(F('1.53208888623'),F('1.53208888625'))
f=lambda x:x**3-3*x+1
assert 1<t[0]<t[1]<2 and f(t[0])<0<f(t[1])
C=lambda x:(F(x),F(x))
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    v=[x*y for x in a for y in b]
    return min(v),max(v)
E=[C(2),t]
for _ in range(2,5):E.append(sub(mul(t,E[-1]),E[-2]))
old=[sub(C(2),e) for e in E[1:]]
assert all(a[1]<b[0] for a,b in zip(old,old[1:]))
a0=F('0.93969262')
d1=F('1.96961551')
assert a0**2<add(C(2),t)[0]/4 # lower bound on cos(20 degrees)
assert old[-1][1]<d1**2      # upper bound on L
s=(a0,d1-1)
assert (1+s[0])**2>old[2][1] # k=0 can only hit the largest old length
for k in range(1,5):
    u=add(add(C(1),mul(s,s)),mul(s,E[k]))
    assert all(u[1]<d[0] or d[1]<u[0] for d in old)
    print(f'PASS reflection offset {k} cannot give an old length')
print('PASS offset 0 can hit only the old diameter, then s=L-1')
