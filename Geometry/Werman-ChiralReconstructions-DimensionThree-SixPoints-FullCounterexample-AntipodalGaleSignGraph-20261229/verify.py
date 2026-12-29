from itertools import combinations
from math import isqrt
G=[[1,2,-5],[0,0,3],[-7,0,7],[0,7,4],[-2,4,1],[8,-13,-10]]
H=[[-2,7,-3],[6,-3,-2],[-4,-3,-5],[-6,7,-3],[-2,3,3],[8,-11,10]]
U=[[-7,-12,-1,2,0,0],[-42,-49,-12,0,21,0],[1]*6]
V=[[-151,88,-46,169,0,0],[-3,98,64,0,169,0],[1]*6]
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def cross(a,b):
    return [a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]]
def det3(M):return dot(M[0],cross(M[1],M[2]))
def trans(M):return list(map(list,zip(*M)))
def mv(M,v):return [dot(row,v) for row in M]
for A in (G,H):
    assert all(sum(c)==0 for c in zip(*A))
    assert all(det3([A[i] for i in I])!=0 for I in combinations(range(6),3))
for B,A in ((U,G),(V,H)):
    assert any(det3([[B[i][j] for j in I] for i in range(3)]) for I in combinations(range(6),3))
    assert B[-1]==[1]*6
    assert all(dot(row,col)==0 for row in B for col in zip(*A))
def signs(A):
    out=set()
    for i,j in combinations(range(6),2):
        x=cross(A[i],A[j])
        p=0
        for k in range(6):
            w=dot(A[k],x)
            if k in (i,j):assert w==0
            else:
                assert w!=0
                if w>0:p|=1<<k
        for b in range(4):
            z=p|((b&1)<<i)|((b>>1)<<j)
            out.add(z);out.add(z^63)
    return out
S=signs(G)&signs(H)
assert S=={4,6,11,14,25,27,28,29,31,32,34,35,36,38,49,52,57,59}
C1={4,6,14,32,34,35,36,38,52}
C2={x^63 for x in C1}
assert C1.isdisjoint(C2) and C1|C2==S
assert not any((a^b).bit_count()==1 for a in C1 for b in C2)
def connected(A):
    root=next(iter(A));seen={root};q=[root]
    for a in q:
        for j in range(6):
            b=a^(1<<j)
            if b in A and b not in seen:seen.add(b);q.append(b)
    return seen==A
assert connected(C1) and connected(C2)
assert all(any(a^(1<<j) in S for a in S) for j in range(6))
F0=[[-105676,-20332,96740],[27649,44148,47714],[0,0,0]]
F1=[[121457,406079,-6815],[1115838,847372,0],[166999,333998,0]]
for F in (F0,F1):
    assert all(dot(g,mv(F,h))==0 for g,h in zip(G,H))
p,q,r=235850794,-3540670913,-254824482
def f(x):return p*x*x+q*x+r
def mat(x):return [[F0[i][j]+x*F1[i][j] for j in range(3)]for i in range(3)]
for x in (0,1,-1,2):
    assert det3(mat(x))==-6679960*x*f(x)
Delta=q*q-4*p*r
assert Delta==12776752739805608401 and Delta>0 and isqrt(Delta)**2<Delta
def minor(x):
    F=mat(x)
    return F[0][0]*F[1][1]-F[0][1]*F[1][0]
for x in (0,1,-1):
    assert minor(x)==-350199118198*x*x-72725259891*x-4103224580
assert (-350199118198)*r!=(-4103224580)*p
for g,h in zip(G,H):
    u=[mv(trans(F),g)[0] for F in (F0,F1)]
    v=[mv(F,h)[0] for F in (F0,F1)]
    assert any(u) and any(v)
I=[(0,1,2),(0,3,4),(0,1,3),(0,2,4)]
dG=[det3([G[i]for i in J]) for J in I]
dH=[det3([H[i]for i in J]) for J in I]
assert dG==[-42,-95,-21,98] and dH==[338,120,92,196]
assert dG[0]*dG[1]*dH[2]*dH[3]!=dH[0]*dH[1]*dG[2]*dG[3]
print("All signs, all six subset edges, antipodal obstruction and algebraic ordinary reconstruction: PASS")

