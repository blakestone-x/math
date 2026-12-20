"""Paired finite-graph check of the localized excursion prediction.

Run with Python 3.10+, NumPy and g++ (C++17). No input or output files.
The simulation uses the rank of the best reachable predecessor for each
new vertex. The probability is indexed by the head of an edge.
"""
from math import e, exp, log, pi, sqrt
from pathlib import Path
import subprocess
import tempfile

import numpy as np


def midpoint(a, b, modes=32):
    """P(E(1/2) <= a | max E <= b), by the killed heat kernel on (0,b).

    Up to a constant, the conditional density at z in units of b is the
    square of sum_n n exp(-pi^2 n^2/(4 b^2)) sin(pi n z). Divide by the
    first exponential to prevent underflow. Integrate each sine product
    over [0,a/b] and normalize using orthogonality over [0,1].
    """
    assert 0 <= a <= b and b > 0
    n = np.arange(1, modes + 1, dtype=float)
    v = n * np.exp(-(n*n - 1) * (pi / (2*b))**2)
    r = a / b
    twice_integral = r * (np.sinc(r*(n[:, None]-n)) - np.sinc(r*(n[:, None]+n)))
    return float(v @ twice_integral @ v / (v @ v))


SAMPLER = r"""
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>

struct Graph {
    // bins[d] counts vertices with maximum rooted path length exactly d.
    std::vector<int> bins{1};
    int reachable = 1;
    void push(int rank) {
        if (rank > reachable) return;
        int d = int(bins.size()) - 1;
        while (rank > bins[d]) rank -= bins[d--];
        if (++d == int(bins.size())) bins.push_back(1);
        else ++bins[d];
        ++reachable;
    }
    int height() const { return int(bins.size()) - 1; }
};

int main() {
    int na, nb, reps;
    double pa, pb;
    std::mt19937_64 rng(51620261220ULL);
    while (std::cin >> na >> nb >> pa >> pb >> reps) {
        if (na < 1 || nb < 2 || nb % 2 || !(1 > pa && pa > pb && pb >= 1e-6)
            || reps < 2) return 1;
        const double sa = 1 / std::log1p(-pa), sb = 1 / std::log1p(-pb);
        auto draw = [&](double scale) {
            double u = ((rng() >> 12) + .5) * 0x1.0p-52;
            return 1 + int(std::log(u) * scale);
        };
        std::vector<int> layer(na);
        for (int t = 0; t < reps; ++t) {
            Graph start, middle;
            // Identical random ranks within each block across placements.
            // Each of the two marginal simulations has independent ranks.
            for (int &k : layer) start.push(k = draw(sa));
            auto background = [&]() {
                for (int i = 0; i < nb / 2; ++i) {
                    int k = draw(sb);
                    start.push(k);
                    middle.push(k);
                }
            };
            background();
            for (int k : layer) middle.push(k);
            background();
            std::cout << start.height() << ' ' << middle.height() << ' ';
        }
        std::cout << '\n';
    }
}
"""


def main():
    # All rows use the same three nominal widths, rounded to whole vertices.
    cases = []
    for T, pa, pb, pairs in [(30, .08, .002, 1400), (50, .05, .001, 700),
                             (100, .04, .0005, 275)]:
        for nominal in (.4, 1.4, 3.):
            na = int(nominal/pa + .5 + 1e-10)
            nb = round((T-na*pa)/pb)
            assert nb % 2 == 0 and abs(na*pa + nb*pb - T) < 1e-10
            cases.append((na, nb, pa, pb, pairs))

    # Added after the nine exploratory settings. Fix the asymptotic exponents
    # and width. Round the vertex counts, then set the probabilities to get T exactly.
    for T, pairs in [(32,2000),(72,1200),(128,700),(200,400)]:
        na = round(2*exp(.188*sqrt(e*T)))
        nb = 2*round((T-2)*exp(.36*sqrt(e*T))/2)
        cases.append((na,nb,2/na,(T-2)/nb,pairs))

    with tempfile.TemporaryDirectory() as folder:
        exe = Path(folder) / 'layers'
        subprocess.run(['g++', '-O3', '-std=c++17', '-x', 'c++', '-', '-o', str(exe)],
                       input=SAMPLER, text=True, check=True)
        data = ''.join(' '.join(map(str, row)) + '\n' for row in cases)
        result = subprocess.run([str(exe)], input=data, capture_output=True,
                                text=True, check=True)

    print('Same head probabilities reordered. Loss = start height minus midpoint height.')
    print('T p_a p_b w n pairs q predicted_loss start_mean mid_mean mean_loss paired_SE')
    for row, line in zip(cases, result.stdout.splitlines(), strict=True):
        na, nb, pa, pb, pairs = row
        if pairs==2000:
            print('Follow-up sequence targeting a=.188, b=.36, width=2.')
        obs = np.fromstring(line, sep=' ', dtype=int).reshape(pairs, 2)
        assert np.all((0 <= obs) & (obs <= na + nb))
        T, w = na*pa + nb*pb, na*pa
        a, b = (log(1/p)/sqrt(e*T) for p in (pa, pb))
        q = midpoint(a, b)
        assert 0 < q < 1 and abs(q - midpoint(a, b, 64)) < 1e-12
        predicted = -log(q + (1-q)*exp(-e*w))
        diff = obs[:, 0] - obs[:, 1]
        values = [q, predicted, *obs.mean(axis=0), diff.mean(), diff.std(ddof=1)/sqrt(pairs)]
        print(f'{T:g} {pa:g} {pb:g} {w:g} {1+na+nb} {pairs}',
              *(f'{v:.4f}' for v in values))
    print('Predicted loss is a shift on a continuous extremal scale. Comparing means')
    print('is heuristic at finite size. SE measures Monte Carlo error only.')


if __name__ == '__main__':
    main()
