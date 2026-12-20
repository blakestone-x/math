"""Repeatable numerical and exact sanity checks for filters.md. Requires NumPy."""
from fractions import Fraction as F
from itertools import permutations
import math
import numpy as np

rng = np.random.default_rng(20261219)
tol = 2e-11


def close(x, y):
    assert np.max(np.abs(np.asarray(x)-np.asarray(y))) < tol, (x, y)


def gram(n):
    a = rng.normal(size=(n, n)) + 1j*rng.normal(size=(n, n))
    b = a.conj().T @ a
    return b / b.trace().real


def wedge(d):
    out = np.zeros((d,)*d)
    for p in permutations(range(d)):
        parity = sum(x > y for i,x in enumerate(p) for y in p[i+1:])
        out[p] = (-1)**parity / math.sqrt(math.factorial(d))
    return out.ravel()


def rating(K):
    return abs(np.linalg.det(K))**(2/len(K))


def swap(d):
    return np.eye(d*d).reshape(d,d,d,d).transpose(1,0,2,3).reshape(d*d,d*d)


def coincidence(rho, x, y):
    return np.trace(rho @ np.kron(x, y)).real


def check_ports():
    for d in range(2, 5):
        w = wedge(d)
        close(w @ w, 1.)
        for _ in range(8):
            E = gram(d)
            tensor = E
            for _ in range(d-1):
                tensor = np.kron(tensor, E)
            close(w @ tensor @ w, np.linalg.det(E))
            K = E
            L = gram(d)
            close(rating(L @ K), rating(K)*rating(L))
    for d in range(2, 8):
        anti = (np.eye(d*d)-swap(d))/(d*(d-1))
        rho = gram(d*d)
        close(np.trace(anti), 1.)
        for _ in range(5):
            _, basis = np.linalg.eigh(gram(d))
            misses = []
            for v in basis.T:
                effect = np.eye(d)-np.outer(v, v.conj())
                close(coincidence(anti, effect, effect), 1-2/d)
                misses.append(coincidence(rho, effect, effect))
            assert sum(misses) >= d-2-tol
        for _ in range(5):
            x,y,z = (gram(d)/3 for _ in range(3))
            p = lambda e: coincidence(rho, e, e)
            gap = p(x+y+z)+p(y)-p(x+y)-p(y+z)
            close(gap, coincidence(rho,x,z)+coincidence(rho,z,x))
            assert gap >= -tol
            if d == 2:
                det = np.linalg.det
                close(det(x+y+z)+det(y)-det(x+y)-det(y+z), 2*coincidence(anti,x,z))
    print("Filter and Slater identities d=2..4, two-port sharp bounds and gap d=2..7 passed")


def check_qubit():
    pauli = (np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1]))
    six = [(np.eye(2)+s*M)/2 for s in (-1,1) for M in pauli]
    w = wedge(2)
    for _ in range(500):
        rho = gram(4)
        p = lambda x: coincidence(rho,x,x)
        mean = np.mean([p(proj) for proj in six])
        close(1-3*mean, w @ rho @ w)
        _, V = np.linalg.eigh(gram(2))
        P = np.outer(V[:,0],V[:,0].conj())
        R = np.eye(2)-P
        b,a = sorted(rng.random(2))
        E = a*P+b*R
        close(p(E)-a*b, (a-b)*(a*p(P)-b*p(R)))
        assert abs(p(E)-a*b) <= max(p(P),p(R))+tol
        assert max(p(P),p(R)) <= 3*mean+tol
    print("Qubit uniform error identity and six-setting fidelity, 500 seeded cases passed")


def check_factory():
    for d in range(2, 7):
        # Exact prefix computation bounds all future output probabilities by survival.
        # Input bias chosen so the target q is rational.
        q = F(4,5)
        p = q**d
        survival, emitted, cost = F(1), F(0), F(0)
        for j in range(1, 201):
            cost += survival
            emitted += survival*p
            survival *= (1-p)*(1-F(1,j*d))
            assert emitted <= q <= emitted+survival
            assert cost*p == emitted
        assert survival < F(1,10**18)
    for m in (4, 64, 1024):
        q = F(3, 5)
        pgf_zero = (1-float(q/m))**m
        assert abs(pgf_zero-math.exp(-float(q))) < 1/m
        assert m*(q/m)**(-1) == m**2/q
    print("Exact power-factory prefix bounds d=2..6 and straight-path scaling passed")


def check_reference():
    # Verify the retained states, pulse biases and bounds, without simulating
    # the external linear Bernoulli factory or claiming a runtime benchmark.
    for d in range(2,5):
        v = np.eye(d).ravel()/math.sqrt(d)
        pair = np.outer(v,v)
        for _ in range(20):
            E = gram(d) * rng.uniform(0.05,0.5)
            t = E.trace().real
            phi = ((np.kron(E,np.eye(d)) @ pair).reshape(d,d,d,d)).trace(axis1=0,axis2=2)
            close(phi, E.T/d)
            R = phi / (t/d)
            q = np.linalg.det(E).real**(1/d)
            p = np.linalg.det(R).real
            close(t*p**(1/d),q)
            ratio = t/q
            lower = q*np.trace(np.linalg.inv(E)).real
            upper = 19*d+d*d*ratio**(d-1)
            assert lower>=d-tol and lower<=upper
            if d==2:
                assert abs(lower/ratio-1)<1e-9
            main = t*d/(t/d)*p**(1/d-1)
            assert abs(main/(upper-19*d)-1)<1e-9
            for m in (1,10,100):
                q_step = np.linalg.det(E/m).real**(1/d)
                close(m*q_step,q)
                assert abs((t/m)/q_step/ratio-1)<1e-9
    print("Retained-reference states, pulse and cost formulas d=2..4 passed")


if __name__ == "__main__":
    check_ports()
    check_qubit()
    check_factory()
    check_reference()
