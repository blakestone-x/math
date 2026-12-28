"""Run finite diagnostics. Full diamond-norm SDPs are separate, see README."""
from math import gcd
from check_approximate import channels, step, support
from sympy import S, Rational
import numpy as np


def projectors():
    count = 0
    for n in range(2, 12):
        for b in range(1, 101):
            for a in range(n*b+1):
                if gcd(a,b) > 1:
                    continue
                i, j = min(a,n*b-a), b
                while 0 < i < j:
                    i, j = n*i-j, i
                assert (i>=0) == (a*a+b*b-n*a*b <= 1)
                count += 1
    print("Reduced integer ratios checked:", count)


def qubits():
    rng = np.random.default_rng(112318)
    count = 0
    for p in range(1, 9):
        for r in range(2, 8):
            for repeat in range(6):
                W = np.linalg.qr(rng.normal(size=(p*r,2)) +
                                 1j*rng.normal(size=(p*r,2)))[0].reshape(p,r*2)
                J = W.T @ W.conj()
                eig, U = np.linalg.eigh(J)
                A = ((U*np.sqrt(eig.clip(min=0))) @ U.conj().T).reshape(r,2,r,2)
                P, X, Q = A[:,0,:,0], A[:,0,:,1], A[:,1,:,1]
                norm2 = lambda C: np.linalg.norm(C)**2
                half = norm2((P+Q)/2)
                w = rng.random()
                f = norm2(w*P+(1-w)*Q)
                assert abs(1-f-norm2(X)-w*(1-w)*norm2(P-Q)) < 1e-12
                assert f >= half-1e-12
                sigma = np.trace(J.reshape(r,2,r,2),axis1=1,axis2=3)/2
                d_at_center = np.abs(np.linalg.eigvalsh(J-np.kron(sigma,np.eye(2)))).sum()/4
                assert 1-half <= 1.5*d_at_center+1e-12
                count += 1
    print("Qubit Choi square-root identities tested:",count)


if __name__ == "__main__":
    projectors()
    qubits()
    support()
    step(S.Zero)
    step(Rational(1, 2**16))
    channels()
