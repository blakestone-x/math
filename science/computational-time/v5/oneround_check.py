"""Small exact probability checks, Bell contractions, and the four-lab certificate."""
from fractions import Fraction as F
from itertools import product
from math import prod
from collections import defaultdict
import numpy as np

def law(h,g):
    return [h]+[(1-h)/(g-1)]*(g-1)

def independent(hs,g):
    factors=[law(h,g) for h in hs]
    return {z:prod(f[t] for f,t in zip(factors,z)) for z in product(range(g),repeat=len(hs))}

tests=0
for d,m in [(2,1),(2,2),(2,3),(2,4),(3,2),(3,3)]:
    g=d*d
    a=F(1,g)
    for ps in product([F(0),F(1,10),F(2,5),F(1)], repeat=m):
        H=[1-(1-a)*p for p in ps]
        A=prod(H)
        if not a<=A<1:
            continue
        P=independent(H,g)
        Q=defaultdict(F)
        for i in range(m):
            q=prod(H[:i])*(1-H[i])/(1-A)
            Q[(0,)*m]+=q*a
            for label in range(1,g):
                for tail,b in independent(H[i+1:],g).items():
                    Q[(0,)*i+(label,)+tail]+=q*a*b
        assert sum(Q.values())==1
        assert sum(abs(P[z]-Q[z]) for z in P)/2==A-a
        assert all(Q[z]==P[z]*(1-a)/(1-A) for z in P if any(z))
        tests+=1
print('Exact first-nonidentity laws:', tests)

worst=0
for d in (2,3,4,5,6):
    phi=np.eye(d)/np.sqrt(d)
    for u,v in product(range(d),repeat=2):
        w=np.roll(np.diag(np.exp(2j*np.pi*v*np.arange(d)/d)),u,axis=0)
        bell=w.conj().T@phi
        channel=np.einsum('ab,bc->ca',bell.conj(),phi)
        worst=max(worst,np.max(np.abs(channel-w/d)))
assert worst<1.e-12
print('Full Weyl contraction identities in dimensions 2 to 6. Worst residual below 1e-12')

# Four qubits, 0 for identity, 1 for any other label, first batch a bitset.
def reward(z):
    if z[1]:
        return F(1,4)
    return F(int(z[0]==0 or z[2]==0))

def binary(k):
    return product((0,1),repeat=k)
def chance(z):
    return F(3**sum(z),4**len(z))
def fill(old,ix,x):
    y=list(old)
    for i,j in zip(ix,x):
        y[i]=j
    return tuple(y)

def plan(A,policy=None):
    # Exhaustively maximize the dual score, or use a specified primal policy.
    a=[(A>>i)&1 for i in range(4)]
    prev=[j for j in range(3) if a[j] and a[j+1]]
    free=[j for j in range(3) if a[j] and not a[j+1]]
    late=[j for j in range(3) if not a[j]]
    out=defaultdict(F)
    for z in binary(len(prev)):
        old=fill([-1]*3,prev,z)
        def outcomes(choice):
            fixed=fill(old,free,choice)
            return [(fill(fixed,late,zz),chance(zz)) for zz in binary(len(late))]
        choice=max(binary(len(free)),key=lambda y:sum(reward(x)*p for x,p in outcomes(y))) if policy is None else policy(z)
        assert len(choice)==len(free)
        for x,p in outcomes(choice):
            out[x]+=chance(z)*p
    return out

def score(P):
    return sum(reward(z)*p for z,p in P.items())
best=max(score(plan(A)) for A in range(1,16))
weights={10:72,9:42,6:18,5:16,4:38,3:30}
Q=defaultdict(F)
for A,num in weights.items():
    policy=(lambda z:z) if A in (3,6) else (lambda z:(0,0)) if A==5 else (lambda z:(0,))
    for z,p in plan(A,policy).items():
        Q[z]+=F(num,216)*p
P={z:F(1,8) for z in binary(3)}
tv=sum(abs(P[z]-Q[z]) for z in P)/2
assert sum(Q.values())==1 and score(P)==F(1,2) and best==F(7,16)
assert tv==score(P)-best==F(1,16)
print('Four-qubit two-batch score: ideal',score(P),'maximum',best,'exact minimax error',tv)
print('Achieved distribution in lexicographic order:',*[str(Q[z]) for z in P])
