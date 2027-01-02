#!/usr/bin/env python3
"""Exact rational checks, not a proof; requires sympy."""
import sympy as S
from itertools import product

I=S.eye(2); O=S.zeros(2)
J=O.row_join(I).col_join((-I).row_join(O))
Q=S.Rational
def diag_pair(x,y):return S.diag(x,y,x,y)
def upper(B):return I.row_join(B).col_join(O.row_join(I))
def lower(B):return I.row_join(O).col_join(B.row_join(I))
def symp(M,J0=J):return M.T*J0*M==J0
U=upper(S.Matrix([[1,2],[2,0]]))
V=lower(S.Matrix([[3,1],[1,-1]]))
W=upper(S.Matrix([[0,1],[1,1]]))*V
assert all(symp(A) for A in [U,V,W])
c=Q(1,2); X1=c*U
F1=J-X1.T*J*X1
count=0; adm=0; singular=0
for d1,d2 in product([Q(1,3),Q(3,5),Q(1),Q(3,2),Q(3)],repeat=2):
    D=diag_pair(d1,d2); K=V*D*W; X2=X1*K
    assert X1*X2!=X2*X1
    F2=J-X2.T*J*X2; DK=J-K.T*J*K
    assert F2.det()!=0
    r=DK.rank()//2
    M=F2.inv()*K.T*F1*K
    v=[(1-c*c)*d*d/(1-c*c*d*d) for d in [d1,d2]]
    assert M==W.inv()*diag_pair(*v)*W
    assert sum(t==1 for t in v)==2-r
    allowed=all(0<t<=1 for t in v)
    assert allowed==(d1<=1 and d2<=1)
    count+=1; adm+=allowed; singular+=allowed and r<2
print("general rational gain pairs",count," admissible",adm," singular relative admissible",singular)
for R in (S.Matrix([[1,-1],[1,1]]), S.Matrix([[Q(1,2),1],[0,Q(1,2)]])):
    K=S.diag(R,I); X2=X1*K
    N=J.inv()*K.T*J*K
    assert N==S.diag(R,R.T)
    F2=J-X2.T*J*X2
    assert F2.det()!=0 and (J-K.T*J*K).det()!=0
    M=F2.inv()*K.T*F1*K
    assert M==(S.eye(4)-c*c*N).inv()*(1-c*c)*N
    if R[0,0]==1:
        assert any(S.im(v)!=0 for v in M.eigenvals())
    else:
        assert not M.is_diagonalizable()
print("nonreal and Jordan excluded: PASS")
# Realized environmental pure covariance, full and singular ranks.
Js=[S.zeros(0),S.Matrix([[0,1],[-1,0]]),J]
for rank in range(3):
    if rank==0:
        Ap=S.eye(4); Bp=S.zeros(0,4); Se=S.zeros(0)
    elif rank==1:
        Ap=diag_pair(1,Q(3,5))
        Bp=S.Matrix([[0,Q(4,5),0,0],[0,0,0,Q(4,5)]])
        Se=S.Matrix([[1,2],[0,1]])
    else:
        Ap=diag_pair(Q(3,5),Q(5,13))
        Bp=diag_pair(Q(4,5),Q(12,13))
        Se=W
    Sa=U; St=V
    A=Sa.inv()*Ap*St
    B=Se.inv()*Bp*St if rank else Bp
    assert A.T*J*A+B.T*Js[rank]*B==J
    V1=Sa.T*Sa; V2=St.T*St; Ve=Se.T*Se
    assert V2==A.T*V1*A+B.T*Ve*B
    assert V1*J*V1==J and V2*J*V2==J
    assert Ve*Js[rank]*Ve==Js[rank]
    M=J.inv()*A.T*J*A
    assert M==St.inv()*Ap**2*St
    assert (M-S.eye(4)).rank()==2*rank
print("pure covariance and every relative rank: PASS")
