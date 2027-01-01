#include "../packet.hpp"

int main() {
    Tiny t;
    while (cin >> t.l >> t.h >> t.ml >> t.mh) {
        --t.ml;
        --t.mh;
        t.n = 9;
        for (I i = 0; i < 9; ++i) {
            cin >> t.r[i] >> t.w[i];
            t.f[i] = 0;
        }
        int n, status = 0;
        cin >> n;
        for (int j = 1; j <= n; ++j) {
            Step a;
            cin >> a.join >> a.s >> a.component >> a.closed;
            if (!status) {
                int z = t.test(a);
                status = z > 0 ? j : z;
            }
        }
        cout << status;
        for (I i = 0; i < 9; ++i) cout << ' ' << t.r[i] << ' ' << t.w[i];
        for (auto f : t.f) cout << ' ' << f;
        cout << '\n';
    }
}
