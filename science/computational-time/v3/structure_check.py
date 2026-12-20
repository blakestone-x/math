"""Finite algebra checks for structure.md. Python 3.10+, NumPy, no network."""

from functools import lru_cache
from itertools import combinations, product
from math import cos, sin, pi
from random import Random
import numpy as np


def close(x, y, tol=2e-11):
    assert np.max(np.abs(np.asarray(x)-np.asarray(y))) <= tol


def tensor(*factors):
    a = np.array([[1.]])
    for b in factors:
        a = np.kron(a, b)
    return a


@lru_cache(None)
def support_brackets(s, t):
    i = s & t
    a = i
    result = []
    while a:
        if a.bit_count() % 2:
            result.append((s ^ t) | a)
        a = (a-1) & i
    return tuple(result)


def support_closure(n, edges):
    live = {1 << j for j in range(n)} | set(edges)
    seen, todo = [], list(live)
    while todo:
        s = todo.pop()
        seen.append(s)
        for t in seen:
            for a in support_brackets(s, t):
                if a not in live:
                    todo.append(a)
                    live.add(a)
    return live


def predicted(n, edges):
    # Independently find maximal connected components and classify parity.
    components = [1 << j for j in range(n)]
    for e in edges:
        u = 0
        keep = []
        for c in components:
            if c & e:
                u |= c
            else:
                keep.append(c)
        components = keep + [u]
    live = set()
    for c in components:
        even_present = any(e & c and e.bit_count() % 2 == 0 for e in edges)
        for t in range(1, 1 << n):
            if (c & t) == t and (t.bit_count() % 2 or even_present):
                live.add(t)
    return live


def test_closure():
    count = 0
    for n in range(1, 5):
        multi = [t for t in range(1, 1 << n) if t.bit_count() >= 2]
        for mask in range(1 << len(multi)):
            edges = [t for i, t in enumerate(multi) if mask & (1 << i)]
            assert support_closure(n, edges) == predicted(n, edges)
            count += 1
    rnd = Random(308)
    for n in range(5, 8):
        for i in range(30):
            multi = [t for t in range(1, 1 << n)
                     if t.bit_count() >= 2 and (i % 2 or t.bit_count() % 2)]
            edges = rnd.sample(multi, rnd.randrange(1, min(n*2, len(multi))))
            assert support_closure(n, edges) == predicted(n, edges)
    print(f"Support closure: {count} exhaustive hypergraphs through 4 wires, 90 seeded examples through 7 wires")


def test_signs():
    checks = 0
    for r in range(3, 22, 2):
        expected = (-1)**((r-1)//2)
        a = ([-pi/(2*r)]*r if expected < 0
             else [pi/4]+[-3*pi/(4*(r-1))]*(r-1))
        close(sum(a), -pi/2)
        assert -2*expected*np.prod(np.sin(a)) < 0
        checks += 1
    # Check the argument from diagonal probabilities. A support-scaling
    # map with signs ±1 may map a specific projector to a simplex vertex
    # only for a multiplicative pattern of signs.
    n = 4
    size = 2**n
    char = np.array([[(-1)**((s & x).bit_count()) for s in range(size)] for x in range(size)], dtype=int)
    count = 0
    for rest in product((-1,1), repeat=size-1):
        signs = (1,) + rest
        diagonal = char @ signs
        if min(diagonal) >= 0:
            assert np.count_nonzero(diagonal) == 1
            assert np.array_equal(signs, char[np.argmax(diagonal)])
            count += 1
    assert count == size
    print(f"Orientation: {checks} odd sign reversals excluded, 16 of 32768 diagonal patterns survive")


def test_spectator():
    i2 = np.eye(2, dtype=complex)
    X = np.array([[0,1],[1,0]], dtype=complex)
    Y = np.array([[0,-1j],[1j,0]])
    Z = np.diag([1,-1]).astype(complex)
    pauli = (i2,X,Y,Z)
    spin = 1j*Y
    P = np.array([[1],[0]], dtype=complex)
    angle = .272
    count = 0
    for k in range(2, 5):
        d = 2**k
        B = tensor(*([spin]*k))
        close(B @ B.conj(), (-1)**k*np.eye(d))
        if k == 4:
            odd = np.eye(d)
            odd[[0,-1]] = odd[[-1,0]]
            close(B @ odd, odd @ B)
            close(np.linalg.det(odd), -1)
        embed = tensor(np.eye(d//2), P)
        for choices in product(range(4), repeat=k-1):
            weight = sum(bool(j) for j in choices)
            if not weight:
                continue
            Q = tensor(*(pauli[j] for j in choices))
            L = tensor(Q, i2 if weight % 2 else Z)
            U = cos(angle)*np.eye(d) - 1j*sin(angle)*L
            V = cos(angle)*np.eye(d//2) - 1j*sin(angle)*Q
            close(U @ embed, embed @ V)
            close(B @ U.conj(), U @ B)
            count += 1
    print(f"Spectator: {count} unitary identities, real and quaternionic spin flip, disconnected orthogonal representative")


def test_orthogonal():
    rng = np.random.default_rng(291842)
    count = 0
    for d in (16, 64):
        e = np.eye(d)
        v = e[0]
        W = (e-2*np.outer(v,v))/(d-2)
        close(np.trace(W), 1.)
        close(np.linalg.eigvalsh(W)[0], -1/(d-2))
        null = (v+1j*e[1])/np.sqrt(2.)
        close(null.conj() @ W @ null, 0)
        for _ in range(100):
            u,w = np.linalg.qr(rng.normal(size=(d,2)))[0].T
            z = (u+1j*w)/np.sqrt(2.)
            close(z @ z, 0.)
            assert (z.conj() @ W @ z).real >= -1e-13
            t = rng.uniform(0,pi/4)
            c,s = cos(t),sin(t)
            psi = c*u+1j*s*w
            eta = s*u-1j*c*w
            close(psi.conj() @ eta, 0)
            close((c+s)*psi+(s-c)*eta, u+1j*w)
            count += 1
    # In the computational basis of four wires the vector |GHZ+> is
    # spin-real. The extremal nonpositive W has positive proper marginals.
    v = (np.eye(16)[0]+np.eye(16)[-1])/np.sqrt(2.)
    W = (np.eye(16)-2*np.outer(v,v))/14.
    spin4 = tensor(*([np.array([[0,1],[-1,0]])]*4))
    close(spin4 @ v, v)
    for k in (1,2,3):
        for retained in combinations(range(4),k):
            indexes = list(retained)+[j for j in range(4) if j not in retained]
            A = W.reshape((2,)*8).transpose(indexes+[j+4 for j in indexes])
            Wsmall = np.trace(A.reshape(2**k,2**(4-k),2**k,2**(4-k)),axis1=1,axis2=3)
            assert np.linalg.eigvalsh(Wsmall).min() >= -1e-13
            close(np.trace(Wsmall),1.)
    print(f"Orthogonal block: sharp spectra at d=16,64, {count} null-frame trials and all 14 proper GHZ-witness marginals")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with Python assertions enabled")
    test_closure()
    test_signs()
    test_spectator()
    test_orthogonal()
