"""Auxiliary exact checks; Python >=3.9, no dependencies besides the standard library."""
from itertools import product, combinations
from fractions import Fraction as F
from math import comb
from random import Random


def rank(A):
    M = [list(map(F, row)) for row in A]
    h = 0
    for j in range(len(M[0])):
        p = next((i for i in range(h, len(M)) if M[i][j]), None)
        if p is None:
            continue
        M[p], M[h] = M[h], M[p]
        u = M[h][j]
        M[h] = [a/u for a in M[h]]
        for i in range(h+1, len(M)):
            c = M[i][j]
            M[i] = [a-c*b for a,b in zip(M[i], M[h])]
        h += 1
    return h


from math import gcd

# Expansion on W_4. Formal variables z,w and independent a,b,c,d
# with A=z^2+a*z+b*w and B=w^2+c*w+d*z.
def mul(P,Q):
    R={}
    for (i,j),x in P.items():
        for (k,l),y in Q.items():
            p=i+k,j+l
            R[p]=R.get(p,0)+x*y
    return R


def radial(n,M):
    return {(i,j):(-1)**(i+j)*comb(n,i)*comb(n,j)*M.get((n-i,n-j),0)
            for i,j in product(range(n+1),repeat=2)}


rng = Random(2548)
for trial in range(250):
    a,b,c,d = [rng.randint(-4,4) for _ in range(4)]
    M={(i,4-i):rng.randint(-5,5) for i in range(5)}
    M[2,3]=-a*M[1,3]-d*M[3,1]
    M[3,2]=-b*M[1,3]-c*M[3,1]
    T={(1,1):1}
    A={(2,0):1,(1,0):a,(0,1):b}
    B={(0,2):1,(0,1):c,(1,0):d}
    P=radial(3,M)
    for ij,x in P.items():
        assert x==3*M[1,3]*A.get(ij,0)+9*M[2,2]*T.get(ij,0)+3*M[3,1]*B.get(ij,0)
    Q=radial(4,M)
    for i,(U,V) in enumerate(((A,A),(A,T),(T,T),(B,T),(B,B))):
        for key,m in mul(U,V).items():
            Q[key]-=comb(4,i)**2*M[i,4-i]*m
    assert all(v==0 for (i,j),v in Q.items() if i+j>=4)
    assert Q[2,1]==8*(a*M[1,3]+d*M[3,1])-2*b*M[0,4]
    assert Q[1,2]==8*(b*M[1,3]+c*M[3,1])-2*d*M[4,0]
print("Exact fourth-moment cancellations:", trial+1)

# Cone identities at integral points.
def q(x,y):
    return x*x+y*y,x*x-y*y,2*x*y


pts=list(product(range(-2,3),repeat=2))
assert rank([[1,t,u,v,t*t,t*u,t*v,u*u,u*v,v*v] for t,u,v in map(lambda p:q(*p),pts)])==9
for (x,y),(r,s) in product(pts,repeat=2):
    assert sum(a*b for a,b in zip(q(x,y),q(r,s)))==2*(x*r+y*s)**2
assert F(1,4)-F(1,2)-F(1,2)==-F(3,4)
print("Cone dot-product tests:",len(pts)**2)

# Leading minors and the extra quintic test.
def det(a,b,c):
    return sum(a[i]*(b[i-2]*c[i-1]-c[i-2]*b[i-1]) for i in range(3))


for x,y in product(range(-4,5),repeat=2):
    B=[[y,-x,0,0],[0,y,-x,0],[0,0,y,-x]]
    assert [(-1)**(i+1)*det(*(r[:i]+r[i+1:] for r in B)) for i in range(4)]==[x**(3-k)*y**k for k in range(4)]
def t(n):
    return [[int(j in (i,i+2)) for j in range(n+1)] for i in range(n-1)]


tests=0
for P in product((-1,0,1),repeat=6):
    if rank(t(5)+[P])==4:
        continue
    assert rank(t(6)+[[*P,0],[0,*P]])==7
    tests+=1
assert comb(7,2)-5 < 19 and 19-comb(4,2)==13
print("Extra real quintic tests:",tests)
degrees=[sum(gcd(j,n)==1 for j in range(1,n))//2 for n in range(13,20)]
assert degrees==[6,3,4,4,8,3,9]
print("Half-totients at 13 through 19:", degrees)

# Possible omitted concurrence triples on the five rows of a fixed
# column. Distinct triples cannot share two indices.
I=set(range(5))
T=list(map(set,combinations(I,3)))
counts=[]
for n in range(4):
    s=0
    for triples in combinations(T,n):
        if any(len(a&b)>1 for a,b in combinations(triples,2)):
            continue
        bad=[I-a for a in triples]
        assert all(not a&b for a,b in combinations(bad,2))
        seen={0}
        for _ in range(4):
            seen|={j for j in I if any({i,j} not in bad for i in seen)}
        assert seen==I
        s+=1
    counts.append(s)
assert counts==[1,10,15,0]
print("Admissible omitted triple sets, size 0 through 3:", counts)
assert [4-e for e in range(3) if 4-e<=2]==[2]
for e in (0,1):
    V=4-e
    assert 2*V-6==2-2*e and V+6-8==2-e
print("PASS: auxiliary checks of the common-plane proof.")
