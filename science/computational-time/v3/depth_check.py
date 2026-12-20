"""Finite checks of the flagged quantum network formula in depth.md.
Standard numerical checks need numpy, scipy. Analytic comparison is independent
of simulator implementation. No finite computation proves the adaptive converse.
"""
import numpy as np
from scipy.optimize import linprog
from itertools import product
from pathlib import Path
from collections import defaultdict
import csv
rng=np.random.default_rng(63191226)
def close(a,b,tol=2e-10):
    assert np.max(abs(np.asarray(a)-np.asarray(b)))<tol,(a,b)
def kron(*a):
    v=1
    for m in a:v=np.kron(v,m)
    return v
def adj(a):return a.conj().T
def randmat(d):return rng.normal(size=(d,d))+1j*rng.normal(size=(d,d))
def root(a):
    ev,u=np.linalg.eigh(a)
    return (u*np.sqrt(ev))@adj(u)
def loss():
    a=np.linalg.qr(randmat(4)[:,:2])[0][:2,:]
    return adj(a)@a
def R(x):return np.linalg.det(np.eye(2)-x)**2
# Check a logical qubit can hold arbitrary coherent payloads through nonunitary taps.
s=np.array([0,1,-1,0])/np.sqrt(2)
v=kron(s,s)
w=v.reshape((2,2,2,2)).transpose(0,2,1,3).ravel()
close(abs(v@w),.5)
Q=np.linalg.qr(np.column_stack((v,w)))[0]
for trial in range(200):
    X=loss()
    rs=R(X)
    p=1.
    for j in range(4):
        W=root(np.eye(2)-X)
        Y=X+W@loss()@W
        L=root(np.eye(2)-Y)@np.linalg.inv(W)
        A=kron(L,L,L,L)
        close(A@Q,np.linalg.det(L)**2*Q)
        T=abs(np.linalg.det(L))**4
        close(T,R(Y)/R(X),4e-7)
        close(adj(Q)@adj(A)@A@Q,np.eye(2)*T)
        p*=T;X=Y
    close(p,R(X)/rs)
print("200 four-link routes, 800 coherent code and survival identities passed")
for d in range(2,7):
    v=np.eye(d).ravel()/np.sqrt(d)
    u=np.diag(np.exp(2j*np.pi*np.arange(d)/d))
    x=np.roll(np.eye(d),1,axis=0)
    z=randmat(d*d);z=z@adj(z);z=z/np.trace(z)
    terms=[]
    for j,k in product(range(d),repeat=2):
        a=kron(np.eye(d),np.linalg.matrix_power(x,j)@np.linalg.matrix_power(u,k))
        terms.append(a@z@adj(a))
    marg=np.trace(z.reshape((d,d,d,d)),axis1=1,axis2=3)
    close(np.mean(terms,axis=0),kron(marg,np.eye(d)/d))
    close(v@kron(marg,np.eye(d)/d)@v,d**-2)
print("Bell probabilities and identity-channel mixture, dimensions 2 through 6 passed")
def knapsack(costs,p):
    available=1.;bad=0
    for val,mass in sorted(zip(costs,p)):
        take=min(mass,available/val)
        available=max(0.,available-take*val)
        bad+=mass-take
    return bad
def independentlp(costs,p):
    c=np.asarray(costs,dtype=float)
    sol=linprog(-np.ones(len(p)),A_ub=c[None,:],b_ub=[1.],bounds=list(zip(np.zeros(len(p)),p)),method='highs')
    assert sol.success
    return 1+sol.fun
def chainloss(s,r):
    res=0.;best=0.
    for p in s[r::r]:
        res=.25*res+.75*p
        best=max(best,res)
    return best
cases=0
for m in range(1,14):
    p=rng.dirichlet(np.ones(m))
    s=np.cumsum(p[::-1])[::-1]
    for r in range(1,m+1):
        c=[4**(i//r) for i in range(m)]
        close(chainloss(s,r),independentlp(c,p),5e-9)
        if m<=6:
            for k in range(1,m+1):
                mincuts=min(sum(a>=b for a,b in zip(row,row[1:])) for row in product(range(r),repeat=k))
                assert 4**mincuts==c[k-1]
        cases+=1
print(f"{cases} chain tail formulas matched a separate linear program")
for j in range(25):
    # Each branch has its own topological order, and can have distinct costs.
    m=int(rng.integers(3,6))
    p=rng.dirichlet(np.ones(11))
    r=int(rng.integers(1,m+1))
    cs=[]
    for mass in p:
        v=rng.permutation(m)
        edges=[(v[a],v[b],int(rng.integers(2,4))) for a in range(m) for b in range(a+1,m) if rng.random()<.46]
        cs.append(min(int(np.prod([d*d for a,b,d in edges if s[a]>=s[b]])) for s in product(range(r),repeat=m)))
    close(knapsack(cs,p),independentlp(cs,p))
print('25 random mixtures of 11 directed networks checked by schedules, greedy budget and LP')
line=1-np.arange(1024)/1024
for r in (1,10,128,256,512,1023,1024):
    print("1024 slots, budget",r,"lossy prefix error",format(chainloss(line**4,r),'.10g'))
print("1024 live slots at 10 rounds, overlap",4.**-102)
rows=list(csv.DictReader((Path(__file__).parent/'packing.csv').open()))
assert len(rows)==132
data=defaultdict(list)
for row in rows:
    n,rep,m,h,pct,r,paths=map(int,list(row.values())[:7])
    p,num,e=map(float,list(row.values())[7:])
    assert r==max(1,h*pct//100)
    assert 1<=paths<=48 and 0<=p<=1 and p<=num+1e-10<=paths*p+2e-10
    assert .75*p-1e-11<=e<=1
    data[n,pct].append(e)
for a,vals in data.items():
    print("points %4d budget %2d%% mean lower bound %.8f min %.8f max %.8f"%(*a,np.mean(vals),min(vals),max(vals)))
print("All 132 edge-disjoint path certificates within analytic bounds")
