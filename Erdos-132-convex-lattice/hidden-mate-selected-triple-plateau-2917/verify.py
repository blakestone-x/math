"""Exact arithmetic guards and nonvacuous local controls for a hidden selected triple."""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt

assert (1-F(81,500)**2)/F(1143,1000)**2>F(37,50)>F(43,50)**2
assert F(37,50)**2>F(2,5)
assert F(47,50)**2<F(9,10)
assert F(2,5)<F(19,30)**2
assert F(4,3)*(F(1143,1000)-1)/F(16,15)<F(1,5)
assert F(81,500)/F(16,15)<F(19,125)
assert F(308,125)>F(87,37)
assert F(7,6)**2*3>4
assert F(7,6)*F(19,125)<F(211,500)**2
assert 2*F(7,6)*F(1,6)*F(1,7)==F(1,18)
assert F(17,18)>F(15,16)**2
assert F(99,100)**2<1-F(1,144)
for B,A in [(F(2,5),F(211,500)),(F(1,2),F(19,50)),(F(3,5),F(38,125)),(F(19,30),F(19,75))]:
    assert A/(F(99,100)-A)<2*F(37,50)*F(47,50)*(1-2*B/(1+F(43,50)))
assert (F(3,10)-F(3,10)**3/6)**2>F(1,12)
assert F(19,20)**2<F(11,12)
assert 3*F(3,10)**4/(F(19,20)**2*4*F(49,50)*F(5,6))<F(1,50)
assert F(49,50)**2>F(19,20)
assert F(37,50)*F(19,20)>F(1,6)*F(51,50)
assert F(40,19)<F(29,10)*F(19,20)**2
assert F(9,16)+F(1,6)*F(3,4)<F(37,50)
assert F(37,50)*F(47,50)*F(7,4)>1
f=lambda x:1-x+x*x/(4-x)
assert f(F(251,500)**2)<F(1000,1143)**2
assert F(251,500)**2-F(251,1000)<F(1,480)
assert F(99,100)-F(251,1000)>F(25,47)
print("exact analytic rational guards: pass")

def point(x):
    return F(x), F(x)
def add(a,b):
    return a[0]+b[0],a[1]+b[1]
def neg(a):
    return -a[1],-a[0]
def sub(a,b):
    return add(a,neg(b))
def mul(a,b):
    z=[x*y for x in a for y in b]
    return min(z),max(z)
def sq(a):
    if a[1]<0:return sq(neg(a))
    if a[0]<0:return F(0),max(a[0]**2,a[1]**2)
    return a[0]**2,a[1]**2
def root(a):
    assert a[0]>=0
    K=10**22
    def one(x):
        z=isqrt((x.numerator*K*K)//x.denominator)
        lo=F(z,K)
        return lo, lo if lo**2==x else lo+F(1,K)
    return one(a[0])[0],one(a[1])[1]
def cadd(a,b):
    return add(a[0],b[0]),add(a[1],b[1])
def csub(a,b):
    return sub(a[0],b[0]),sub(a[1],b[1])
def cscale(t,a):
    return mul(t,a[0]),mul(t,a[1])
def cmul(a,b):
    return sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))
def conj(a):
    return a[0],neg(a[1])
def norm(a):
    return add(sq(a[0]),sq(a[1]))
def meet(a,b):
    return max(a[0],b[0])<=min(a[1],b[1])

D=point(F(27,25)); one=point(1); zero=point(0)
a=point(F(1,5)); c=root(sub(one,sq(a))); u=(c,a)
u3=cmul(cmul(u,u),u); u5=cmul(cmul(u,u),u3)
q=sub(mul(D,c),root(sub(one,mul(sq(D),sq(a)))))
lam=sub(one,mul(point(2),mul(q,mul(c,point(F(25,27))))))
for mode in ("central","terminal-exterior"):
    if mode=="central":
        middle=2
        pts=[cscale(D,csub(conj(u),conj(u3))),cscale(D,conj(u)),(zero,zero),
             cscale(D,u),cscale(D,csub(u,u3))]
        hidden=(D,zero)
    else:
        middle=1
        pts=[cscale(D,conj(u)),(zero,zero),cscale(D,u),cscale(D,csub(u,u3)),
             cscale(D,cadd(csub(u,u3),u5))]
        sa=point(F(-1,20))
        hidden=cscale(D,(root(sub(one,sq(sa))),sa))
    pts += [cadd((q,zero),cscale(lam,pts[j])) for j in (1,2,3)]+[hidden]
    dia={(j,j+1) for j in range(4)}|{(middle,8)}
    units={(j+d,j+4) for j in (1,2,3) for d in (-1,1)}
    mins={(j,j+4) for j in (1,2,3)}
    low=[]
    for i,j in combinations(range(9),2):
        dij=norm(csub(pts[i],pts[j]))
        if (i,j) in dia: assert meet(dij,sq(D))
        elif (i,j) in units: assert meet(dij,one)
        elif (i,j) in mins: assert meet(dij,sq(q))
        else: assert sq(q)[1]<dij[0]<=dij[1]<1, (mode,i,j,dij)
        low.append(dij)
    right=F(-1); count=0
    for lo,hi in sorted(low,key=lambda z:z[1]):
        if lo>right: count+=1; right=hi
    assert count>=11
    print(mode,"true original metric control; disjoint realized squared labels",count)

S=(1,2,3,5,6)
assert set(range(1,7))<={j-i for i,j in combinations(range(8),2)}
assert set(range(6))<={abs(j-i) for i in S for j in range(8)}
assert set(range(1,5))<={j-i for i,j in combinations(S,2)}
phase={(-3,-1):1,(-1,-1):-1,(1,-1):1,(1,1):-1,(3,1):1}
for a,b in [(-3,-1),(-1,-1)]:
    w=phase.pop((a,b)); assert w==phase.pop((-a,-b))
assert phase=={(1,-1):1}
print("five-selector plateau: required actual lag coverage and exact conjugate cancellation pass")
