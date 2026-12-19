"""Primal comparison and time fractions. Requires the sibling transition.py."""
from fractions import Fraction as F
from transition import D,whole,band,sample
if not __debug__:raise RuntimeError('Run with assertions enabled')

ql,pl=D('1.029739673'),D('.36644582025')
q,p,v=D('1.109972356'),D('.38095044595'),D('2.989218862')
lam=F('.18078200944')
target=F('.180287420')
R=ql/2-pl
for T,r,u in [(2,D('.189193690677080'),ql/4),(1,D('-.274189712533277'),pl-ql)]:
    _,j,_,a=whole(r)
    print('Zero-charge contact',T,'heat error',j-u,flush=True)
    assert abs(j-u)<D('1e-11')
    R-=T*(r*u-a)
print('Zero-charge reserve before error allowance',R,flush=True)
assert R>D('3.5e-10')

lo,hi=D('.337483498834932'),D('3.80429545474165')
def direct(y):
    j=1/(1+(v+y).exp())-1/(1+(v+2*y).exp())
    return 2*j,4*(v+y)*j,2*y*j
i0,q0,c0=band(lo,hi,direct)
R=q/2-p-c0
for T,t,d,n,u in [
    (2,D('.163831293742385'),D('.117537201276556'),(p/v-i0)/2,(q-q0)/4),
    (1,D('-.267190269847944'),D('-.186958063587205'),-p/v+i0,p-q+q0-v*i0)]:
    allmoments=whole(t,d)
    cut=band(v+2*lo/T,v+2*hi/T,lambda x:sample(x,t,d))
    charge,heat,cost,_=[a-b for a,b in zip(allmoments,cut)]
    R-=T*cost
    print('Finite contact',T,'errors',charge-n,heat-u,flush=True)
    assert abs(charge-n)<D('1e-13') and abs(heat-u)<D('1e-13')
print('Finite reserve before moment restoration',R,flush=True)
assert R>D('3.5e-10')
theta=(F('1.066')-F(ql))/(F(q)-F(ql))
lower=(1-theta)*F(pl)+theta*F(p)
upper=target+lam*F('1.066')
print('Right fraction',theta,float(theta))
print('Mixed powers',float(lower),float(upper),'gap',float(upper-lower))
assert F('.37300103504')<lower<upper==F('.37300104206304')
assert upper-lower<F('7.1e-9')
assert max(target+lam*F(x)-F(y) for x,y in [(ql,pl),(q,p)])<F('7.1e-9')
