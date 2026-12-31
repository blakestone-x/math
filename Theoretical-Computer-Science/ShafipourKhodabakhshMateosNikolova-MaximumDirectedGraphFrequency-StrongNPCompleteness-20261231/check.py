from itertools import product, combinations
from random import Random
from fractions import Fraction as F
def h(z):
    return sum(max(0,z[i]-z[(i+1)%3])**2 for i in range(3))
def raydist2(z):
    norm=sum(a*a for a in z)
    return min(norm-F(max(0,z[i]-z[(i+1)%3])**2,2) for i in range(3))
NTR=0
for z in product(range(-8,9),repeat=3):
    delta=2*sum(t*t for t in z)-h(z)
    d=raydist2(z)
    assert delta>=0 and d<=2*delta and (delta==0)==(d==0)
    NTR+=1

def graph(m,clauses):
    N=3*(m+1)
    B=[]
    def row(terms):
        a=[0]*N
        for j,c in terms:a[j]+=c
        B.append(a)
    row([(0,-1),(1,-1),(2,2)])
    for i in range(1,m+1):row([(3*i,1),(3*i+2,-1),(0,-1),(2,1)])
    for C in clauses:
        row([(0,-3),(2,3)]+[(3*i+j,c) for i in C for j,c in enumerate([2,-1,-1])])
    assert all(sum(a)==0 for a in B)
    Q=[[sum(a[i]*a[j] for a in B) for j in range(N)] for i in range(N)]
    H0=1+max(abs(q) for a in Q for q in a)
    K=N*H0
    A=[[0 if i==j else H0+Q[i][j]+int(i//3==j//3 and j%3==(i%3+1)%3) for j in range(N)] for i in range(N)]
    assert min(A[i][j] for i in range(N) for j in range(N) if i!=j)>=1
    return A,B,K

def evaluate(A,x):
    return sum(A[i][j]*max(x[i]-x[j],0)**2 for i in range(len(x)) for j in range(len(x)))

rng=Random(20261231); nform=nvec=nmode=0
rays=((1,-1,0),(0,1,-1),(-1,0,1))
for m in range(3,7):
    allclauses=list(combinations(range(1,m+1),3))
    for rep in range(20):
        C=rng.sample(allclauses,rng.randrange(len(allclauses)+1))
        A,B,K=graph(m,C); N=len(A); nform+=1
        for i in range(25):
            x=[rng.randrange(-7,8) for j in range(N)]
            norm=sum(t*t for t in x)
            assert evaluate(A,x)==K*norm-(K//N)*sum(x)**2-sum(sum(a*b for a,b in zip(r,x))**2 for r in B)+sum(h(x[j:j+3]) for j in range(0,N,3))
            nvec+=1
        for choice in product(range(3), repeat=m):
            x=list(rays[0])+[v for c in choice for v in rays[c]]
            norm=sum(t*t for t in x)
            sat=all(c!=2 for c in choice) and all(sum(choice[i-1]==0 for i in clause)==1 for clause in C)
            assert (evaluate(A,x)==(K+2)*norm)==sat
            nmode+=1
print(f'PASS {NTR} triangle integer triples: exact equality and squared-distance bound')
print(f'PASS {nform} monotone exact-one-in-three instances, {nvec} arbitrary integer signals: graph/penalty identities')
print(f'PASS {nmode} unit-amplitude ray assignments: tight threshold iff satisfying assignment')
