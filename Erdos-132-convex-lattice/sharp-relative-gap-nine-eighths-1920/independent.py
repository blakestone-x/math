"""Independent small exact diagnostic, no author imports and no geometric cutoff."""
from fractions import Fraction as F
from itertools import product
# Independent relaxed polytope: exact coefficient and high equality cases.
rows=hits=0
for h in range(1,20):
    for a in range(h+1):
      for q in range(1+min(a,h-a)//2):
       for v in range(min(a,h-a)-2*q+1):
        for l in range(h-a-2*q-v+1):
         for L in range(a+1):
            b=h-a
            N=h-L+q+v
            # Add continuous u>=0. Max of min(N,T+3u)/(h+u) occurs
            # at zero or where the two coincide (or tends to 0 at infinity).
            for scale,T,den,num in [
                (2,2*(b-v)+min(4*L+l,2*(a+L)),25,27),
                (9,9*b+min(13*L+3*l,18*L),8,9)]:
                u3=max(0,scale*N-T)
                left=3*den*min(scale*N,T+u3)
                right=num*(3*scale*h+u3)
                assert left<=right
                if scale==9 and left==right:
                    hits+=1
                    assert (L,l,q)==(0,0,0) and a==b==v and u3==2*scale*a
                rows+=1
print("Relaxed integer slices with continuous unused sites",rows,"high equality slices",hits)
# Orientation at an incoming B->U. If angle beta<=xi<=3beta<=.09,
# cos(theta)<=sin(xi), theta in (xi-pi/2,xi+pi/2)
# forces theta in [pi/2-xi,pi/2+xi), width < pi/3. Low and high
# constants below use rational one-sided relaxations.
d=F(3,100)
assert (F(1,2)+d)/F(99,100) < F(54,100)
assert F(1,2)/F(99,100) < F(51,100)
assert F(5,2)*F(5,9)+F(51,40)<F(27,10)
assert d*F(27,10)<F(1,2) and 2*d*(F(27,10)+F(5,9))<F(1,2)
a=F(49,100)
assert 1-a*a/2+a**4/24<F(90,101)
assert 2*a+d<F(314,300)
assert 1-d*d/8>F(95,100)>F(9,10)+F(5*5,4*200)
# Direct enumeration of orientation and contact masks on ordered paths.
tried=allowed=0
for k in range(2,9):
    for seq in product((-1,0,1),repeat=k):
        d=sum(x!=0 for x in seq)
        # maximal number of links compatible with mixed offset geometry
        e=sum(1 for x,y in zip(seq,seq[1:]) if not x or not y or x<y)
        for linked in range(e+1):
            assert e+d-(d>0)<=2*(k-1)
            assert 9*(linked+d-(d>0))<=13*(k-1)+3*d
            allowed+=1
        tried+=1
print("Direct offset words",tried,"compatible path-count checks",allowed)
# Odd ring rank/multiplicity via regular polygon angles in half-turn units.
r=0
for k in range(7,160,2):
    ranks={}
    for i in range(k):
        for j in range(i):
            g=min(i-j,k-i+j)
            ranks[g]=ranks.get(g,0)+1
    assert len(ranks)==k//2 and set(ranks.values())=={k}
    for u in range(1,201):
        h=1
        while (h+1)**2<=u:h+=1
        assert 2*h*(h-1)+(h-1)**2>=3*u-10*h
        r+=1
print("Angle and patch count checks",r)
