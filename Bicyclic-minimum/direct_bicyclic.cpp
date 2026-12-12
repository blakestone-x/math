// Enumerate degree-ordered simple graphs and count facets by integral labels.
// g++ -O3 -std=c++17 direct_bicyclic.cpp -o direct && ./direct
#include <algorithm>
#include <array>
#include <functional>
#include <iostream>
#include <stdexcept>
#include <utility>
#include <vector>

namespace {
constexpr int cap = 9;
struct Search {
    const int n;
    std::vector<std::pair<int,int>> edges;
    int adj[cap]{}, deg[cap]{}, order[cap]{}, parent[cap]{}, label[cap]{};
    int best = 1 << 28, ties = 0, connected = 0;
    bool correct_type = false;

    explicit Search(int n) : n(n) {
        for (int i = 0; i < n; ++i)
            for (int j = i+1; j < n; ++j)
                edges.emplace_back(i,j);
    }

    // A spanning tree of the full graph. Its edges need not be tight.
    bool bfs() {
        int size = 1, seen = 1;
        order[0] = 0;
        for (int k = 0; k < size; ++k) {
            int v = order[k];
            for (int u = 0; u < n; ++u) {
                if (!((adj[v] & ~seen) & (1 << u))) continue;
                seen |= 1 << u;
                order[size++] = u;
                parent[u] = v;
            }
        }
        return size == n;
    }

    int count(int k, int used, int odd) {
        if (k == n) {
            // Flood from vertex 0 using just edges with nonzero differences.
            // On a feasible labeling this means opposite parity.
            int seen = 1, queue[cap] = {}, size = 1;
            for (int i = 0; i < size; ++i) {
                int v = queue[i];
                int opposite = ((odd >> v)&1) ? ~odd : odd;
                int next = adj[v] & opposite & ~seen;
                seen |= next;
                for (int j = 0; next; ++j, next >>= 1)
                    if (next&1) queue[size++] = j;
            }
            return seen == used;
        }
        int v = order[k], lo = label[parent[v]]-1, hi = lo+2;
        for (int i = 0; i < n; ++i) if (((adj[v] & used) >> i)&1) {
            lo = std::max(lo,label[i]-1);
            hi = std::min(hi,label[i]+1);
        }
        int total = 0;
        for (label[v] = lo; label[v] <= hi; ++label[v])
            total += count(k+1,used | (1 << v),odd | ((label[v]%2 != 0) << v));
        return total;
    }

    // Recognize the proposed minimizer up to isomorphism, without counting facets.
    bool target() const {
        if (deg[0] != 3 || deg[1] != 3 || deg[2] != 2 || deg[n-1] != 2)
            return false;
        std::array<int,3> length{};
        int k = 0;
        for (int u = 1; u < n; ++u) if ((adj[0] >> u)&1) {
            int prev = 0, cur = u, len = 1;
            while (cur > 1 && len <= n) {
                int next = 0;
                while (next == prev || !((adj[cur] >> next)&1)) ++next;
                prev = cur;
                cur = next;
                ++len;
            }
            if (cur != 1) return false;
            length[k++] = len;
        }
        std::sort(length.begin(),length.end());
        if (n == 4) return length == std::array<int,3>{1,2,2};
        return length[2]-length[0] <= 2 &&
               (length[2]-length[0])%2 == 0 && (length[1]-length[0])%2 == 0;
    }

    void visit() {
        if (!std::is_sorted(deg,deg+n,std::greater<int>()) || !bfs()) return;
        ++connected;
        int facets = count(1,1,0);
        if (facets < best) {
            best = facets;
            ties = 0;
            correct_type = true;
        }
        if (facets == best) {
            ++ties;
            correct_type &= target();
        }
    }

    // Every isomorphism class admits a labeling by nonincreasing degrees.
    // Rows before i are finished as soon as edge (i,j) is considered.
    void generate(int start, int left) {
        if (!left) { visit(); return; }
        for (int index = start; index+left <= int(edges.size()); ++index) {
            auto [i,j] = edges[index];
            if (i > 0) {
                int max_future = deg[i-1];
                for (int z = 1; z < i; ++z) if (deg[z-1] < deg[z]) return;
                if (max_future == 0) return;
                if (deg[i] >= max_future || deg[j] >= max_future) continue;
            }
            ++deg[i]; ++deg[j];
            adj[i] |= 1 << j; adj[j] |= 1 << i;
            generate(index+1,left-1);
            adj[i] ^= 1 << j; adj[j] ^= 1 << i;
            --deg[i]; --deg[j];
        }
    }
};
}

int main() {
    constexpr int expected[] = {0,0,0,0,12,10,18,32,56,104};
    std::cout << "n degree_ordered_connected minimum degree_ordered_minimizers\n";
    for (int n = 4; n <= cap; ++n) {
        Search s(n);
        s.generate(0,n+1);
        if (!s.correct_type || s.best != expected[n])
            throw std::runtime_error("unexpected minimum or minimizer");
        std::cout << n << ' ' << s.connected << ' ' << s.best << ' ' << s.ties << std::endl;
    }
}
