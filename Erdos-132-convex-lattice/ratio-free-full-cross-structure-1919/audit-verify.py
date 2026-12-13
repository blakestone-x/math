"""Exact 1919/1923 scalar margins, symbolic signed-height formulas and cyclic slots."""
import sympy as s
from fractions import Fraction as Q
x,y,u,v,H,b=s.symbols('x y u v H b')
sq=lambda a,z:a**2+z**2
avg=(sq(u+x/2,v)+sq(u-x/2,v))/2
assert s.expand(avg-sq(u,v-b)-x*x/4-2*b*v+b*b)==0
ex=sq(u+x/2,v)-x*x-(sq(u-y/2,v-H)-1)
assert s.expand(ex-(x+y)*(u-x/2)-2*H*v).subs(H**2,1-(x-y)**2/4).expand()==0
assert s.expand((1-(x-y)**2/4)-(1-x*x/4)-(2*x*y-y*y)/4)==0
Qf=lambda x:Q(str(x))
c=Qf(1.73205)
assert c*c<3
D=2/c
assert 3/(4*D)>Qf(.8)**2
assert Qf(.51)**2*35>9
assert 2*c*Qf(.29)>1 and Qf(.8)-Qf(.51)==Qf(.29)
assert D<(2+c)/(1+c)
s2=Qf(1.41421)
assert s2*s2<2
P=3-2*s2
den=2*Qf(1.0824)-c
assert 1+P<Qf(1.0824)**2
assert (1+Qf(1.0824))/c<Qf(1.203)
assert (c-P/den)/den>3
assert Qf(1.203)*(c-Qf(1.203))>3*P
print('PASS; signed comparison, exterior half-plane, strict gamma and radius margins')
def edge(i,j):return frozenset((i,j))
labels=count=0
for f in range(3,9):
    n=2*f
    A=lambda i:i%n
    J=lambda i:n+i%n
    slots={}; rows=[]
    for i in range(n):
        ar=[edge(w,z) for w in (A(i+f),J(i)) for z in (A(i+2),J(i+f+1))]
        for e in ar:
            assert e not in slots and len(e)==2
            slots[e]=i
        rows.append(ar)
    for k in range(n):
        for sign in [-1,1]:
            assert edge(A(k+f),A(k+2*sign)) in slots
            assert edge(J(k),J(k+f+sign)) in slots
        assert slots[edge(J(k),A(k-1))]==(k-f-1)%n
        assert slots[edge(J(k),A(k+2))]==k
    for mask in range(1<<n):
        for i,row in enumerate(rows):
            L=(mask>>i)&1
            R=(mask>>((i+f+1)%n))&1
            top=2*L+R
            for k in range(4):
                if ((k//2)<=L and (k%2)<=R):
                    assert k|top==top
                    count+=1
        labels+=1
print("all subsets of junctions at f=3..8:",labels,"feasible cells:",count)
