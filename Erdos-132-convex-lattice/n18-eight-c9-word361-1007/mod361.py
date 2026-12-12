from itertools import combinations,product
from math import isqrt
E=list(combinations(range(9),2))
W=(1,3,6,8,8,6,5,3,2,5,7,8,8,7,4,3,4,5,8,8,5,1,3,6,8,8,2,5,7,8,3,4,5,1,3,2)

def scan(p,t):
    def m(a):return a%p
    def inv(a):return pow(a,-1,p)
    if (1-2*t)%p==0:return
    half=inv(2)
    x=m((2*t*t-t-3*half)*inv(1-2*t))
    b=m(half+t-t*t)
    U=[(1,0),(x,b),(m(t*half),m(3*t*half))]
    def rotate(X):
        a,b=X
        return m(-(a+b)*half),m((3*a-b)*half)
    V=U+list(map(rotate,U))+[rotate(rotate(a))for a in U]
    def d(X,Y):return m((X[0]-Y[0])**2+(X[1]-Y[1])**2*inv(3))
    D={}
    for (a,b),k in zip(E,W):
        z=d(V[a],V[b])
        if D.setdefault(k,z)!=z:return
    if len(set(D.values())|{0})!=9:return
    P=set(D.values());Q=[]
    for (a,b),(c,e),(f,g) in combinations(V,3):
        A,B,C,E0=2*(a-c),2*(b-e)*inv(3),2*(a-f),2*(b-g)*inv(3)
        det=m(A*E0-B*C)
        if det:break
    else:return
    for i,j,k in product(P,repeat=3):
        x=(m(inv(det)*(E0*(j-i)-B*(k-i))),m(inv(det)*(A*(k-i)-C*(j-i))))
        if all(d(x,y) in P for y in V):Q.append(x)
    return Q,det

# Irreducibility over F_5: if reducible, a quartic has a monic divisor of degree 1 or 2.
def rem(f,g,p):
    f=list(f)
    while len(f)>=len(g):
        a=f[-1];k=len(f)-len(g)
        for j,b in enumerate(g):f[k+j]=(f[k+j]-a*b)%p
        while f and f[-1]==0:f.pop()
    return f
F=[2,2,0,-7,2]
assert all(rem(F,[*c,1],5) for n in (1,2) for c in product(range(5),repeat=n))
I={e:i for i,e in enumerate(E)}
rank=lambda a,b:W[I[tuple(sorted((a%9,b%9)))]]
assert all(rank(a,b)==rank(a+3,b+3) for a,b in E)
assert rank(0,2)==rank(0,8)
assert rank(0,4)==rank(1,5)==rank(0,5)==8
assert rank(0,7)==rank(2,5)==5
p,t=43,5
assert all(p%d for d in range(2,isqrt(p)+1))
assert (2*t**4-7*t**3+2*t+2)%p==0
matches=scan(p,t)
assert matches==([],38),matches
print('PASS class361 rank identities and irreducible quartic; p43 at t5; invertible determinant38; 512 assignments; 0 added sites.')
