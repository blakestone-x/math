// Use the verification routines extracted by review.sh.
#include "proof_core.hpp"

int main() {
    int h, rejected=0;
    Row a;
    while(cin >> h) {
        for(auto &x : a) check(bool(cin >> x));
        if(h!=5 && h!=94 && h!=95) continue;
        Proof correct{a,h,6};
        check(!correct.smaller(1));
        check(a[6] < correct.missed && correct.missed < a[7]);
        check(!hit(a,6,correct.missed,h,h-1));
        check(hit(a,6,2*correct.missed,h,h-2));
        for (int t : {-1,1}) {
            Row changed=a;
            changed[7]+=t;
            Proof fake{changed,h,6};
            try { fake.verify(); }
            catch(const runtime_error&) {
                cout << "Rejected order " << h << ", eighth term " << changed[7] << '\n';
                ++rejected;
                continue;
            }
            return 1;
        }
    }
    check(rejected==6);
}
