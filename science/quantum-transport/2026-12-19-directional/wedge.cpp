// Certify the weighted energy length seen by every positive-slope affine line.
// Input comes from rays.py. All geometric computations are on integer coordinates.
#include <algorithm>
#include <iostream>
#include <iterator>
#include <set>
#include <stdexcept>
#include <utility>
#include <vector>

using namespace std;
using i64 = long long;
using i128 = __int128_t;

constexpr i64 UNIT = 10000000000LL;
constexpr i64 SLOPE = 72LL << 37;
constexpr i64 TOP = 1024*SLOPE;
constexpr i64 SCALE = 10800000000LL;

struct Poly { i64 l, r, a, b, c, d, q; };
struct Point { i64 energy, x; };
vector<Poly> polys;
set<pair<i64, i64>> vertices;
set<i64> slopes{0, TOP};
i128 limit;
i64 leaves = 0;

void check(bool condition) {
    if (!condition) throw runtime_error("Invalid or unresolved geometric certificate");
}

// Intersect the current energy interval with slope*E > rhs.
// Round outward only after checking that the cut occurs inside the interval.
bool clip(i64 slope, i128 rhs, i64 &l, i64 &r) {
    if (slope == 0) return rhs < 0;
    if (slope > 0) {
        if (i128(slope)*r <= rhs) return false;
        if (i128(slope)*l <= rhs) l = static_cast<i64>(rhs/slope - (rhs < 0));
    } else {
        if (i128(slope)*l <= rhs) return false;
        if (i128(slope)*r <= rhs) r = static_cast<i64>(rhs/slope + (rhs < 0));
    }
    return true;
}

// Overcount a polygon by counting all energies where at least one line
// in the slope interval could enter it. Stop early when subdivision is needed.
bool certified(Point v, i64 low, i64 high) {
    i128 total = 0;
    for (const auto &p : polys) {
        bool right = p.l >= v.energy;
        i64 hi = right ? high : low, lo = right ? low : high;
        i64 l = p.l, r = p.r;
        if (!clip(hi-p.a, i128(hi)*v.energy+i128(SLOPE)*(p.b-v.x), l, r)) continue;
        if (!clip(p.c-lo, i128(SLOPE)*(v.x-p.d)-i128(lo)*v.energy, l, r)) continue;
        if (l < r) total += i128(r-l)*p.q;
        if (total > limit) return false;
    }
    return true;
}

void verify(Point v, i64 lo, i64 hi) {
    if (certified(v, lo, hi)) {
        ++leaves;
        return;
    }
    i64 mid = (lo+hi)/2;
    check(lo < mid && mid < hi);
    verify(v, lo, mid);
    verify(v, mid, hi);
}

int main() {
    ios_base::sync_with_stdio(false);
    i64 n, cap;
    check(bool(cin >> n >> cap));
    check(n > 0 && n < 10000 && UNIT <= cap && cap < 2*UNIT);
    limit = i128(cap)*SCALE;
    for (int i = 0; i < n; ++i) {
        Poly p{};
        check(bool(cin >> p.l >> p.r >> p.a >> p.b >> p.c >> p.d >> p.q));
        check(-30*SCALE <= p.l && p.l < p.r && p.r <= 30*SCALE);
        check(p.a > 0 && p.a <= SLOPE && p.c > 0 && p.c <= SLOPE);
        check(-5*SCALE <= p.b && p.b <= 5*SCALE && -5*SCALE <= p.d && p.d <= 5*SCALE);
        check(0 <= p.q && p.q <= UNIT);
        for (auto e : {p.l, p.r}) {
            for (auto [a,b] : {make_pair(p.a,p.b), make_pair(p.c,p.d)}) {
                i128 z = i128(a)*e + i128(b)*SLOPE;
                check(z % SLOPE == 0);
                vertices.emplace(e, z/SLOPE);
            }
        }
        slopes.insert(p.a);
        slopes.insert(p.c);
        polys.push_back(p);
    }
    for (auto [e,x] : vertices) {
        // No slab straddles a vertex energy, so the slope order never
        // switches within a slab.
        for (const auto &p : polys) check(e <= p.l || p.r <= e);
        for (auto i = next(slopes.begin()); i != slopes.end(); ++i)
            verify(Point{e,x}, *prev(i), *i);
    }
    cout << "PASS " << polys.size() << " polygons, " << vertices.size()
         << " vertices, " << leaves << " slope intervals, cap " << cap << "/" << UNIT << "\n";
}
