"""Standalone synthetic checks of finite orders and real/complex routing.
Only NumPy and the Python standard library are required.
"""
from itertools import product
import numpy as np

rng = np.random.default_rng(27182818)


def verify_orders():
    # Construct transitive closures of ordered random acyclic graphs.
    trials = 0
    for n in (1, 3, 7, 16, 32, 64):
        for density in (0, .03, .15, .4, 1):
            for _ in range(5):
                order = np.triu(rng.random((n, n)) < density, 1)
                for j in range(n):
                    order |= order[:, j, None] & order[None, j, :]
                depth = np.ones(n, dtype=int)
                for j in range(n):
                    depth[j] += depth[order[:, j]].max(initial=0)
                # Forget the generating topological sort before peeling layers.
                perm = rng.permutation(n)
                rel = order[np.ix_(perm, perm)]
                layer = np.zeros(n, dtype=int)
                rounds = 0
                while (layer == 0).any():
                    unused = layer == 0
                    sources = unused & ~rel[unused].any(axis=0)
                    assert sources.any()
                    rounds += 1
                    layer[sources] = rounds
                assert rounds == depth.max() and np.array_equal(layer, depth[perm])
                trials += 1
    print('Finite orders: dynamic-programming depths matched source layers on', trials, 'graphs')


def unit_rows(n, dimension):
    z = rng.normal(size=(n, dimension)) + 1j*rng.normal(size=(n, dimension))
    return z / np.linalg.norm(z, axis=1, keepdims=True)


def verify_routes(n=6, m=4):
    # Every tuple of sender labels appears, so all fixed backgrounds are tested.
    labels = np.array(list(product(range(m), repeat=n)))
    amplitudes = labels/(m-1)
    levels = np.arange(m)
    other_count = m**(n-1)
    # Orthogonal Householder mixer sends the first input equally to every port.
    e = np.eye(n)[0]
    u = np.ones(n)/np.sqrt(n)
    v = (e-u)/np.linalg.norm(e-u)
    H = np.eye(n)-2*np.outer(v, v)
    assert np.allclose(H.T@H, np.eye(n)) and np.allclose(H[:, 0], u)
    assert np.allclose(H[0], u)
    real_coeff = np.outer(H[0], H[:, 0])
    real_energy = (amplitudes@real_coeff.T)**2
    totals = labels.sum(axis=1)
    assert np.allclose(real_energy, (totals[:, None]/(n*(m-1)))**2)
    # Energy falls exactly on bin boundaries. Evaluate the ideal bin as the
    # integer 2*total**2, avoiding accidental roundoff in floor(float).
    real_delta = 1/(2*n**2*(m-1)**2)
    ideal_bins = 2*totals**2
    assert np.max(abs(real_energy/real_delta-ideal_bins[:, None])) < 1e-10
    for j in range(n):
        line = np.moveaxis(ideal_bins.reshape((m,)*n), j, -1).reshape(-1, m)
        assert np.all(np.diff(line, axis=1) >= 2)
    print('Real routing: N', n, 'M', m, 'step %.9g'%real_delta,
          'all', n*n*other_count, 'receiver/sender/background tests gave', m, 'distinct bins')

    # Each normalized row samples the law of an independent Haar column (or
    # row). Fan[j,i] is sender j's amplitude into receiver i, and mix[i,j]
    # is the associated receiver coefficient.
    fan, mix, signals = unit_rows(n, n), unit_rows(n, n), unit_rows(n, 2)
    c = fan.T*mix
    alpha = abs(c)**2
    alpha_min = alpha.min()
    delta = alpha_min/(8*(m-1)**2)
    assert 0 < delta < alpha_min/(4*(m-1)**2) and 1/delta < 1.e12
    received = np.einsum('bj,ij,jk->bik', amplitudes, c, signals)
    energy = np.sum(abs(received)**2, axis=-1)
    assert np.all(energy <= 1+1e-12)
    bins = np.floor(energy/delta).astype(np.int64)
    max_count = 0
    for j in range(n):
        shape = (m,)*n+(n,)
        line = np.moveaxis(energy.reshape(shape), j, -1).reshape(other_count, n, m)
        # As a function of the single varying label, energy is a quadratic
        # with leading coefficient alpha[i,j]/(m-1)**2, independent of context.
        assert np.allclose(np.diff(line, n=2, axis=-1),
                           2*alpha[None, :, j, None]/(m-1)**2, atol=1e-13, rtol=1e-9)
        codes = np.moveaxis(bins.reshape(shape), j, -1).reshape(-1, m)
        max_count = max(max_count, int((codes[:, :, None] == codes[:, None, :]).sum(-1).max()))
        assert np.array_equal(np.unique(labels[:, j]), levels)
    # For any three increasing integer labels, linear interpolation of the
    # two extreme energies exceeds the middle energy by at least the leading
    # coefficient. Three values cannot lie together in any shorter bin.
    assert max_count <= 2
    print('Complex routing: alpha_min %.10g, step %.10g, max bin multiplicity %d across %d tests'%
          (alpha_min, delta, max_count, n*n*other_count))


if __name__ == '__main__':
    verify_orders()
    verify_routes()
