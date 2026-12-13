from fractions import Fraction as F
from itertools import product
S=F(31,500); D=1+S
x=F(242,1000)
C=1-x*x/2+x**4/24-x**6/720
assert F(22,91)<x and (2*C-1)*D>1
assert 1-x*x/8>F(991,1000) and 1-D*S/4>F(991,1000)**2
m=F(63,1000)
assert F(991,1000)*m>S
assert 2-F(13,4)*m>F(1795,1000)
assert F(991,1000)+F(1795,2000)>F(188,100)
assert 2*F(991,1000)/D>F(18,10)
assert 4*(2-D)**2>2*D**2
assert F(991,1000)**2-(1-(2-D)**2)>F(9,10)**2
assert F(9,8)*m<F(71,1000)
assert (1-m)**2-D**2/4>F(77,100)**2 and 1-D**2/4>F(84,100)**2
assert (2/F(161,100))**2+F(71,1000)**2<F(126,100)**2
assert F('0.6876')>F('10.3752')*m and F('4.25')**2>F('1.82')**2*F('3.25')
assert 5*m<8*F('.043')*(1-m)
assert (F('.46')-F('.043'))**2>1-F('.91')**2
assert F('.08')*(1-m)**2>F('2.25')*m**2
assert 3*(2-D)**2>(D+m)**2
assert F('.875')**2*2*F('.825')>D**2
assert F(22,7)/18<F('.175') and m/F('1.75')==F('.036')
assert F(3,45)-F(3,45)**3/6>F('.036')
print("all rational guards pass")
tested=0
for h in range(3,13):
 for edges in product([0,1],repeat=h):
  deg=[edges[i-1]+edges[i] for i in range(h)]
  endpoints=[i for i in range(h) if deg[i]==1]
  for single in product([0,1],repeat=len(endpoints)):
   j=set()
   for i,s in zip(endpoints,single):
    if not s:j.add((i+(1 if edges[i] else -1))%h)
   assert sum(edges)<=sum(single)+deg.count(2)+len(j)
   tested+=1
print("cyclic mask / endpoint tests",tested)