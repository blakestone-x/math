"""Numerical illustration only: higher even/odd Hermite transforms of a Haar frame."""
import numpy as np
from scipy.special import eval_hermitenorm
from math import factorial
from numpy.linalg import qr
rng=np.random.default_rng(20261231)
for n in (128,256,512):
    m=n//2
    stats=[]
    for _ in range(3):
        O,_=qr(rng.normal(size=(n,m)),mode='reduced')
        X=np.sqrt(n)*O
        A=[eval_hermitenorm(d,X)/np.sqrt(n*factorial(d)) for d in (2,3,4)]
        assert np.linalg.norm(A[0].T@np.ones(n)/np.sqrt(n))<1e-12
        S=[a@a.T for a in A]
        P=[q@q.T for q in [qr(a,mode='reduced')[0] for a in A]]
        ref=[rng.normal(size=(n,m))/np.sqrt(n) for i in range(3)]
        T=[a@a.T for a in ref]
        stats.append([np.trace(S[0])/n,np.trace(S[0]@S[0])/n,np.trace(S[0]@S[1])/n,np.trace(P[0]@P[1])/m,np.trace(P[0]@P[1]@P[0]@P[1])/m,np.trace(T[0]@T[1])/n])
    print('n',n,'moments',np.round(np.mean(stats,axis=0),5))
print('reference limits: MP mean .5, second .75, mixed .25, principal cos² .5, cos⁴ .375')
