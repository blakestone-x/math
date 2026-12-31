from fractions import Fraction as F
from itertools import product,combinations
from random import Random
from collections import defaultdict
K=1000
rays=((1,-1,0),(0,1,-1),(-1,0,1))

def build(formula):
    m=5*len(formula); n=6*m
    def R(i):return {6*i:2,6*i+1:-1,6*i+2:-1}
    def ell(i):return {6*i:1,6*i+2:-1}
    def aell(i):return {6*i+3:1,6*i+5:-1}
    def add(*terms):
        b=defaultdict(int)
        for c,term in terms:
            for j,v in term.items():b[j]+=c*v
        return {j:v for j,v in b.items() if v}
    rows=[]
    groups=defaultdict(list)
    for i in range(m):
        rows.append(({6*i+3:-1,6*i+4:-1,6*i+5:2},F(1)))
        rows.append((add((1,ell(i)),(-1,aell(i))),F(1)))
    for i,j in combinations(range(m),2):rows.append((add((1,aell(i)),(-1,aell(j))),F(1,m)))
    for c,C in enumerate(formula):
        terms=[]
        for j,l in enumerate(C):
            i=5*c+j;groups[abs(l)].append(i)
            terms.extend([(1,R(i))] if l>0 else [(3,aell(i)),(-1,R(i))])
        terms.extend([(-3,aell(5*c)),(-1,R(5*c+3)),(-1,R(5*c+4))])
        rows.append((add(*terms),F(1)))
    for G in groups.values():
        for i,j in combinations(G,2):rows.append((add((1,R(i)),(-1,R(j))),F(1,len(G))))
    Q=defaultdict(F)
    for b,w in rows:
        assert sum(b.values())==0
        for i,a in b.items():
            for j,c in b.items():Q[i,j]+=w*a*c
    A=defaultdict(F); ds=[0]*n
    def edge(i,j,w):A[i,j]+=w;A[j,i]+=w
    for i in range(n):
        assert sum(abs(Q[i,j]) for j in range(n))<=200
        for j in range(i+1,n):
            w=abs(Q[i,j]);ds[i]+=w;ds[j]+=w
            if Q[i,j]>0:edge(2*i,2*j,w);edge(2*i+1,2*j+1,w)
            elif Q[i,j]<0:edge(2*i,2*j+1,w);edge(2*i+1,2*j,w)
    for i in range(n):edge(2*i,2*i+1,F(K-Q[i,i]-ds[i],2))
    for b in range(0,n,3):
        for i in range(3):A[2*(b+i),2*(b+(i+1)%3)]+=1;A[2*(b+(i+1)%3)+1,2*(b+i)+1]+=1
    assert all(0<=w<=501 for w in A.values())
    A={ij:w for ij,w in A.items() if w}
    return A,Q,rows,n

def h(z):return sum(max(0,z[i]-z[(i+1)%3])**2 for i in range(3))
def evaluate(A,x):return sum(w*max(x[i]-x[j],0)**2 for (i,j),w in A.items())
rng=Random(20261231); signals=0; witnesses=0
for trial in range(30):
    formula=[tuple(rng.choice([-1,1])*v for v in rng.sample(range(1,5),3)) for _ in range(1+trial%4)]
    A,Q,rows,n=build(formula)
    for test in range(10):
        u=[rng.randrange(-3,4) for _ in range(n)]
        v=[rng.randrange(-3,4) for _ in range(n)]
        x=[t for a,b in zip(u,v) for t in (a+b,b-a)]
        q=sum(w*sum(a*u[j] for j,a in row.items())**2 for row,w in rows)
        labs=sum(abs(Q[i,j])*(v[i]-v[j])**2 for i,j in Q if i<j)
        tri=sum(h([u[j]+v[j] for j in range(i,i+3)])+h([u[j]-v[j] for j in range(i,i+3)]) for i in range(0,n,3))
        assert evaluate(A,x)==2*(K*sum(a*a for a in u)-q+labs)+tri
        assert evaluate(A,x)<=(K+2)*sum(a*a for a in x)
        signals+=1
    for bits in product([0,1],repeat=4):
        counts=[sum(bits[abs(l)-1] if l>0 else 1-bits[abs(l)-1] for l in C) for C in formula]
        if not all(counts):continue
        z=[]
        for C,s in zip(formula,counts):
            B=[bits[abs(l)-1] for l in C]+[int(s>=2),int(s==3)]
            for b in B:z.extend(rays[1-b]);z.extend(rays[0])
        x=[t for a in z for t in (a,-a)]
        assert evaluate(A,x)==(K+2)*sum(t*t for t in x)
        witnesses+=1
print('PASS',signals,'exact rational graph/quadratic identities and global inequalities')
print('PASS',witnesses,'satisfying assignments attaining exact upper bound')
