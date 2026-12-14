from fractions import Fraction as F
from itertools import combinations
if not __debug__:
    raise RuntimeError("run with assertions enabled")

# (p,a,b,v); the actual vertical coefficient is sqrt(g)*b.
def z(p=0,a=0,b=0,v=0):
    return tuple(map(F,(p,a,b,v)))
def sub(u,v):
    return tuple(a-b for a,b in zip(u,v))
def add(u,v):
    return tuple(a+b for a,b in zip(u,v))
def scale(t,u):
    return tuple(t*x for x in u)
def q(u,g=3):
    p,a,b,v=u
    return a*a+g*b*b-2*p*v
def ip(u,v,g=3):
    return (q(add(u,v),g)-q(u,g)-q(v,g))/2
def proj(u):
    return [u[0],u[1],u[3]]
def rank(rows):
    a=[list(map(F,r)) for r in rows]
    n=0
    for j in range(len(a[0])):
        t=next((i for i in range(n,len(a)) if a[i][j]),None)
        if t is None: continue
        a[n],a[t]=a[t],a[n]
        a[n]=[x/a[n][j] for x in a[n]]
        for i in range(n+1,len(a)):
            a[i]=[x-a[i][j]*y for x,y in zip(a[i],a[n])]
        n+=1
        if n==len(a): break
    return n
def check3(rows,top,g=3):
    assert all(q(sub(top,r),g)==1 for r in rows)
    assert all(q(sub(r,s),g)==1 for r,s in zip(rows,rows[1:]))
    assert top[2]==rows[0][2]==rows[-1][2]
    return rank([proj(sub(r,rows[0])) for r in rows[1:]])

A=z(a=1);D=z(a=-1)
B=z(p=1,a=F(1,2),v=F(-3,8))
C=z(p=2,a=F(-1,2),b=F(1,2))
assert check3([A,B,C,D],z())==3
print("Exact unit-support and affine-rank-three fixture passes.")

C=z(p=1,a=F(-1,2),v=F(-3,8))
R=[A,B,C,D]
assert check3(R,z())==2
d=z(p=1,v=F(3,8))
assert q(d)==F(-3,4) and all(ip(d,sub(j,A))==0 for j in R)
assert [q(sub(scale(t,d),A))-1 for t in map(F,(-2,-1,0,1,2))]==[F(-3,4)*t*t for t in map(F,(-2,-1,0,1,2))]
print("Rank-two line with a nonflat norm equation passes.")

B=z(p=1,a=F(1,2),b=F(1,2));C=z(p=2,a=F(-1,2),b=F(1,2))
R=[A,B,C,D];d=z(p=1)
for t in map(F,(-4,0,3)):
    assert check3(R,scale(t,d))==2
assert q(d)==0 and all(ip(d,j)==0 for j in R)
print("Rank-two flat null-line fixture passes.")

B=z(a=F(1,2),b=F(1,2));C=z(a=F(-1,2),b=F(1,2))
R=[A,B,C,D]
assert check3(R,z())==1
assert check3(R,z(p=2))==1 and check3(R,z(v=3))==1
assert q(z(p=2,v=3))==-12
A=z(a=F(1,2));D=z(a=F(-1,2));B=D;C=A
assert check3([A,B,C,D],z(p=1,v=F(-3,8)))==1
assert A==C and B==D
print("Both positive rank-one circle radii and null axes pass.")

A=z();D=A
B=z(p=1,b=F(1,2),v=F(-3,8))
C=z(p=1,b=F(-1,2),v=F(-3,8))
assert q(B,1)==q(C,1)==q(sub(B,C),1)==1
assert q(B,1)*q(C,1)-ip(B,C,1)**2==F(3,4)
assert proj(B)==proj(C) and sub(B,C)==z(b=1)
print("Identical-endpoint rank-one obstruction fixture passes.")

def dot2(P,Q):return sum(a*b for a,b in zip(P,Q))
O=(F(2,5),F(0))
for k in (F(-2),F(0),F(3)):
    for U in ((F(1,2),F(-2,3)),(F(-7,3),F(-5,7)),(F(1,4),F(-3,2))):
        s=dot2(U,U);X=tuple(u/s for u in U)
        for n in ((F(1),F(0)),(F(0),F(1)),(F(3,5),F(4,5))):
            assert dot2(n,n)==1
            for h in (F(-3,7),F(0),F(5,8)):
                # Divide the original circle-support value by |x-O|^2.
                val=dot2(n,X)+(k+h)*dot2(X,X)/2
                assert s*val==dot2(n,U)+(k+h)/2
        d=z(p=k,a=-k*O[0],v=k*O[0]*O[0]/2)
        assert q(d)==0
        for Z in ((F(3,5),F(-2,3)),(F(0),F(-1,3))):
            x,y=Z
            u=k*(x*x+y*y)/2+d[1]*x+d[3]
            assert u==k*((x-O[0])**2+y*y)/2
print("Exact null-square and inversion common-shift identities pass.")

# Two intersections of F=x^2+y^2-1 and G=x^2+y^2-x-1.
def det(u,v):return u[0]*v[1]-u[1]*v[0]
sg=[]
for x,y in ((F(0),F(-1)),(F(0),F(1))):
    assert x*x+y*y-1==x*x+y*y-x-1==0
    sg.append(det((2*x,2*y),(2*x-1,2*y)))
assert sg==[-2,2]
print("Exact two-intersection orientation sign control passes.")
