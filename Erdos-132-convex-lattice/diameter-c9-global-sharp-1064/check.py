from dataclasses import dataclass
from fractions import Fraction as F
from itertools import combinations

# q=(37+15 sqrt(6))/76; q^2=(37/38)q-1/304.
@dataclass(frozen=True)
class K:
    a: F
    b: F
    def __add__(x,y):
        if not isinstance(y,K): y=K(F(y),F(0))
        return K(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x): return K(-x.a,-x.b)
    def __sub__(x,y): return x+-y
    def __rsub__(x,y): return -x+y
    def __mul__(x,y):
        if not isinstance(y,K): y=K(F(y),F(0))
        s=x.b*y.b
        return K(x.a*y.a-s/304,x.a*y.b+x.b*y.a+F(37,38)*s)
    __rmul__=__mul__
    def __truediv__(x,n): return x*F(1,n)
    def sign(x):
        a=x.a+F(37,76)*x.b
        b=F(15,76)*x.b
        sg=lambda z:(z>0)-(z<0)
        if not a:return sg(b)
        if not b or sg(a)==sg(b):return sg(a)
        return sg(a)*sg(a*a-6*b*b)
    def __str__(x): return f'{x.a} + ({x.b})q'

q=K(F(0),F(1))
assert 304*q*q-296*q+1==K(F(0),F(0))
V=[(K(F(1),F(0)),K(F(0),F(0))),(2*q-1,(1+2*q)/15),
   (F(13,30)-2*q/15,F(-1,6)+2*q/3)]
def rot(p):a,b=p;return ((-a-3*b)/2,(a-b)/2)
V+=list(map(rot,V[:3]))+list(map(lambda p:rot(rot(p)),V[:3]))
P=[(F(-31,30)+14*q/15,F(-3,10)+2*q/5),
   ((1+2*q)/15,F(2,3)-2*q/3),
   (F(29,30)-16*q/15,F(-11,30)+4*q/15)]
def d(p,q):
    a,b=p;c,e=q
    return (a-c)*(a-c)+3*(b-e)*(b-e)
def cross(p,q,r):
    a,b=p;c,e=q;g,h=r
    return (c-a)*(h-b)-(e-b)*(g-a)

old=[4-4*q,F(11,5)-8*q/5,F(2,5)+4*q/5,F(4,5)+8*q/5,K(F(3),F(0)),F(6,5)+12*q/5]
assert old[0].sign()==1 and all((b-a).sign()==1 for a,b in zip(old,old[1:]))
word=[1,3,5,6,6,5,4,2,2,4,5,6,6,5,3,2,3,4,6,6,4,1,3,5,6,6,2,4,5,6,2,3,4,1,3,2]
assert [old.index(d(V[i],V[j]))+1 for i,j in combinations(range(9),2)]==word
assert all(d(V[i],V[(i+4)%9])==old[-1] for i in range(9))
W=V+P
assert len(set(W))==12
palette={d(a,b) for a,b in combinations(W,2)}
u=F(22,5)-16*q/5
assert len(palette)==7 and palette==set(old)|{u}
assert 0<u.sign() and (old[-1]-u).sign()==1
for p in P:
    witnesses=[]
    for ids in combinations(range(9),3):
        a,b,c=[V[i] for i in ids];sg=cross(a,b,c).sign()
        if sg and all(sg*cross(x,y,p).sign()==1 for x,y in [(a,b),(b,c),(c,a)]):
            witnesses.append(ids)
    assert witnesses
    print('extra strict-interior triangle',witnesses[0])
print('core squared lengths:', '; '.join(map(str,old)))
print('one new squared length:',u)
print('PASS exact 12 distinct points, 7 distances, diameter C9 preserved')
