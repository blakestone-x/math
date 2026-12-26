// C++17. Standard input is headerless graph6 with 2..8 vertices.
// Examine both goals on connected graphs, clearing only on nonbipartite ones.
// A state has up to eight byte-sized counts. Levels past 255 cause an error.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Key = uint64_t;
Key unit(int i) { return Key(1) << (8 * i); }
int at(Key c, int i) { return (c >> (8 * i)) & 255; }
int main() {
  string line;
  int nt[2] = {0, 0}, nf[2] = {0, 0}, ng[2] = {0, 0};
  int hist[2][8] = {};
  while (cin >> line) {
    int n = line[0] - 63;
    if (n < 2 || n > 8 || int(line.size()) != 1 + (n * (n - 1) / 2 + 5) / 6 ||
        any_of(line.begin(), line.end(),
               [](unsigned char c) { return c < 63 || c > 126; })) {
      cerr << "Invalid input " << line << endl;
      return 2;
    }
    vector<vector<int>> adj(n);
    int h = 0;
    for (int j = 0; j < n; ++j)
      for (int i = 0; i < j; ++i, ++h)
        if (((line[1 + h / 6] - 63) >> (5 - h % 6)) & 1)
          adj[i].push_back(j), adj[j].push_back(i);
    vector<int> color(n, -1), q{0};
    color[0] = 0;
    bool bip = true;
    for (size_t k = 0; k < q.size(); k++) {
      int i = q[k];
      for (int j : adj[i]) {
        if (color[j] < 0)
          color[j] = color[i] ^ 1, q.push_back(j);
        if (color[i] == color[j])
          bip = false;
      }
    }
    if (q.size() != (size_t)n)
      continue;
    for (int clear = 0; clear <= !bip; ++clear) {
      ++nt[clear];
      unordered_set<Key> prev;
      int last = 0, first = 0;

      for (int t = 2;; t++) {
        if (t >= 256) {
          cerr << "overflow guard " << line << endl;
          return 1;
        }
        unordered_set<Key> cur;
        // All terminal configurations of size at least two are bad.
        if (t <= n)
          for (int mask = 0; mask < (1 << n); mask++)
            if (__builtin_popcount(mask) == t) {
              Key c = 0;
              for (int i = 0; i < n; i++)
                if (mask >> i & 1)
                  c += unit(i);
              cur.insert(c);
            }

        bool has = t <= n;
        // Every other failure has a canonical child in the preceding bad layer.
        // Invert the move from the first large pile i to its first neighbor j.
        for (Key d : prev) {
          for (int i = 0; i < n; i++) {
            int j = adj[i].front();
            if (!at(d, j))
              continue;
            Key c = d - unit(j) + 2 * unit(i);
            // For stacking, a supported singleton vertex is already a success.
            if (!clear && at(c, i) == t)
              continue;
            // Test every other move, discarding noncanonical parent proposals.
            bool bad = true;
            int big = 0;
            for (int u = 0; u < n && bad; u++) {
              if (at(c, u) < 2)
                continue;
              if (u < i) {
                bad = false;
                break;
              }
              ++big;
              for (int v : adj[u])
                if (!(u == i && v == j) &&
                    !prev.count(c - 2 * unit(u) + unit(v))) {
                  bad = false;
                  break;
                }
            }
            if (bad) {
              if (big <= 1)
                has = true;
              cur.insert(c);
            }
          }
        }
        if (has)
          last = t;
        else if (!first)
          first = t;
        if (cur.empty()) {
          if (first < t)
            ++nf[clear];
          if (last + 1 < t)
            ++ng[clear];
          ++hist[clear][min(7, t - first)];
          cout << line << " " << clear << " " << first << " " << last + 1 << " "
               << t << "\n";
          break;
        }
        prev.swap(cur);
      }
    }
  }
  for (int i = 0; i < 2; i++) {
    cerr << (i ? "clearing" : "stacking") << " tested " << nt[i] << " A<T "
         << nf[i] << " B<T " << ng[i];
    for (int j = 0; j < 8; ++j)
      if (hist[i][j])
        cerr << " gap_" << (j == 7 ? "7+" : to_string(j)) << "=" << hist[i][j];
    cerr << endl;
  }
}
