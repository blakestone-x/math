import sympy as S
def blocks(X):
    n=X.rows; ranks=[n];Y=S.eye(n)
    for j in range(1,n+2):
        Y=Y*X;ranks.append(Y.rank())
        if ranks[-1]==0:break
    assert ranks[-1]==0
    diffs=[ranks[i]-ranks[i+1] for i in range(len(ranks)-1)]+[0]
    return tuple(sorted((i+1 for i in range(len(diffs)-1) for _ in range(diffs[i]-diffs[i+1])),reverse=True))
for n in range(3,13):
    k=1 if n%2 else 2;s=n-k
    J=S.zeros(s);N=S.zeros(s)
    for i in range(s):
        J[i,s-1-i]=(-1)**i
        if i+1<s:N[i,i+1]=1
    assert J.T==-J and N.T*J+J*N==S.zeros(s)
    A=N*J.inv(); assert A==A.T and A.rank()==s-1
    C=S.diag(J,S.zeros(k));U=S.zeros(s,k);E=S.zeros(k)
    if k==1: E[0,0]=1
    else:
        v=A.nullspace()[0]
        idx=next(i for i in range(s) if v[i])
        U[idx,0]=1
    B=A.row_join(U).col_join(U.T.row_join(E))
    X=S.zeros(n).row_join(B).col_join(C.row_join(S.zeros(n)))
    assert B==B.T and C==-C.T and B.det()==0
    expected=(2*n-2,2) if k==1 else (2*n-2,1,1)
    assert B.rank()==n-1 and C.rank()==n-k
    assert blocks(X)==expected
    if k==1:
        B0=A.row_join(U).col_join(U.T.row_join(S.zeros(k)))
        X0=S.zeros(n).row_join(B0).col_join(C.row_join(S.zeros(n)))
        assert B0.rank()==n-2 and blocks(X0)==(2*n-2,1,1)
    print(n,'rankBC', (B*C).rank(), 'BCblocks', blocks(B*C),'Xblocks',blocks(X))
print("PASS")
