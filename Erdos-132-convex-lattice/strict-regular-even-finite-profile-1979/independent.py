"""Rational exact Q(sqrt(3)) adversarial arcs k=6 and direct population inversion."""
from fractions import Fraction as F

def dist(P,Q):
    x,y=P;u,v=Q
    return (x-u)**2+3*(y-v)**2
def refl(P):
    x,y=P
    return (x+3*y)/2,(x-y)/2
def rot(P):
    x,y=P
    return (x-3*y)/2,(x+y)/2
def asc(Y):
    return all(x<y for x,y in zip(Y,Y[1:]))

checks=0
for d in range(1,36):
    R=F(500+d,1000)
    # r>1/2 via exact de-radicalization
    assert (F(3,4)-R*R)**2>F(3,4)*R*R
    A=[(R,F(0))]
    for _ in range(5):
        A.append(rot(A[-1]))
    P=[]
    for j in range(0,200):
        z=F(j,2000)
        x,y=(1-3*z*z)/(1+3*z*z)-R,2*z/(1+3*z*z)
        if 3*y<x:
            P.append((x,y))
    Q=P+[refl(v) for v in P[::-1]]
    U=[dist(A[0],A[j]) for j in range(4)]
    V=[dist(Q[0],A[-j]) for j in range(4)]
    assert asc([U[0],V[0],V[1],U[1],V[2],U[2],V[3],U[3]])
    for j in (0,1):
        Y=[dist(X,A[-j]) for X in Q]
        assert asc(Y) and Y[0]==V[j] and Y[-1]==V[j+1]
        assert min(Y[len(P):])>U[j]
    assert asc([dist(X,A[-2]) for X in P])
    for X in Q[:-1]:
        T=[dist(X,U0) for U0 in A]
        assert max(T)==1 and sum(dist(X,A[-j])==U[j] for j in range(1,3))<=1
        checks+=1

# Invert b=kq-M and enumerate all M before population bounds, not intervals of n.
counts=[0,0,0]
pairs=set();triples=set()
for h in range(3,80):
    k=2*h
    for q in range(max(3,(h-2)//2),65):
        for i in range(h):
            W=k+i
            # n>k+(k-2)q+2 ⇒ M<i+2q-2
            if W+32*(W//2)-3<=k+(k-2)*q+3:
                continue
            for M in range(i+2*q-2):
                n=W+k*q-M
                if n>=W+32*(W//2)-3:
                    continue
                assert k<=102 and n<=2580 and q<=30
                pairs.add((k,q))
                triples.add((k,q,i))
                counts[0]+=1
                counts[1]+=W%2
                counts[2]+=i==0
print('exact lens profiles',checks)
print('pairs triples, quadruples total/odd W/no I',len(pairs),len(triples),*counts)
