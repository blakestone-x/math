"""Exact recipes for three finite-band integrated routing measurements."""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial,isqrt
from pathlib import Path
if not __debug__:raise RuntimeError("Enable assertions")
M=100000   # coordinate and state grid
Q=10**16   # Fermi scale
N=20       # score cells per energy unit
D=1000     # balance quadrature cells per unit
S=10**28
assert M%(2*D)==D%N==0
V=F('1.62');K=F('.025')
v=int(V*M)
L,R=65000,1000000
assert L%(M//N)==R%(M//N)==0
Z=[(-150400,116080),(-333605,188841)]
Y=[[0,0,115313,5582,37676,7126],
   [0,0,56750,32369,43507,8540],
   [0,0,38039,13561,122305,4342],
   [0,0,33485,12306,73215,19852],
   [162000,0,36816,12925,137100,-4511],
   [324000,100000,110311,40840,213041,78500]]
GOAL=[1100]*4+[2000,4000]
EPS=(F('.0023'),)*3
def box(r=0):
    return [(z-r,z+r,t-r,t+r) for z,t in Z]
def ceil(a,b):return -((-a)//b)

@lru_cache(50000)
def expo(a,b):
    """Return lower and upper integers at scale S for exp(-a/b)."""
    assert a>=0 and b>0
    if a>=70*b:return 0,1
    # exp(a/(128b)) then reciprocal and seven squares.
    u=t=S
    for j in range(1,26):
        t=t*a//(128*b*j)
        u+=t
        if t==0:break
    l=S*S//(u+1000)
    h=ceil(S*S,u)
    for _ in range(7):
        l=l*l//S;h=ceil(h*h,S)
    return l,h

assert F(2*S,factorial(26))<100 and sum(F(70**j,factorial(j)) for j in range(91))>S
@lru_cache(50000)
def ff(y,t):
    if t==0:return Q if y<=0 else 0
    a,b=expo(abs(y),t)
    return ceil(b*Q,S+b) if y>=0 else ceil(Q*S,S+a)

def occup(a,b,r):
    l,u,p,t=r
    return Q-ff(l-b,p if b-l>=0 else t),ff(a-u,t if a-u>=0 else p)
def states(s):
    return [(-2*v,-2*v,2*M,2*M),*s,(-v,-v,M,M)]
def profile(s,a,b):
    return [occup(a,b,r) for r in states(s)]
def pmax(row,i,a,b):
    q,r=row[2*i:2*i+2]
    return max(abs(q*M+r*a),abs(q*M+r*b))

def patterns():
    from itertools import product
    for first in product(*[(i,3) for i in range(3)]):
        yield first,first
    for i in range(3):
        for k in (i,3):
            images=[(2*i-j)%3 for j in range(3)]
            images[i]=k
            yield tuple(images),tuple(images)
    yield (1,2,0),(2,0,1)

EXTREME=list(patterns())
assert len(set(EXTREME))==15

def controls(f,targets,a,b):
    # Noncold terminal submatrix. Each action is the mean of two lists.
    cost={}
    for left,right in EXTREME:
        h=2-int(left[2]==targets[2])-int(right[2]==targets[2])
        i=targets.index(3)
        k=int(left[i]!=3)+int(right[i]!=3)
        if h==k==0:
            assert left==right==tuple(targets)
            continue
        t=0
        for row,goal in zip(Y,GOAL):
            p=q=0
            for j in range(3):
                ca,cb=f[targets[j]]
                da,db=f[left[j]]
                ea,eb=f[right[j]]
                if targets[j]==left[j]==right[j]:continue
                u=2*ca-db-eb;v=2*cb-da-ea
                x,y=row[2*j:2*j+2]
                w=x*M+y*a;z=x*M+y*b
                lo,hi=min(u*w,u*z,v*w,v*z),max(u*w,u*z,v*w,v*z)
                p+=lo;q+=hi
            t=max(t,ceil(max(-p,q),2*M*goal))
        cost[h,k]=max(cost.get((h,k),0),t)
    assert set(cost)=={(2,0),(0,2),(2,2),(1,2)}
    g=cost[2,0]
    c=max(cost[0,2],cost[2,2]-g,cost[1,2]-g//2)
    return g,c

def cell(j):
    a=j*(M//N);b=a+M//N
    active=L<=a<R
    # Fixed integer weights at scale Q.
    x=abs((a+b)//2)
    def wide(z,t,c):
        return ceil(expo(max(0,x-z*M),t)[1]*max(c*M,x)*Q,S*c*M)
    w0=wide(14,6*M,4)
    w1=wide(4,360000,3)
    f=profile(box(),a,b)
    targets=[3,2,1] if active else [2,3,0]
    h,k=controls(f,targets,a,b)
    return (a,b,active,((w0,w0),(w1,w1),(h,k)))

CELLS=[cell(j) for j in range(-64*N,64*N)]
MASS=[sum(sum(w[i]) for _,_,_,w in CELLS) for i in range(3)]
assert all(z>0 for z in MASS)
def score_bound(sup,i):
    return EPS[i]*F(sup*MASS[i],N*Q*Q)

def mixed(w):
    return tuple(max(ceil(Q*t[i],m) for t,m in zip(w,MASS)) for i in range(2))
MIX_MASS=sum(sum(mixed(w)) for a,b,k,w in CELLS)
MIX_LIMIT=F(".00113")
assert MIX_MASS*1000<2027*Q and MIX_LIMIT*MIX_MASS<=min(EPS)*Q

def write(p):
    import csv
    with open(p,'w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['left','right','B_to','C_to','broad','middle','fine_B','fine_C','single_B','single_C'])
        for a,b,k,u in CELLS:
            w.writerow(['%.2f'%(a/M),'%.2f'%(b/M),'A' if k else 'H','H' if k else 'A',
                        u[0][0],u[1][0],*u[2],*mixed(u)])
if __name__=='__main__':
    write(Path(__file__).with_name('weights.csv'))
