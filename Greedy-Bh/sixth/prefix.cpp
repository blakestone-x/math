// Exact direct computation of each term through gamma_6 for 1 <= h <= 33.
// g++ -std=c++17 -O3 prefix.cpp -o prefix && ./prefix
#include <algorithm>
#include <iostream>
#include <vector>

int next(const std::vector<int>& a, int h) {
    const int top = h * a.back();
    // room[s] records the largest remaining negative budget for a
    // representation of s with at most h positive copies.
    std::vector<unsigned char> room(top + 1);
    auto visit = [&](auto& self, int j, int s, int pos, int neg) -> void {
        if (j < 0) {
            if (s > a.back() && neg > room[s]) room[s] = neg;
            return;
        }
        for (int d=1-neg; d<=pos; ++d) {
            self(self, j-1, s+d*a[j], pos-std::max(d,0), neg+std::min(d,0));
        }
    };
    visit(visit, int(a.size())-1, 0, h, h);
    for (int x=a.back()+1; ; ++x) {
        int m=1;
        while (m*x<=top && room[m*x]<m) ++m;
        if (m*x>top) return x;
    }
}

int main() {
    for (int h=1;h<=33;++h) {
        std::vector<int> a{1};
        while (a.size()<6) a.push_back(next(a,h));
        std::cout << h;
        for (int w:a) std::cout << ' ' << w;
        std::cout << std::endl;
    }
}
