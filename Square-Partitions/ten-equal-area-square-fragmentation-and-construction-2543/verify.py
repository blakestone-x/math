"""Exact rational comparison audit for theorem.md, independent of rational.py.
No floating point; python3 -IB verify.py.  Only standard library.
"""
from fractions import Fraction as F
from math import isqrt

K=10**16
def lo(x):
    y=F(x)
    assert y>=0
    return F(isqrt(y.numerator*K*K//y.denominator), K)
def hi(x):
    return lo(x)+F(1,K)

# Each bracket for atan(t) is an even partial sum followed by
# the next odd one, counting terms starting at one.
def atan(t):
    assert 0<t<1
    p=sum((-1)**k*t**(2*k+1)/(2*k+1) for k in range(30))
    return p,p+t**61/61
l,u=atan(F(1,5)); v,w=atan(F(1,239))
pl,pu=16*l-4*w,16*u-4*v
sl,su=atan(F(1,3))    # arcsin(3/5)=2 atan(1/3)
a=F(1,10)
al,au=lo(a),hi(a)
jl,ju=2*lo(pl),2*hi(pu)
def floor6(x):
    k=(x*10**6).__ceil__()-1
    return '%d.%06d'%(k//10**6,k%10**6)
def ceil6(x):
    k=(x*10**6).__floor__()+1
    return '%d.%06d'%(k//10**6,k%10**6)
def over(name,x,v):
    assert x>F(v),(name,x,v)
    print(name,'>',floor6(x))
def under(name,x,v):
    assert x<F(v),(name,x,v)
    print(name,'<',ceil6(x))

# Weak price, corner discount d, and compulsory central payment.
t=F(3,5); h=F('.47'); m=(1-2*h)**2
B=pl/2+2*sl+F(12,25)
c=2*lo(B); C=2*hi(pu/2+2*su+F(12,25))
b=2*lo(pl/4+2*sl+F(12,25)+t*t)
ell=2*lo(B-pu/6-hi(3)/4-t)
assert 2*t>ju*au and 4*t*h>ju*au
assert b>(1+hi(2))*(C-b)
assert h>(ju-ell)*au
assert jl*lo(m)-C*m/al>(ju-c)*au
over('Universal floor',((5*c+4*b+jl)*al)/2-2*t,'3.8611')

# Strong price.  Upper case C is an upper endpoint on c.
tl,tu=lo(F(1,2)),hi(F(1,2))
c=2*lo(3*pl/4+F(1,2)); C=2*hi(3*pu/4+F(1,2))
b2=4*(pl/2+1)
ell=2*lo(3*pl/4+F(1,2)-pu/6-hi(3)/4-tu)
D=F('.1783'); h=F('.435'); side=1-2*h
assert (C-D)**2+D**2<b2 and c>D and jl>C
assert 2*tl>ju*au and 4*tl*h>ju*au
assert h>(ju-ell)*au
assert jl*side-C*side**2/al>(ju-c)*au
debit=(jl-C)*al
B=(10*c-4*D)*al
R=2*F('4.23')+4*tu-B
patch=min(debit,4*side*(1-C/jl))
under('Root excess',(R-patch)/(c*al),'0.75')
under('At 4.23, price of any one piece',C*au+R,'1.895')
assert (1+tl)*F('.89')-(1-tl)*a-C*au>R/2
U=C*au+2*F('4.245')+4*tu-B
under('At 4.245, price of any one piece',U,'1.925')
assert U<2 and U*tu-1<h
alpha=F(2,5); beta=F(8,15)
assert 2*beta-beta**2*alpha**2>1 and F(4,5)>tu
assert 4*(F(4,5)-tu)*(F(3,5)-alpha)>2*D*D
assert c/au>2*alpha
span=B+2*D*al+1+tl-beta*alpha**2/3+2*alpha*a-C*au+debit-4*tu
over('Spanning floor',span/2,'4.2447')
assert 4*D*al>0

# Fragmentation.  Fractions, including the tails, are normalized by 1/10.
q=F(3,4)
def f(x):
    return lo(x)+lo(1-x)-1
T=F('.70')
e0=[k*lo(1-s)+lo(1-k*(1-s))-1+f(T-s)
    for k,s in ((2,F(1,2)),(3,F(2,3)),(3,T))]
over('Zero extra: endpoint minimum',min(e0),q)
T=F('.335'); tau=2-hi(2)
assert T/2<T*tau and F(1,3)<T
e1=[f(x)+tau*(lo(x)+lo(T-x)) for x in (T/2,F(1,3))]
e1+=[lo(x)+lo(y)+lo(1-x-y)-1+f(T-y)
     for x in (F(1,3),F(1,2)) for y in (F(0),1-2*x)]
over('One extra: endpoint minimum',min(e1),q)
for r,w in [(2,'.09'),(3,'.055'),(4,'.04'),(5,'.031'),(6,'.026')]:
    T=F(w)
    assert T<F('.3') and (r+1)*T<1
    over(str(r)+' extras: endpoint minimum',
         min((k+r)*lo(T/k)+lo(1-T-r*T/k)-1 for k in range(1,r+1)),q)
tail=[2*lo(F(1,6))+lo(F(1)-F(2,18))-1]
tail+=[(k+3)*lo(F(1,18*k))+lo(1-F(1,18)-F(1,6*k))-1 for k in [1,2]]
over('Uniform tail: lower envelope',min(tail),q)
assert 2*(lo(2)-1)>q and 1/(1+q)**2==F(16,49)
print('PASS')
