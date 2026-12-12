from scipy.optimize import linprog
import numpy as np
from sympy import Matrix

def verify(n,m,verbose=True):
    N=1<<n
    E=(n+1)*m-2*N
    # Walsh eigenvalues of all sphere operators by successive multiplication by (1+x) or (1-x)
    cols=[]
    for j in range(n+1):
        p=[1]
        for t in range(n):
            s=1 if t>=j else -1
            p=[a+s*b for a,b in zip(p+[0],[0]+p)]
        cols.append(p)
    # Instead of using any given certificate, maximize the sum lower bound subject to all sphere inequalities.
    lam=[1+p[1] for p in cols]
    levels=[(d,p) for p in [1,2,0] for d in range(1,n+1)]
    mat=[[1]+[cols[j][d]*lam[j]**p for d,p in levels] for j in range(1,n+1)]
    rhs=[l*l for l in lam[1:]]
    objectives=[m*(N-m)]+[-cols[0][d]*m**(2-p)*E**p for d,p in levels]
    fit=linprog(-np.array(objectives)/N,mat,rhs,method='highs')
    assert fit.success
    ids=np.where(fit.x>1e-9)[0].tolist()
    binding=np.where(fit.slack<1e-7)[0].tolist()
    L=Matrix(mat).extract(binding,ids)
    coeffs=(L.T*L).inv()*L.T*Matrix([rhs[i] for i in binding])
    assert min(coeffs)>=0
    assert min(Matrix(rhs)-Matrix(mat)[:,ids]*coeffs)>=0
    lower=(sum(a*objectives[i] for i,a in zip(ids,coeffs))+E*E)/N
    # Max energy via integer partitions with each positive excess taking 1..n-1.
    # Dynamic program over extra units above one, with each part capped at n-2.
    T=E-max(0,(m-E+1)//2)
    dp=[0]
    for r in range(1,T+1):
        dp.append(max(t*t+t+dp[r-t] for t in range(1,min(r,n-2)+1)))
    upper=E+dp[T]
    if verbose:print(n,m,lower,upper,lower-upper,[(levels[i-1] if i else 'base',str(x)) for i,x in zip(ids,coeffs)])
    return lower>upper
if __name__=='__main__':
    for n,m in zip(range(10,21,2),[194,648,2251,7879,28222,101607]):
        assert verify(n,m)
