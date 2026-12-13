"""Exact auxiliary checks; Python 3.9+, no numerical thresholds.

The long synthetic caps actually hit the rich next-match branch: 48 hits
for m=96. Both distinct and coincident circle centers are included.
"""
from fractions import Fraction as F
from collections import defaultdict, Counter
from itertools import combinations
from math import isqrt, lcm


def sub(p,q):
    return p[0]-q[0],p[1]-q[1]


def det(p,q):
    return p[0]*q[1]-p[1]*q[0]


def sq(p,q=(0,0)):
    a,b=sub(p,q)
    return a*a+b*b


def lattice(points):
    z=lcm(*(w.denominator for p in points for w in p))
    return [(int(x*z),int(y*z)) for x,y in points]


def cap(P):
    d=[sub(b,a) for a,b in zip(P,P[1:])]
    assert all(x>abs(y) for x,y in d)
    assert all(det(a,b)<0 for a,b in zip(d,d[1:]))


def census(P):
    cap(P)
    m=(len(P)-1)//2
    assert 2*m+1==len(P)
    A,X=P[:m+1],P[m+1:]
    L=isqrt(isqrt(m))
    ranks={v:i for i,v in enumerate(sorted({sq(a,b) for a,b in combinations(P,2)}),1)}
    D=len(ranks)
    table=[[ranks[sq(a,x)] for x in X] for a in A]
    assert all(all(x<y for x,y in zip(row,row[1:])) for row in table)
    assert all(all(x>y for x,y in zip(col,col[1:])) for col in zip(*table))
    lengths=[sq(a,b) for a,b in zip(A,A[1:])]
    profiles=defaultdict(list)
    for i in range(m):
        for j in range(m):
            profiles[table[i][j],table[i+1][j]].append((i,j))
    weights={q:max(3*D-m*(q[0]-q[1]),0) for q in profiles}
    assert sum(weights[q]*len(v) for q,v in profiles.items())>=2*D*m*m
    assert sum(w*w for w in weights.values())*m<=9*D**4
    total=sum(len(v)**2 for v in profiles.values())
    assert 9*D**2*total>=4*m**5
    matches=defaultdict(set)
    pins=defaultdict(set)
    equal=0
    for bucket in profiles.values():
        for i,x in bucket:
            for j,y in bucket:
                if lengths[i]==lengths[j]:
                    # Direct oriented frames agree, with common scaling.
                    def frame(a,z):
                        d,e=sub(A[a+1],A[a]),sub(X[z],A[a])
                        return d[0]*e[0]+d[1]*e[1],det(d,e)
                    assert frame(i,x)==frame(j,y)
                    equal+=1
                else:
                    matches[i,j].add((x,y))
                    pins[x,y].add((i,j))
    assert total==equal+sum(map(len,pins.values()))
    fees=Counter()
    options={}
    for (x,y),entries in pins.items():
        order=sorted(entries)
        assert all(i<k and j<l for (i,j),(k,l) in zip(order,order[1:]))
        fees['end']+=1
        for (i,j),(k,l) in zip(order,order[1:]):
            if max(k-i,l-j)>L:
                fees['end']+=1
                continue
            common=matches[i,j]&matches[k,l]
            if len(common)<3:
                fees['short']+=1
                continue
            assert options.setdefault((i,j,k),l)==l
            assert (k==i+1)==(l==j+1)
            if k!=i+1:
                # Check the affine coordinate of the supporting-line crossing.
                def tau(i,k):
                    g=sub(A[k+1],A[k])
                    return F(det(sub(A[k],A[i]),g),det(sub(A[i+1],A[i]),g))
                assert tau(i,k)==tau(j,l)
                fees['disjoint']+=1
            kind='rich' if len(common)**2>=16*m else 'light'
            fees[kind]+=1
    assert fees['end']*(L+1)<=m*m*(L+1+2*(m-1))
    assert fees['short']<=2*m*m*L*L
    assert fees['light']**2<=16*m**5*L**2
    assert len(options)<=m*m*L
    assert sum(fees[z] for z in ('short','rich','light','end'))==total-equal
    return D,equal,total-equal,fees['rich'],fees['disjoint']


def test(name,h,u,v,shift):
    def C(t):
        return 2*t/(1+t*t),(1-t*t)/(h*(1+t*t))
    def U(p):
        x,y=p
        return (99*x+20*y)/101+shift,(99*y-20*x)/101-shift/2
    def S(p):
        return u*p[0],v*p[1]
    assert v*v-1==h*h*(u*u-1)
    a=[C(F(-210+i,1000)) for i in range(48)]
    p=[C(F(10+i,1000)) for i in range(48)]
    # The extra anchor before source index 11 creates a gap that is
    # nonadjacent on both source and image lists.
    aa=[S(z) for z in a]
    bb=[U(z) for z in a]
    A=aa[:11]+[S(C(F(-399,2000)))]+aa[11:]+bb
    X=p+[U(S(z)) for z in p]
    out=census(lattice(A+X))
    if u!=1:
        assert out[3]>0 and out[4]>0
    for i,z in enumerate(aa):
        lam=u*u-1
        # Matrix equation (B8) for Q=1-X^2-h^2 Y^2.
        xx,yy=z
        assert (1+lam)*(1+lam*h*h)*(sq(z)-lam) == \
               xx*xx*(1+lam*h*h)+yy*yy*(1+lam)
        for x,y in zip(p,X[len(p):]):
            assert sq(z,x)==sq(bb[i],y)
            if h==1:
                cp=(shift,-shift/2)
                assert sq(x)==sq(bb[i],cp)==1
                assert sq(y,cp)==sq(z)==u*u
    print(name, *out)


print("cap: D, equal matches, unequal matches, rich charges, disjoint >=3 charges")
eps=F(1,10**7)
test('isometry',F(1),F(1),F(1),F(0))
test('concentric',F(1),1+eps,1+eps,F(0))
test('displaced',F(1),1+eps,1+eps,eps/2)
for h in (1+eps,1-eps):
    a=h*h-(h*h-1)*eps
    delta=2*(h*h-a)/(a*a-h*h)
    test('elliptic',h,1+delta,1+a*delta,eps/3)
assert (F(7,3)-F(19,18)**2)**2>F(4,3)
assert (16-6-F(50,9)-1)**2>F(14,3)+F(3,2)+1
assert F(4,9*20**3)==F(1,18000)
for M in range(10,10001):
    assert (M+3)//4>=2*(M//10)+1
print("auxiliary exact checks passed")
