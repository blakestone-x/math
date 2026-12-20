"""Rational bounds on all discarded contributions."""
from math import comb
from fractions import Fraction as Q
if not __debug__:raise RuntimeError('Enable assertions')

a,b,h,k,u,L=map(Q,['0.000826','0.000308','0.25','0.197','11.9','0.000067'])
assert (4*k/(100-4**2))**10<Q(1,10**19)
assert (Q('11.25')-100/Q('11.25'))/k>u
assert (100/Q('8.75')-Q('8.75'))/k>u
def H(j,i):
    return 2*sum(comb(j,r)*i**(j-r)*h**(r-3)/(3-r) for r in range(j+1))
def show(label,x):
    print(label,'upper',-(-x*10**16//1),'e-16')

R=[]
for j in range(3):
    X=4*(Q(9,8)*a**4*H(j,0)+9*b**4*H(j,2))
    C=2*4**(j+1)*Q(1,10**19)+2*(a*a+4*b*b)**2*Q(4)**(j-3)/(3-j)
    B=2*k*sum(comb(j,r)*10**(j-r)*k**r*u**(r-9)/(9-r) for r in range(j+1))
    print('moment',j)
    for label,v in [('X',X),('C',C),('B',B)]:show(label,v)
    R.append(X+C+2*(2*B+2*C))
    if j==0:
        read=X+2*C
        field=(X+C+2*B+2*C)/L
        show('current',read)
        show('particle rate',field)
        assert read<Q('1.1e-10') and field<Q('1.9e-6')
    if j==1:
        show('energy rate',(X+C)/L)
        assert (X+C)/L<Q('1.1e-6')
for j in range(2):
    D=(Q('3.2')*R[j]+R[j+1])/(4*Q('3.28')*Q('.45')**3*L)
    X=Q('3.2')*D+R[j]/(4*Q('.45')*L)
    show('Jacobian row '+str(j),X)
    assert D<X<Q('.00032')
