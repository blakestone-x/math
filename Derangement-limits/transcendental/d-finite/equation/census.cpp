// C++17. Read the earlier unrestricted five-letter transfer with no vertical
// fixes. Count decorated paths directly, independently of the residues.
// The only shared input is the earlier 59-state deterministic automaton.
#include <array>
#include <cassert>
#include <iostream>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;

using Count = unsigned __int128;
constexpr int limit = 50;
constexpr int base = 2 * limit + 1;
constexpr int offset = limit * (1 + base + base * base);
constexpr int states = 59;
int step[states][5], accept[states];
Count counts[limit + 1][2];

void add(Count &a, Count b) {
    a += b;
    assert(a >= b);
}
string decimal(Count n) {
    if (n < 10) return string(1, '0' + int(n));
    return decimal(n / 10) + char('0' + int(n % 10));
}

// For mark m compute #earlier positions minus #lower values. Columns
// increase left to right, rows bottom to top. A same-row point is lower
// precisely when it follows the marked point in word order.
int contribution(int a, int m, bool before) {
    const int col[] = {0,2,1,1,1}, row[] = {1,1,1,0,2};
    bool left = col[a] < col[m] || (col[a] == col[m] && before);
    bool lower = row[a] < row[m] || (row[a] == row[m] && !before);
    return int(left) - int(lower);
}

void run(int mask) {
    vector<int> marks;
    for (int a : {1,2,0}) if (mask & (1 << a)) marks.push_back(a);
    const int s = int(marks.size()), size = states * (s + 1);
    struct Edge { int dest, shift; };
    vector<vector<Edge>> edges(size);
    for (int phase = 0; phase <= s; ++phase)
        for (int i = 0; i < states; ++i)
            for (int a = 0; a < 5; ++a) if (step[i][a] >= 0) {
                for (int mark = 0; mark <= int(phase < s && marks[phase] == a); ++mark) {
                    int shift = 0;
                    for (int j = s - 1; j >= 0; --j) {
                        shift *= base;
                        if (!(mark && phase == j))
                            shift += contribution(a,marks[j],phase <= j);
                    }
                    edges[phase*states+i].push_back({(phase+mark)*states+step[i][a],shift});
                }
            }
    vector<unordered_map<int,Count>> pop(size);
    pop[0][offset] = 1;
    for (int n = 0; n <= limit; ++n) {
        for (int i = 0; i < states; ++i) if (accept[i]) {
            auto &d = pop[s*states+i];
            auto it = d.find(offset);
            if (it != d.end()) add(counts[n][s % 2],it->second);
        }
        if (n == limit) break;
        vector<unordered_map<int,Count>> next(size);
        for (int i = 0; i < size; ++i) for (auto [key,v] : pop[i]) {
            for (auto [dest,delta] : edges[i]) {
                int code = key + delta;
                bool viable = true;
                if (2*(n+1) > limit) {
                    int t = code;
                    for (int j = 0; j < s; ++j, t /= base)
                        if (abs(t % base - limit) > limit - n - 1) viable = false;
                }
                if (viable) add(next[dest][code],v);
            }
        }
        pop.swap(next);
    }
}

int main() {
    string line;
    while (getline(cin,line) && line != "no vertical fixes") {}
    getline(cin,line);
    assert(line == "state final L R C B T");
    for (int i = 0; i < states; ++i) {
        int j;
        cin >> j >> accept[i];
        assert(cin && j == i);
        for (int &t : step[i]) {
            cin >> t;
            assert(cin && t >= -1 && t < states);
        }
    }
    for (int mask = 0; mask < 8; ++mask) run(mask);
    for (int n = 0; n <= limit; ++n) {
        assert(counts[n][0] >= counts[n][1]);
        cout << n << ' ' << decimal(counts[n][0] - counts[n][1]) << '\n';
    }
}
