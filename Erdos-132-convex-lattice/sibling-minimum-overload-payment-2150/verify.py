"""Exact finite examples and credit checks for the sibling lemma. Standard library."""
from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter
from functools import total_ordering

@total_ordering
class Q:  # Q(sqrt(3)), with exact comparisons
    def __init__(self,a=0,b=0):
        self.a,self.b=a,b
    def __add__(x,y):
        if not isinstance(y,Q): y=Q(y)
        return Q(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x): return Q(-x.a,-x.b)
    def __sub__(x,y): return x+(-y)
    def __rsub__(x,y): return y+(-x)
    def __mul__(x,y):
        if not isinstance(y,Q): y=Q(y)
        return Q(x.a*y.a+3*x.b*y.b,x.a*y.b+x.b*y.a)
    __rmul__=__mul__
    def __hash__(x): return hash(x.a) if not x.b else hash((x.a,x.b))
    def __eq__(x,y):
        z=x-y
        return z.a==z.b==0
    def __lt__(x,y):
        z=x-y
        if z.a>=0:
            return z.b<0 and z.a*z.a<3*z.b*z.b
        return z.b<=0 or z.a*z.a>3*z.b*z.b
root=Q(0,1)
def mult(x,y):return x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def check(A,B,k,m,endpoint):
    w=A[1]
    extra=[mult(w,((1+r*t)*F(1,2),s*t*F(1,2))) for r,s in
           [(F(3,5),F(4,5)),(0,1),(-F(3,5),F(4,5))] for t in [-1,1]]
    points=[(0,0)]+A+extra+B
    n=len(points)
    dist={}
    for i,j in combinations(range(n),2):
        x,y=points[i];u,v=points[j]
        dist[i,j]=(u-x)*(u-x)+(v-y)*(v-y)
    values=sorted(set(dist.values()))
    D2,unit,d2=values[-1:-4:-1]
    assert values[0]==m*m and unit==1 and 1-d2+m*m>root*m
    assert D2-1>=m*m+root*m and (D2-1==m*m+root*m)==endpoint
    def graph(r):
        G=[set() for _ in points]
        for (i,j),v in dist.items():
            if v==r:G[i].add(j);G[j].add(i)
        return G
    G,H,M=map(graph,(D2,unit,m*m))
    active={i for i,x in enumerate(G) if x}
    Bset={i for i,x in enumerate(H) if i not in active and x}
    assert len(active)+len(Bset)==n and len(Bset)==len(B)
    assert all(H[x]=={0} for x in Bset)
    assert G[0]==set(range(1,2*k+1))
    assert all(len(G[x])==1 for x in active-{0})
    assert all(sum(y in Bset for y in M[x])==1 for x in G[0])
    g=Counter()
    used=set()
    for x,y in combinations(active,2):
        if y not in M[x]: continue
        assert G[x]==G[y] and len(G[x])==1
        p=next(iter(G[x]))
        g[p]+=1;used.update((x,y))
    assert g=={0:k}
    used.update(p for p in g if g[p]>=2)
    free=sum(not(M[x]&Bset) for x in active-used)
    count=sum(map(len,M))//2
    eb=sum(len(M[x]&Bset) for x in Bset)//2
    assert eb==len(Bset)-1 and count-eb==3*k
    assert count==n-free+sum(max(r-2,0) for r in g.values())
    assert count==(3 if endpoint else 5*k-1)
    if not endpoint: assert (count>n)==(k>=9)
    return len(dist)

nt=ne=pt=pe=0
for k in list(range(1,13))+[16,22]:
    t=F(1,1600*k)
    m=4*t/(1+t*t);u=(1-t*t)/(1+t*t)
    # tau=exp(i*lambda/2), so use tau^4 between pair centers.
    tau=(u,m/2)
    step=mult(tau,tau);step=mult(step,step)
    a,b=[],[];R=(1,0)
    for j in range(k):
        for sign in [-1,1]:
            a.append(mult(R,(u+m,sign*m/2)))
            b.append(mult(R,(u,sign*m/2)))
        R=mult(R,step)
    pt+=check(a,b,k,m,False);nt+=1
for den in [100,125,160,200,250,320,400,500,640,1000,1600,3200]:
    m=Q(0,F(1,den))
    a=[(1+root*m*F(1,2),sign*m*F(1,2)) for sign in [-1,1]]
    pe+=check(a,[(1,0)],1,m,True);ne+=1
print('disjoint-pair families:',nt,'unordered distances:',pt)
print('m=w shared-witness families:',ne,'unordered distances:',pe)
# Relaxed local ledgers. Each chord has a different unordered leaf pair.
rows=0
for L in range(2,10):
    for g in range(1,L):
        if 2*g<L: continue
        for taken in product((0,1),repeat=L):
            paths=int(any(taken))
            missing=L-sum(taken)+int(g>=2)
            assert g<=paths+missing+max(g-2,0)
            rows+=1
print('participating-leaf ledger rows:',rows)
D=F(1084,1000);M=F(102,1000)
assert 2*F(707,1000)**2<1 and 3*(F(707,1000)-M)**2>1
assert D*D-1<M*M+F(1732,1000)*M and F(1732,1000)**2<3
assert F(1732,1000)-M>D and 5*M<F(707,1000)
print('uniform rational margins: PASS')
