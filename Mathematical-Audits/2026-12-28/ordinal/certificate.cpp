// Independent integer-only, compile-time replay for the two bisection examples.
// c++ -std=c++20 -fsyntax-only certificate.cpp
// Mass units 2^-19. All 20 midpoint probes are exact in units 1/(1000*2^20).
// This file contains no floating point and does not call the Python routines.
using I = long long;
constexpr I unit = 1LL << 19;
constexpr I top = 1000LL << 20;
struct Row { I a, b, c; };
constexpr Row table[] = {
    {94282,110518,114688}, {79975,108589,147160}, {72821,87129,204388},
    {69244,76398,233004}, {67456,71032,247312}, {66562,68350,254464},
    {66115,67009,258040}, {65891,66339,259828}, {65779,66003,260724},
    {65723,65835,261172}
};
constexpr bool radial() {
    for (auto [a,b,c] : table)
        if (!(a>0 && a<b && b<c && 2*a+2*b+c==unit)) return false;
    return true;
}
static_assert(radial());
static_assert(2*998*1000000LL > top && 998*1000000LL <= top);

// Exhaustively minimize width among anchored intervals, preferring earliest
// right endpoint. The five entries use one-based paper label 1 at index zero.
constexpr bool hit(Row row, I threshold) {
    I mass[] = {row.a,row.b,row.c,row.b,row.a};
    for (int width=0; width<5; ++width)
        for (int right=2; right<5; ++right) {
            int left=right-width;
            if (left<0 || left>2) continue;
            I sum=0;
            for (int i=left;i<=right;++i) sum+=mass[i];
            if (sum*2000 >= threshold) return left==0;
        }
    throw "no feasible interval";
}

constexpr int mask(I threshold, int m) {
    int set=0;
    for (int i=0;i<m;++i) if (hit(table[i],threshold)) set |= 1<<i;
    return set;
}
constexpr int bits(int s) { return s ? (s&1)+bits(s>>1) : 0; }

// For h copies each, holding out one copy of type j, the probe passes
// iff all nine other types hit. In the iid case all represented types must hit.
constexpr int output(int required, int m) {
    I low=top/1000, high=top-low;
    for (int step=0;step<20;++step) {
        if ((low+high)%2) throw "nonintegral midpoint";
        I mid=(low+high)/2;
        if ((mask(mid,m)&required)==required) high=mid;
        else low=mid;
    }
    return mask(high,m);
}
constexpr bool all_miss() {
    for (int i=0;i<10;++i) {
        int needed=1023^(1<<i);
        if (output(needed,10)!=needed) return false;
    }
    return true;
}
static_assert(all_miss());

// Count sequences by adjoining one final draw. Avoid inclusion-exclusion.
constexpr I iid_hits() {
    I ways[64]={1};
    for (int step=0;step<9;++step) {
        I next[64]={};
        for (int s=0;s<64;++s) for (int i=0;i<6;++i)
            next[s|(1<<i)]+=ways[s];
        for (int s=0;s<64;++s) ways[s]=next[s];
    }
    I count=0, total=0;
    for (int s=1;s<64;++s) {
        total+=6*ways[s];
        count+=ways[s]*bits(output(s,6));
    }
    if (total!=60466176) throw "unexpected denominator";
    return count;
}
static_assert(iid_hits()==52271870);
static_assert(10LL*52271870 < 9LL*60466176);
