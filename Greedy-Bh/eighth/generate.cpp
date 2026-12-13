// Adapted from ../seventh/prefix.cpp. No input table or formula.
// Compute the first eight positive greedy B_h terms directly.
// g++ -std=c++17 -O3 generate.cpp -o /tmp/eighth
// /tmp/eighth > /tmp/terms.txt 2> /tmp/generation.txt
// Optional --pair restricts the calculation to h=94,95.
#include <algorithm>
#include <array>
#include <iostream>
#include <string>

using Int = long long;
using Widths = std::array<int, 8>;
using Terms = std::array<Int, 8>;

Int floor_div(Int a, Int b) { return a / b - (a % b < 0); }
Int ceil_div(Int a, Int b)  { return a / b + (a % b > 0); }

struct Search {
    int h;
    Terms w{1};
    Int best = 0;
    Int nodes = 0;
    std::array<Int, 3> covered{};

    // Can one witness cover this entire box? y and z are the remaining
    // sums at the bottom and top corners, already multiplied by m.
    bool witness(int j, Int y, Int z, int P, int N, int m,
                 const Widths& a) const {
        if (y < -N*w[j] || z > P*w[j]) return false;
        if (j == 0) return true;  // Unit weight, so both sums are forced.

        // The bottom coefficient is d and the top is d + m*a[j].
        // All still smaller weights are at most w[j-1].
        Int low = ceil_div(z - m*a[j]*w[j] - P*w[j-1], w[j]);
        Int high = floor_div(y + N*w[j-1], w[j]);
        int lo = int(std::max<Int>(-N, low));
        int hi = int(std::min<Int>(P - m*a[j], high));
        for (int d = lo; d <= hi; ++d) {
            int e = d + m*a[j];
            if (witness(j-1, y - d*w[j], z - e*w[j],
                        P - std::max(0, e), N + std::min(0, d), m, a))
                return true;
        }
        return false;
    }

    // Search x + sum_i [0,a[i]] w[i], where z is its largest integer.
    void visit(int k, Int x, Int z, Widths a) {
        if (x >= best) return;
        ++nodes;
        int i = 0;
        for (int j = 1; j <= k; ++j) if (a[j] > a[i]) i = j;
        // Bigger boxes can always be split. At singletons try every m.
        int limit = a[i] ? std::min(2, h) : h;
        for (int m = 1; m <= limit && z*m <= h*w[k]; ++m) {
            if (witness(k, x*m, z*m, h, h-m, m, a)) {
                ++covered[std::min(m, 3)-1];
                return;
            }
        }
        if (a[i] == 0) {
            best = x;
            return;
        }
        int width = a[i];
        int cut = (width + 1)/2;
        a[i] = cut - 1;
        visit(k, x, z - (width + 1 - cut)*w[i], a);
        a[i] = width - cut;
        visit(k, x + cut*w[i], z, a);
    }

    // Partition [x,x+L] plus the already chosen higher digit ranges.
    void partition(int k, int j, Int x, Int L, Widths a) {
        if (j == 0) {
            a[0] = int(L);
            Int z = x;
            for (int i = 0; i <= k; ++i) z += a[i]*w[i];
            visit(k, x, z, a);
            return;
        }
        int n = int(L / w[j]);
        if (n > 0) {
            a[j] = n - 1;
            partition(k, j-1, x, w[j]-1, a);
        }
        a[j] = 0;
        partition(k, j-1, x + n*w[j], L % w[j], a);
    }

    void run() {
        for (int k = 0; k < 7; ++k) {
            best = h*w[k] + 1;
            Int start = w[k] + 1;
            if (start < best) partition(k, k, start, best - start - 1, {});
            w[k+1] = best;
        }
        std::cout << h;
        for (auto v : w) std::cout << ' ' << v;
        std::cout << '\n';
    }
};

int main(int argc, char** argv) {
    bool pair = argc == 2 && std::string(argv[1]) == "--pair";
    if (argc > 1 && !pair) return 2;
    int first = pair ? 94 : 1;
    Int nodes = 0, previous = 0;
    std::array<Int, 3> covered{};
    for (int h = first; h <= 95; ++h) {
        Search row{h};
        row.run();
        nodes += row.nodes;
        for (int i = 0; i < 3; ++i) covered[i] += row.covered[i];
        if (row.w[7] <= previous)
            std::cerr << "Nonincrease " << h-1 << " -> " << h << "   "
                      << previous << " -> " << row.w[7]
                      << "   drop " << previous - row.w[7] << '\n';
        previous = row.w[7];
    }
    std::cerr << "Orders " << first << " through 95\n"
              << "Visited boxes " << nodes << '\n'
              << "Certified boxes by multiplicity (1, 2, >=3) "
              << covered[0] << ' ' << covered[1] << ' ' << covered[2] << '\n';
}
