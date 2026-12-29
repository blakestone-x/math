import sympy as sp
from collections import defaultdict, deque
from itertools import product
# Independent polynomial operations: exponent tuples for the bivariate rational series,
# SymPy's Euclidean division for the continued fraction, and integer vectors over Z/9.

z=sp.symbols('z')
def P(x): return sp.Poly(x,z,modulus=3)
D=P(z**3*(z**5+z**3-z**2-1));B=P(z**5+z**3-z**2-1);A=P(0)
floor=P(z**4+2*z**2+z+1)
assert (D-floor**2).degree()<=3
seen={};cf=[]
while (A.as_expr(),B.as_expr()) not in seen:
    seen[A.as_expr(),B.as_expr()]=len(cf)
    a,_=divmod(floor+A,B)
    cf.append(a)
    A=a*B-A
    B,rem=divmod(D-A*A,B)
    assert rem.is_zero and not B.is_zero
start=seen[A.as_expr(),B.as_expr()]
assert start==2 and len(cf)==8
expected=[0,z,2+2*z,2+z,1+z+2*z**2+z**4,2+z,2+2*z,2*z]
assert cf==[P(x) for x in expected]
assert [(a.degree() if not a.is_zero else 0) for a in cf]==[0,1,1,1,4,1,1,1]
q=[P(1)]
qm=P(0)
for i in range(1,10):
    ai=cf[i] if i<8 else cf[i-6]
    q.append(ai*q[-1]+qm);qm=q[-2]
assert q[3]==P(-1-z**3) and q[9]==P(z**3+z**12)
M=[[P(1),P(0)],[P(0),P(1)]]
def mm(A,B):return [[sum((A[i][k]*B[k][j] for k in range(2)),P(0)) for j in range(2)]for i in range(2)]
for i in range(4,10):
    ai=cf[i] if i<8 else cf[i-6]
    M=mm([[ai,P(1)],[P(1),P(0)]],M)
assert M[0][0]+M[1][1]==P(-1-z**3+z**6-z**9)
assert M[0][0]*M[1][1]-M[1][0]*M[0][1]==P(1)
print("PASS independent CF repeat, exact sqrt floor remainder, denominator/trace")
def add(A,B,sgn=1):
    out=defaultdict(int,A)
    for k,v in B.items():out[k]+=sgn*v
    return {k:v%9 for k,v in out.items() if v%9}
def mul(A,B):
    out=defaultdict(int)
    for (i,j),a in A.items():
        for (k,l),b in B.items():out[i+k,j+l]+=a*b
    return {k:v%9 for k,v in out.items() if v%9}
def powp(A,n):
    out={(0,0):1}
    for _ in range(n):out=mul(out,A)
    return out
def shift(A,i,j):return {(a+i,b+j):v for (a,b),v in A.items()}

T={(0,0):-1,(0,1):-1,(0,2):1,(0,3):-1}
Q0={(0,0):-1,(0,1):-1};Q1={(0,1):1,(0,4):1};Q2=add(mul(T,Q1),Q0,-1)
a=add(mul(T,T),{(0,0):1},-1)
F=add({(0,0):1,(3,0):-1},shift(a,1,0),-1);F=add(F,shift(a,2,0))
S0=mul(Q0,Q0);S1=mul(Q1,Q1);S2=mul(Q2,Q2)
N=add(S0,shift(add(S1,mul(a,S0),-1),1,0))
N=add(N,shift(add(add(S2,mul(a,S1),-1),mul(a,S0)),2,0))
expect=add(add({(0,0):1,(0,1):2,(0,2):1},{(1,j):-2 for j in [1,2,4,5]}),{(2,0):1,(2,1):2,(2,2):1})
assert N==expect
R={(0,0):1,(0,-2):-2,(0,-3):2,(0,-5):2}
mult=mul(powp(F,6),R)
idx=list(product(range(10),range(-3,19))); pos={x:i for i,x in enumerate(idx)}; Dm=len(idx)
assert Dm==220
seed=[]
for lam in [1,-2]:
    v=[0]*(Dm+1);v[-1]=1
    B=mul(mul(N,powp(F,2)),{(0,0):lam,(0,-1):2})
    for p,c in B.items():v[pos[p]]=c%9
    seed.append(v)
# Precompute transition rows directly from exponent addition and residues; no borrowed code.
edge=[]
for digit in range(3):
    arr=[]
    for i,j in idx:
        r=defaultdict(int)
        for (a,b),c in mult.items():
            h=i+a;k=j+b
            if h%3==digit and k%3==0:
                target=(h//3,k//3);assert target in pos
                r[pos[target]]+=c
        arr.append([(p,v%9) for p,v in r.items() if v%9])
    edge.append(arr)
# Direct coefficients of finite truncated Mahler product, independent of recurrence.
g=[1]+[0]*18
for step in [1,3,9]:
    h=[0]*19
    for i,v in enumerate(g):
        for (zz,k),c in R.items():
            j=i-step*k
            if j<19:h[j]=(h[j]+v*c)%9
    g=h
out=[g[j] if i==0 and j>=0 else 0 for i,j in idx]
targets=[3,6,3,6];nxt=[[2,1,3],[3,1,2],[2,2,2],[3,3,3]]
def step(v,d):
    w=[0]*(Dm+1);w[-1]=v[-1]
    for i,b in enumerate(v[:-1]):
        if b:
            for j,c in edge[d][i]:w[j]+=b*c
    return [b%9 for b in w]
def objective(v,s):return (sum(a*b for a,b in zip(v[:-1],out))-targets[s]*v[-1])%9
# Deliberately different module-closure policy: retain a torsion and unit row separately
# at each pivot, never replace rows and no annihilator insertion. This may keep extra
# generators but each transition image still has an exact linear span witness.
piv=[{} for _ in range(4)]
queue=deque()
def insert(v,s):
    v=[b%9 for b in v]
    for i,x in enumerate(v):
        if x==0:continue
        if (i,1) in piv[s]:
            v=[(a-x*b)%9 for a,b in zip(v,piv[s][i,1])]
        elif x%3==0 and (i,3) in piv[s]:
            v=[(a-(x//3)*b)%9 for a,b in zip(v,piv[s][i,3])]
        else:
            y=1 if x%3 else 3
            scale=pow(x,-1,9) if y==1 else (1 if x==3 else 2)
            v=[a*scale%9 for a in v]
            assert objective(v,s)==0,(s,i,objective(v,s))
            assert (i,y) not in piv[s]
            piv[s][i,y]=v;queue.append((v,s));return
for s,v in enumerate(seed):insert(v,s)
moves=0
while queue:
    v,s=queue.popleft()
    for d in range(3):
        insert(step(v,d),nxt[s][d]);moves+=1
print("PASS all ternary words: independent retained-unit-and-torsion closure",
      [len(p) for p in piv],"total",sum(map(len,piv)),"transitions",moves)
# Extra direct scalar sequence check by expanding Q_k recursively and using g_j from an
# independently truncated Mahler product (not the proof of all index closure).
limit=2000
gh=[1]+[0]*limit
scale=1
while scale<=limit:
    h=[0]*(limit+1)
    for i,v in enumerate(gh):
        if v:
            for (_,e),c in R.items():
                j=i-scale*e
                if j<=limit:h[j]=(h[j]+v*c)%9
    gh=h;scale*=3
def auto(k,s):
    while k:
        s=nxt[s][k%3];k//=3
    return targets[s]
for k in range(100):
    q0=Q0 if k==0 else q0
    q1=Q1 if k==0 else q1
    sq=mul(q0,q0)
    a0=sum(c*gh[3*j] for (_,j),c in sq.items())%9
    a2=sum(c*gh[3*j+2] for (_,j),c in sq.items())%9
    assert a0==auto(k,0) and a2==auto(k,1),(k,a0,a2)
    q0,q1=q1,add(mul(T,q1),q0,-1)
print("PASS independent scalar moments k=0..99")
