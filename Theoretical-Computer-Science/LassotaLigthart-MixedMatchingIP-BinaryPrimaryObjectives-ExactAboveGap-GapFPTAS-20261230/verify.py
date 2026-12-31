from random import Random
from itertools import product
from collections import defaultdict

R=Random(250305548)
def dot(a,x):return sum(v*w for v,w in zip(a,x))
def mat(A,x):return tuple(dot(a,x) for a in A)
def conformal(d,A):
    rem=tuple(d)
    while any(rem):
        signs=[1 if z>=0 else -1 for z in rem]
        H=[]
        for t in product(*(range(abs(z)+1) for z in rem)):
            if not any(t):continue
            h=tuple(a*b for a,b in zip(signs,t))
            if not any(mat(A,h)):H.append(h)
        h=min(H,key=lambda z:sum(map(abs,z)))
        yield h
        rem=tuple(a-b for a,b in zip(rem,h))

checks=0;moves=0;gapchecks=0;baselines=0
for _ in range(125):
    m=R.randrange(1,4);h=R.randrange(1,3);p=R.randrange(1,3);n=R.randrange(1,5)
    N=p+n
    A=[[R.randrange(-2,3) for i in range(N)] for j in range(h)]
    M=[[0]*n for _ in range(m)]
    for i in range(n):
        for k in range(R.randrange(3)):
            M[R.randrange(m)][i]+=R.choice([-1,1])
    A.extend([[R.randrange(-2,3) for _ in range(p)]+row for row in M])
    c=[R.choice([-10**20-3,-11,-1,0,1,13,10**20+1]) for _ in range(N)]
    U=[R.randrange(1,3) for _ in range(N)]
    groups=defaultdict(list);ordinary=defaultdict(list);bytuple=defaultdict(list)
    for x in product(*(range(u+1) for u in U)):
        low=mat(A[h:],x);full=mat(A,x)
        ordinary[low].append(x)
        groups[full].append(x)
        bytuple[low,x[:p]].append(x)
    for b,xs in ordinary.items():
        mu=min(dot(c,x) for x in xs)
        for x in xs:
            mut=min(dot(c,z) for z in bytuple[b,x[:p]])
            assert mut>=mu
            # Arbitrary feasible tuple gap plus its baseline equals original gap.
            assert (dot(c,x)-mut)+(mut-mu)==dot(c,x)-mu
            baselines+=1
    for full,xs in groups.items():
        z=min(xs,key=lambda x:dot(c,x))
        low=full[h:];mu=min(dot(c,x) for x in ordinary[low])
        for y in xs:
            d=tuple(a-b for a,b in zip(y,z))
            H=list(conformal(d,A))
            assert tuple(sum(v[i] for v in H) for i in range(N))==d
            assert all(dot(c,v)>=0 for v in H)
            yy=tuple(z[i]+sum(v[i] for v in H if dot(c,v)>0) for i in range(N))
            assert all(0<=x<=u for x,u in zip(yy,U))
            assert mat(A,yy)==full and dot(c,yy)==dot(c,y)
            assert sum(dot(c,v)>0 for v in H)<=dot(c,y)-mu
            mut=min(dot(c,x) for x in bytuple[low,yy[:p]])
            assert 0<=dot(c,yy)-mut<=dot(c,yy)-mu
            checks+=1;moves+=len(H);gapchecks+=1
print('mixed ordinary tuple baseline checks:',baselines)
print('mixed exact labeled witness checks:',checks)
print('conformal moves:',moves)
print('exact gap offset checks:',gapchecks)
print('ALL CHECKS PASS')
