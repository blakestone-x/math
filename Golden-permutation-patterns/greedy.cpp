// Exact total number of distinct patterns, using insertion ranks as a factorial-base code.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <string>
#include <set>
#include <stdexcept>
#include <unordered_set>
#include <vector>

using Word = std::vector<int>;
using Code = std::uint64_t;

std::vector<int> profile(const Word& word) {
    const unsigned n = static_cast<unsigned>(word.size());
    const unsigned total = 1u << n;
    std::vector<unsigned> smaller(n);
    for (unsigned i = 0; i < n; ++i)
        for (unsigned j = 0; j < i; ++j)
            if (word[j] < word[i]) smaller[i] |= 1u << j;
    std::vector<Code> codes(total);
    std::vector<std::unordered_set<Code>> seen(n + 1);
    for (unsigned mask = 1; mask < total; ++mask) {
        const unsigned j = 31u - static_cast<unsigned>(__builtin_clz(mask));
        const unsigned previous = mask ^ (1u << j);
        const unsigned k = __builtin_popcount(mask);
        const unsigned rank = __builtin_popcount(previous & smaller[j]);
        codes[mask] = k * codes[previous] + rank;
        seen[k].insert(codes[mask]);
    }
    std::vector<int> result;
    for (unsigned k = 1; k <= n; ++k) result.push_back(static_cast<int>(seen[k].size()));
    return result;
}

int main(int argc, char** argv) {
    const int limit = argc > 1 ? std::stoi(argv[1]) : 17;
    if (limit < 1 || limit > 20) throw std::invalid_argument("supported lengths: 1 through 20");
    Word best{1};
    std::cout << "1 1 | 1\n";
    for (int n = 2; n <= limit; ++n) {
        std::set<Word> candidates;
        for (int i = 0; i < n; ++i) {
            Word candidate = best;
            candidate.insert(candidate.begin() + i, n);
            for (int r = 0; r < n; ++r) {
                candidates.insert(candidate);
                std::rotate(candidate.begin(), candidate.begin() + 1, candidate.end());
            }
        }
        int score = -1;
        std::vector<int> counts;
        for (const Word& candidate : candidates) {
            auto current = profile(candidate);
            int value = 0;
            for (int c : current) value += c;
            if (value > score) {
                score = value;
                best = candidate;
                counts = current;
            }
        }
        std::cout << n;
        for (int x : best) std::cout << ' ' << x;
        std::cout << " |";
        for (int x : counts) std::cout << ' ' << x;
        std::cout << std::endl;
    }
}
