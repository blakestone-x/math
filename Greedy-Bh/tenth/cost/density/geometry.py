"""Exact arithmetic for the two-copy census. Matrices store relation columns as tuples."""
from fractions import Fraction as F
from functools import cache
from itertools import combinations
from math import factorial, gcd, lcm, prod
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent/'tail'))
import tenth as old

G = 288000
E = (600,190440,76856,19360,67696,87800,84320,39672,101752)
T = E[-1]
S = {1,5,11,15,21}
H = 10**30
P = 298378080000

def check(ok, *arg):
    if not ok:
        raise ArithmeticError(arg)

def dot(x,y):
    return sum(a*b for a,b in zip(x,y,strict=True))

def mul(B,z):
    return tuple(dot(row,z) for row in zip(*B,strict=True))

def cost(x,s):
    return sum(max(0,s*t) for t in x)

def inverse(A):
    """Return d=abs(det A), d A^{-1}, or None. Fraction-free Gauss-Jordan."""
    n=len(A)
    M=[list(r)+[int(i==j) for j in range(n)] for i,r in enumerate(A)]
    d=1
    for i in range(n):
        j=next((j for j in range(i,n) if M[j][i]),None)
        if j is None:
            return
        M[i],M[j]=M[j],M[i]
        pivot=M[i]
        t=pivot[i]
        for k,row in enumerate(M):
            if i!=k:
                a=row[i]
                M[k]=[(t*u-a*v)//d for u,v in zip(row,pivot)]
        d=t
    R=tuple(tuple(x if d>0 else -x for x in r[n:]) for r in M)
    return abs(d),R

def verify_inverse(A,d,R):
    for i,row in enumerate(A):
        check(mul(R,row)==tuple(d*int(i==j) for j in range(len(A))))

# In model j the new first three coordinates are these old ones.
# Index 0 is the added coordinate m minus the sum.
PERM = {0:(1,2,3), 2:(3,1,2), 3:(0,2,3), 13:(3,2,0)}
def perm(x,j,m):
    a=(m-sum(x),)+x
    return tuple(a[i] for i in PERM[j])+x[3:]

def undo(y,j,m):
    x=[None]*4
    for i,u in zip(PERM[j],y):
        x[i]=u
    x[x.index(None)]=m-sum(y)
    return tuple(x[1:])+y[3:]

A = tuple(tuple(8*x for x in a) for a in old.slope(0))

@cache
def transition(j):
    # Integer column operations sending the permuted leading lattice to model 0.
    U=[]
    D=tuple(perm(v,j,0) for v in old.slope(j))
    d,R=inverse(tuple(zip(*[r[:8] for r in D])))
    for a in A:
        u=tuple(dot(r,a[:8])//(8*d) for r in R)
        check(tuple(8*t for t in mul(D,u))==a)
        U.append(u)
    check(inverse(U)[0]==1 and all(u[7]==int(i==7) for i,u in enumerate(U)))
    return tuple(U)

def basis(h):
    j=old.model(h)
    B=tuple(perm(b,j,0) for b in old.basis(h))
    return tuple(mul(B,u) for u in transition(j))

def shifts(a,b,A=A,G=G):
    """Every z whose translated box could meet the two closed budgets."""
    def gen(i,u,z,p,n):
        if i<0:
            yield z
            return
        d=A[i][i]
        for k in range(-((u[i]+b[i]+n)//d),(p-u[i]-a[i])//d+1):
            v=tuple(x+k*y for x,y in zip(u,A[i]))
            yield from gen(i-1,v,(k,)+z,p-max(0,v[i]+a[i]),n-max(0,-v[i]-b[i]))
    if G>=a[8]>=0:
        yield from gen(7,(0,)*9,(),G-a[8],G)

def primary(A=A,G=G,E=E):
    out=[]
    for z in shifts(E,E,A,G):
        v=tuple(x+y for x,y in zip(E,mul(A,z)))
        s=1 if cost(v,1)==G else -1
        check(cost(v,s)==G and cost(v,-s)<G-4000 and min(map(abs,v))>500 and z[7]<=1)
        u=tuple(s if t*s>0 else 0 for t in v)
        out.append((z,u))
    check(len(out)==9 and 4*E[-1]>G)
    for m in (2,3):
        v=tuple(m*x for x in E)
        check(not list(shifts(v,v,A,G)))
    M=tuple(u for z,u in out)
    d,R=inverse(M)
    verify_inverse(M,d,R)
    check(d==(12 if G==288000 else 30) and min(R[-1])==1 and max(abs(x) for row in R for x in row)<=26)
    return tuple(out),R

CONTACTS,R=primary()
g=R[-1]
# The first eight components of each shift label are the coefficients of A.
# Last component is the sign of the active cost.
LABELS=(
    (-1,0,1,-1,1,0,1,-2,-1),
    (-1,0,1,-1,0,1,1,-2,1),
    (0,1,0,0,0,0,0,-1,1),
    (-1,0,1,0,0,0,0,-1,-1),
    (-1,1,0,-1,0,1,0,-1,1),
    (-1,0,1,-1,0,1,0,-1,1),
    (0,1,0,1,0,-1,-1,0,-1),
    (0,1,-1,1,0,0,-1,0,1),
    (-1,1,0,0,-1,1,-1,0,-1),
    (0,1,-1,0,0,-1,0,0,-1),
    (0,0,-1,1,0,-1,0,0,-1),
    (-1,0,0,-1,0,0,0,0,1),
    (0,1,-2,0,0,0,0,0,1),
)
SEED=(249000,31000,94600,17600,53600,28100,20500,38400,T)

def secondary():
    for label in LABELS:
        z,s=label[:-1],label[-1]
        v=tuple(a+b for a,b in zip(SEED,mul(A,z)))
        u=tuple(s if t*s>0 else 0 for t in v)
        check(all(v) and u[-1]==int(s>0) and z[-1]<=0)
        yield z,u
FACETS=tuple(secondary())
M9=tuple(u for z,u in FACETS)+((0,)*8+(-1,),)
M8=tuple(u[:8] for z,u in FACETS)+((0,)*7+(-1,),)
B9=tuple(G-dot(u,mul(A,z)) for z,u in FACETS)+(-T,)
B8=tuple(r-u[8]*T for r,(_,u) in zip(B9,FACETS))+(-E[7],)

def rhs(h,B,rows):
    return tuple(h+u[-1]-dot(u,mul(B,z)) for z,u in rows)

@cache
def slacks(k,t):
    if not k:
        return ((),) if not t else ()
    return tuple(a+(i,) for i in range(1+t//g[k-1]) for a in slacks(k-1,t-i*g[k-1]))

def top(h,B):
    b=rhs(h,B,CONTACTS)
    t=-dot(g,b)%12
    q=(dot(g,b)+t)//12
    r=(dot(R[7],b)+min(dot(R[7],a) for a in slacks(9,t)))//12
    return q,r

def targets(h):
    B=basis(h)
    q,r=top(h,B)
    b=rhs(h,B,FACETS)
    return b+(1-q,),tuple(x-u[8]*q for x,(_,u) in zip(b,FACETS))+(-r,)

@cache
def polytope(n):
    M,b=(M9,B9) if n==9 else (M8,B8)
    # Positive dependence kills the recession cone once full rank is checked.
    lam=(28,20,13,13,21,16,14,13,21,17,13,15,13,111)
    check(mul(M,lam if n==9 else lam[:-1]+(0,))==(0,)*n)
    check(inverse(M[:n]) is not None)
    vertices=[]
    for I in combinations(range(len(M)),n):
        W=tuple(M[i] for i in I)
        pair=inverse(W)
        if pair is None:
            continue
        d,D=pair
        c=tuple(b[i] for i in I)
        v=tuple(dot(row,c) for row in D)
        ex=[dot(r,v)-d*y for r,y in zip(M,b)]
        if min(ex)<0:
            continue
        verify_inverse(W,d,D)
        check(tuple(i for i,t in enumerate(ex) if t==0)==I)
        vertices.append((I,d,D,tuple(F(x,d) for x in v)))
    check(len(vertices)==(100 if n==9 else 122))
    check(all(any(i not in I for I,_,_,_ in vertices) for i in range(len(M))))
    return tuple(vertices)

AS=tuple(tuple(8*x for x in a) for a in old.slope(1))
ES=tuple(8*x for x in old.E[1])
GS=1296000

def emit(special):
    A0,e,L=(AS,ES,GS) if special else (A,E,G)
    data=[L,*e]
    for v in A0:
        data.extend(v[:8])
    if not special:
        for z,u in FACETS:
            data.extend(mul(A,z)[:8])
            data.extend(u)
    return ' '.join(map(str,data))+'\n'

if __name__=='__main__':
    print(emit('--special' in sys.argv),end='')
