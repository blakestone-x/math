"""Independent explicit polygons, intersection tests, edge lengths, and dilation."""
from fractions import Fraction as Q
from math import isqrt,lcm
n=40; a=Q("0.545"); H=5*a; l=Q("0.38075"); z=Q("0.6576")
def root(x,d):
    return Q(isqrt(x.numerator*d*d//x.denominator),d)
def arm(w,b,x0,sgn):
    p=[(x0,Q(0))]
    for j in range(n):
        s=Q(2*j+1,2*n)*Q(b)
        delta=w/n*root(s*s/(1-s*s),10**10)
        p.append((x0+sgn*w*(j+1)/n,p[-1][1]+delta))
    return [(x,y-p[-1][1]) for x,y in p]
def integ(P,flip=False):
    return sum((2-u-x if flip else u+x)*(y-v)/2 for (u,v),(x,y) in zip(P,P[1:]))
def shoelace(P):
    return abs(sum(u*y-v*x for (u,v),(x,y) in zip(P,P[1:]+P[:1])))/2
def join(*polys):
    p=polys[0][:]
    for q in polys[1:]:
        assert p[-1]==q[0]
        p.extend(q[1:])
    return p
L=arm(z,"0.6913",0,1)
R=arm(1-z,"0.2802",1,-1)
J=[(x,-y) for x,y in reversed(arm(l,"0.0887",0,1))]
curve=[(z+(l-z)*Q(j,n)+Q('0.08656')*Q(j*(n-j),n*n),Q(j,n)) for j in range(n+1)]
t=(a-integ(join(L,[(z,0)]))-integ(J))/integ(curve)
J=[(x,y+t) for x,y in J]
C=[(x,t*y) for x,y in curve]
T=4*a-2*(integ(L)+integ(R,True))
def rotate(P):return [(1-x,T-y) for x,y in P]
mid=[C[-1],rotate(C)[-1]]
narrow=join(L,C,J)
broad=join(R,C,mid,rotate(J))
block=join(L,list(reversed(R)))+rotate(join(L,list(reversed(R))))
assert shoelace(block)==4*a and H-shoelace(block)==a
assert all(shoelace(p)==a for p in (narrow,broad,rotate(narrow),rotate(broad)))
allarms=[L,R,J,C]+list(map(rotate,[L,R,J,C]))+[mid]
edges=[(p,q) for arm in allarms for p,q in zip(arm,arm[1:])]
D=lcm(*(u.denominator for edge in edges for P in edge for u in P))
def fix(P):return tuple(int(u*D) for u in P)
E=[(fix(p),fix(q)) for p,q in edges]
rights=[y for edge in E for x,y in edge]
assert max(rights)-min(rights)<H*D
def area(A,B,C):return (B[0]-A[0])*(C[1]-A[1])-(B[1]-A[1])*(C[0]-A[0])
def col(A,B,C):return area(A,B,C)==0 and all(min(A[i],B[i])<=C[i]<=max(A[i],B[i]) for i in range(2))
for j,(A,B) in enumerate(E):
    assert A!=B and all(0<=x<=D for x,y in (A,B))
    assert not A[0]==B[0] in (0,D)
    for C,F in E[:j]:
        assert len({A,B,C,F})>=3
        for u,v,t0 in [(A,B,C),(A,B,F),(C,F,A),(C,F,B)]:
            assert t0 in (u,v) or not col(u,v,t0)
        assert area(A,B,C)*area(A,B,F)>=0 or area(C,F,A)*area(C,F,B)>=0
def length(value):
    # scale every ordinate by value/a.
    Q0=value/a
    return sum(root(Q((A[0]-B[0])**2+Q0**2*(A[1]-B[1])**2,D*D),10**16)+Q(1,10**16) for A,B in E)
assert len(E)==321
print("all five areas",a,"segments",len(E),"pair intersection tests",len(E)*(len(E)-1)//2)
assert length(a)<Q('4.9999470103')
print("unscaled upper bound",length(a))
i,j=int(a*10**12),int(Q('0.546')*10**12)
while j-i>1:
    h=(i+j)//2
    if length(Q(h,10**12))<5:i=h
    else:j=h
v=Q(i,10**12)
assert length(v)<5
print("scaled area in trillionths",i,"length upper",length(v))
