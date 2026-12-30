from fractions import Fraction as F
from itertools import product, combinations
from random import Random

def spin(n): return product((-1,1),repeat=n)
def odds(a,b,i,x):
    m=a[i]+sum(b[i][j]*x[j] for j in range(len(a)) if j!=i)
    return (1+m)/(1-m)
def compatible(a,b,compressed):
    n=len(a)
    if any(abs(a[i])+sum(abs(v) for v in b[i])>=1 for i in range(n)): return False
    for i,j in combinations(range(n),2):
        z=[k for k in range(n) if k not in (i,j)]
        def D(x):
            Ai=a[i]+sum(b[i][k]*x[t] for t,k in enumerate(z))
            Aj=a[j]+sum(b[j][k]*x[t] for t,k in enumerate(z))
            return b[i][j]*((1-b[j][i])**2-Aj**2)-b[j][i]*((1-b[i][j])**2-Ai**2)
        if compressed:
            base=(-1,)*len(z)
            for S in [()]+[(k,) for k in range(len(z))]+list(combinations(range(len(z)),2)):
                x=list(base)
                for k in S:x[k]=1
                if D(x):return False
        elif any(D(x) for x in spin(len(z))):return False
    return True

def mass(a,b):
    n=len(a); out={}
    for x in spin(n):
        cur=[-1]*n; w=F(1)
        for i in range(n):
            if x[i]==1:w*=odds(a,b,i,cur);cur[i]=1
        out[x]=w
    return out

def infer(w):
    n=len(next(iter(w)));a=[];b=[]
    for i in range(n):
        slots=[j for j in range(n) if j!=i]
        vals={}
        for z in spin(n-1):
            x=[0]*n
            for j,v in zip(slots,z):x[j]=v
            x[i]=1; s=w[tuple(x)];x[i]=-1;t=w[tuple(x)]
            vals[z]=(s-t)/(s+t)
        a.append(sum(vals.values(),F(0))/2**(n-1))
        row=[F(0)]*n
        for k,j in enumerate(slots):row[j]=sum((m*z[k] for z,m in vals.items()),F(0))/2**(n-1)
        b.append(row)
        assert all(v==a[-1]+sum(row[j]*z[k] for k,j in enumerate(slots)) for z,v in vals.items())
    return a,b

def pcm(w):
    n=len(next(iter(w)));checks=0
    for M in range(1,1<<n):
        free=[i for i in range(n) if M>>i&1];obs=[i for i in range(n) if not M>>i&1]
        for L in range(1,1<<len(free)):
            mon=[free[t] for t in range(len(free)) if L>>t&1];degree=len(mon)
            den={};num={}
            for x,v in w.items():
                y=tuple(x[i] for i in obs)
                den[y]=den.get(y,F(0))+v
                s=1
                for i in mon:s*=x[i]
                num[y]=num.get(y,F(0))+v*s
            mean={y:num[y]/d for y,d in den.items()}
            for k in range(degree+1,len(obs)+1):
                for C in combinations(range(len(obs)),k):
                    total=F(0)
                    for y,m in mean.items():
                        s=1
                        for j in C:s*=y[j]
                        total+=m*s
                    assert total==0,(n,free,mon,C,total)
                    checks+=1
    return checks

def clique(n,a,c,signs):
    return [a*s for s in signs],[[F(0) if i==j else c*signs[i]*signs[j] for j in range(n)] for i in range(n)]
def ising(n,edges,fields):
    w={}
    for x in spin(n):
        v=F(1)
        for i,j,r in edges:
            if x[i]*x[j]==1:v*=r
        for i,r in fields:
            if x[i]==1:v*=r
        w[x]=v
    return infer(w)

models=[]
models.append(clique(5,F(1,10),F(1,9),[1,-1,1,-1,1]))
models.append(clique(6,F(-1,10),F(-1,11),[1,1,-1,1,-1,1]))
models.append(clique(7,F(1,8),F(1,10),[1,-1,1,1,-1,1,1]))
models.append(([F(0)]*4,[[F(0),F(1,10),F(1,5),F(-1,6)],[F(1,10),F(0),F(-1,6),F(1,5)],[F(1,5),F(-1,6),F(0),F(1,10)],[F(-1,6),F(1,5),F(1,10),F(0)]]))
models.append(ising(5,[(i,i+1,F(i+2,i+1)) for i in range(4)],[(0,F(3,2)),(4,F(2,3))]))
models.append(ising(6,[(i,(i+1)%6,F(i+2,i+1)) for i in range(6)],[]))
models.append(ising(6,[(0,1,F(3,2)),(1,2,F(2,3)),(3,4,F(3,1))],[(0,F(2)),(2,F(3)),(4,F(3,2)),(5,F(4,3))]))
pc=0;states=0
for a,b in models:
    assert compatible(a,b,True) and compatible(a,b,False)
    w=mass(a,b);assert infer(w)==(a,b)
    pc+=pcm(w);states+=len(w)

rng=Random(20261230);checks=0
for n in range(2,8):
    for t in range(100):
        a=[F(rng.randrange(-2,3),20*n) for i in range(n)]
        b=[[F(0) if i==j else F(rng.randrange(-2,3),20*n) for j in range(n)]for i in range(n)]
        assert compatible(a,b,True)==compatible(a,b,False)
        checks+=1
print('PASS',len(models),'compatible models',states,'states',pc,'exact forbidden Walsh coefficients',checks,'compressed-vs-full random rational comparisons')
