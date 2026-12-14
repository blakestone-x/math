"""Exact arithmetic diagnostics for the signed anisotropic rectangle proof."""
from fractions import Fraction as F

def det(x,y):return x[0]*y[1]-x[1]*y[0]
def area(P):return sum(det(x,y) for x,y in zip(P,P[1:]))/F(2)
def H(W,v):return max(x*v[0]+y*v[1] for x,y in W)
def length(W,P):
    return sum(H(W,(x[1]-y[1],y[0]-x[0]))for x,y in zip(P,P[1:]))
def scale(r,P):return [(r*x,r*y)for x,y in P]
def qcheck(W,arc,a,b,r):
    alpha,beta=H(W,(1,0)),H(W,(0,1))
    full=area(W+W[:1]);m=min(beta*a,alpha*b)
    assert full>=2*alpha*beta and length(W,W+W[:1])==2*full
    P=scale(r,arc)
    A=area([(0,0)]+P+[(0,0)])
    l=length(W,P)
    assert A==r*r*full/4 and l*l==full*A
    assert all(0<=x<=a and 0<=y<=b for x,y in P)
    assert A<=m*m/full and l<=m
    print('corner and transition:',A,l,m*m/full,m)
def slicecheck(W,a,b,A):
    alpha,beta=H(W,(1,0)),H(W,(0,1))
    if beta*a<=alpha*b:
        v=A/a;P=[(0,0),(a,0),(a,v),(0,v),(0,0)]
        l=length(W,[P[2],P[3]])
    else:
        v=A/b;P=[(0,0),(v,0),(v,b),(0,b),(0,0)]
        l=length(W,[P[1],P[2]])
    assert area(P)==A and l==min(beta*a,alpha*b)
    print('slice:',A,l)

if not __debug__:raise RuntimeError('Run with assertions.')
D=[(F(3,2),0),(0,1),(F(-3,2),0),(0,-1)]
B=[(2,1),(-2,1),(-2,-1),(2,-1)]
qcheck(D,D[:2],F(3),F(2),F(2))
qcheck(B,[(2,0),(2,1),(0,1)],F(4),F(3,2),F(1,2))
slicecheck(B,F(4),F(3,2),F(2))
P=[(3,0),(0,3),(3,3),(0,2),(3,1),(0,4)]
R1=lambda P:[(x,-y)for x,y in P]
R2=lambda P:[(-x,y)for x,y in P]
F4=P+R2(P)[::-1]+R1(R2(P))+R1(P)[::-1]
assert all(X[-1]==Y[0]for X,Y in zip([P,R2(P)[::-1],R1(R2(P)),R1(P)[::-1]],[R2(P)[::-1],R1(R2(P)),R1(P)[::-1],P]))
assert F4[0]==F4[-1] and length(D,F4)==4*length(D,P) and area(F4)==4*area(P)
print('self-crossing reflection:',area(P),length(D,P),area(F4),length(D,F4))
