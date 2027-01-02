"""Exact finite diagnostic for independent symmetric real blocks and elliptic covariance."""
from fractions import Fraction as F
from itertools import product

def matmul(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def tr(A):return sum(A[i][i] for i in range(len(A)))
def trprod(A,B,C):return tr(matmul(matmul(A,B),C))
def off(A):return [[A[i][j] if i//2!=j//2 else F(0) for j in range(len(A))] for i in range(len(A))]
def diagblock(A):return [[A[i][j] if i//2==j//2 else F(0) for j in range(len(A))] for i in range(len(A))]
# Blocks chi = sqrt(2)*one of (+e1,-e1,+e2,-e2); covariance I and dependent coordinates.
blocks=[(1,0),(-1,0),(0,1),(0,-1)]
samples=[tuple(x for block in seq for x in block) for seq in product(blocks,repeat=3)]
def qform(A,v):return 2*sum(v[i]*A[i][j]*v[j] for i in range(6) for j in range(6))-tr(A)
def avg(vals):return sum(vals)/len(vals)
M=[[F(((min(i,j)+1)*(max(i,j)+2))%11-5,7) for j in range(6)] for i in range(6)]
N=[[F(((min(i,j)+3)*(max(i,j)+5))%13-6,5) for j in range(6)] for i in range(6)]
M0,N0=off(M),off(N);MD,ND=diagblock(M),diagblock(N)
assert avg([qform(M0,v)**2*qform(N0,v) for v in samples])==8*trprod(M0,M0,N0)
assert avg([qform(MD,v)*qform(ND,v)*qform(M0,v) for v in samples])==0
print("PASS exact triangular-block moment factor 8 and odd-edge cancellation")

# Verify covariance formula for iid elliptic entries z = (4/5)*chi_x + i*(3/5)*chi_y.
P=[[F(1),F(1,3),F(-1,7)],[F(1,3),F(-2),F(1,5)],[F(-1,7),F(1,5),F(1)]]
Q=[[F(0),F(2,3),F(-1,4)],[F(-2,3),F(0),F(1,7)],[F(1,4),F(-1,7),F(0)]]
R=[[F(2),F(-1,4),F(1,6)],[F(-1,4),F(-1),F(2,5)],[F(1,6),F(2,5),F(-1)]]
S=[[F(0),F(-1,5),F(1,3)],[F(1,5),F(0),F(3,7)],[F(-1,3),F(-3,7),F(0)]]
rr,ss=F(4,5),F(3,5)
tau=rr**2-ss**2
ER4=2*(rr**4+ss**4)
kappa=ER4-2-tau*tau
def realify(P,Q):
    A=[[F(0) for _ in range(6)]for _ in range(6)]
    for i in range(3):
        for j in range(3):
            A[2*i][2*j]=rr**2*P[i][j]
            A[2*i+1][2*j+1]=ss**2*P[i][j]
            A[2*i][2*j+1]=-rr*ss*Q[i][j]
            A[2*j+1][2*i]=-rr*ss*Q[i][j]
    return A
A,B=realify(P,Q),realify(R,S)
lhs=avg([qform(A,v)*qform(B,v) for v in samples])
pp,qq=tr(matmul(P,R)),tr(matmul(Q,S))
rhs=(pp-qq)+tau*tau*(pp+qq)+kappa*sum(P[i][i]*R[i][i] for i in range(3))
assert lhs==rhs,(lhs,rhs)
print("PASS exact elliptic covariance formula, tau =",tau,"kappa =",kappa)
