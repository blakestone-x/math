from fractions import Fraction as F
from math import factorial,isqrt
from itertools import combinations

c6=lambda t:sum((-1)**k*t**(2*k)/factorial(2*k) for k in range(4))
for D,t,p,k,a in ((F('1.143'),F('.3555'),F('.5055'),F(6),6),
                   (F('1.194'),F('.4058'),F('.578'),F('4.898'),5)):
    assert c6(t)>(D+1)/(2*D) and c6(p)>1/D and k*t+2*p>F(22,7)
assert F('4.898')**2<24
assert F('1.732')**2<3 and F('1.414')**2<2
assert 4*F('1.143')-3<F('1.732')
assert 3*F('1.194')-2<F('1.732')
assert F('.219')**2+F('1.732')*F('.219')>F('1.194')**2-1
assert F('1.194')+3*F('.219')/F('1.414')<F('1.659')<F('1.732')
print("original angular and support-normal scales: exact")
def c(i):
    if i==0:return 0
    z=12*i-3;s=isqrt(z)
    return 3*i-s-(s*s!=z)
assert [c(i) for i in range(6)]==[0,0,1,3,5,7]
scores=[]
for i in range(6):
    E=list(combinations(range(i),2));best=0
    for mask in range(1<<len(E)):
        h=mask.bit_count()
        if h>c(i):continue
        Fset=[e for k,e in enumerate(E) if mask>>k&1]
        tau=min(B.bit_count() for B in range(1<<i)
                 if all((B>>x&1) or (B>>y&1) for x,y in Fset))
        best=max(best,h-tau)
    scores.append(3*i+best)
assert scores==[0,3,6,10,15,20]
print("pin-incident bounds at i=0..5:",scores)
print("minimum sufficient r at i=0..5:",[x-j for j,x in enumerate(scores)])
