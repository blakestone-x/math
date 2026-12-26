// g++ -O3 -std=c++17 audit_trees.cpp -o audit_trees
// python3 -c 'import networkx as nx
// for n in range(4,14):
//     for t in nx.nonisomorphic_trees(n):
//         print(n, *(k for e in t.edges for k in e))' | ./audit_trees
// Counts graph shapes only. The independent score oracle follows
// Fairfax-Ball, arXiv:2609.31811v2, Theorem 3.3.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
constexpr int limit = 18;
int n, nbr[limit], dista[limit][limit];
int parent_index[limit][limit], reverse_order[limit][limit];
long long count_candidates;
int degree(int v) { return __builtin_popcount(nbr[v]); }
void prepare(int r) {
  int k = 0, *order = reverse_order[r], *parent = parent_index[r];
  order[k++] = r;
  dista[r][r] = 0;
  parent[r] = r;
  for (int i = 0; i < k; i++) {
    int v = order[i];
    for (int b = nbr[v] & ~(1 << parent[v]); b; b &= b - 1) {
      int j = __builtin_ctz(b);
      order[k++] = j;
      parent[j] = v;
      dista[r][j] = dista[r][v] + 1;
    }
  }
  assert(k == n);
  reverse(order, order + k);
}
int score(int r, int pile, int amount, int mask) {
  int a[limit];
  for (int i = 0; i < n; i++)
    a[i] = (mask >> i) & 1;
  a[pile] = amount;
  int active = mask | (1 << pile);
  for (int j = 0; j < n - 1; j++) {
    int v = reverse_order[r][j], p = parent_index[r][v];
    if ((active >> v) & 1) {
      int x = a[v];
      a[p] += x <= 1 ? 2 * x - 3 : (x - 3 * (x & 1)) / 2;
      active |= 1 << p;
    }
  }
  return a[r];
}
bool passes(int size) {
  if (size <= n)
    return false;
  for (int pile = 0; pile < n; pile++) {
    int rest = ((1 << n) - 1) ^ (1 << pile);
    for (int mask = rest; mask; mask = (mask - 1) & rest) {
      count_candidates++;
      int amount = size - __builtin_popcount(mask);
      if (score(pile, pile, amount, mask) > 0)
        continue;
      int r = 0;
      while (r < n && score(r, pile, amount, mask) <= 0)
        r++;
      if (r == n)
        return false;
    }
  }
  return true;
}
int main() {
  long long cases[limit + 1][3] = {};
  while (cin >> n) {
    assert(4 <= n && n <= limit);
    fill(nbr, nbr + n, 0);
    for (int i = 1; i < n; i++) {
      int a, b;
      cin >> a >> b;
      nbr[a] |= 1 << b;
      nbr[b] |= 1 << a;
    }
    int M = 0, diam = 0, N[limit] = {}, e[limit] = {};
    for (int r = 0; r < n; r++) {
      prepare(r);
      for (int v = 0; v < n; v++) {
        N[r] += degree(v) == 1 ? 1 : degree(v) << dista[r][v];
        e[r] = max(e[r], dista[r][v]);
      }
      M = max(M, N[r]);
      diam = max(diam, e[r]);
    }
    if (diam < 3)
      continue;
    bool first = true, second = true;
    for (int r = 0; r < n; r++)
      if (degree(r) == 1) {
        if (N[r] == M - 2)
          first = false;
        if (N[r] == M - 4)
          second = false;
        if (N[r] != M)
          continue;
        if (e[r] < 4)
          second = false;
        for (int v = 0; v < n; v++)
          if (degree(v) == 1 && dista[r][v] == 3)
            if (degree(parent_index[r][v]) >= 3)
              second = false;
      }
    second &= first;
    for (int gap = 0; gap <= 8; gap++) {
      bool prediction = (gap == 2 && first) || (gap == 5 && second);
      if (passes(M - gap) != prediction) {
        cerr << "Mismatch at n=" << n << ", offset " << gap << endl;
        return 1;
      }
    }
    cases[n][first + second]++;
  }
  cout << "order, gap 0, gap 3, gap 6\n";
  for (int i = 4; i <= limit; i++)
    if (cases[i][0] + cases[i][1] + cases[i][2])
      cout << i << " " << cases[i][0] << " " << cases[i][1] << " "
           << cases[i][2] << "\n";
  cout << "nontrivial configurations inspected: " << count_candidates << "\n";
}
