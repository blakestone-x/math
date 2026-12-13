// Independent check of terms.txt using balanced digits and zero identities.
// Compile with g++ -O3 -std=c++17 verify.cpp -o /tmp/verify-eight
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>

using namespace std;
using Z = int64_t;
using Row = array<Z,8>;
using Digits = array<int,7>;
struct Shift { int m; Digits v{}; };
void check(bool ok) { if (!ok) throw runtime_error("certificate failed"); }

// Existence of a signed sum with the two indicated budgets.
// Full coefficient ranges are used in this step.
bool hit(const Row& w, int i, Z target, int plus, int minus) {
    if (target < -minus*w[i] || target > plus*w[i]) return false;
    if (i==0) return true;
    for (int a=-minus; a<=plus; ++a)
        if (hit(w, i-1, target-a*w[i], plus-max(0,a), minus-max(0,-a)))
            return true;
    return false;
}

struct Proof {
    const Row& w;
    int h, s; // w[0],...,w[s] have already been verified
    Z visits=0, missed=0;
    Digits lo{}, hi{};

    Z value(const Digits& x) const {
        Z v=0;
        for (int i=0; i<=s; ++i) v+=x[i]*w[i];
        return v;
    }

    // Find useful shifts satisfying v.w = 0. Any sublist is sufficient.
    void shifts(int i, Shift r, int p, int n, Z left, vector<Shift>& out) const {
        int m=r.m;
        if (i==0) {
            if (left+m*lo[0]>p || left+m*hi[0]<-n) return;
            r.v[0]=int(left);
            check(value(r.v)==0);
            out.push_back(r);
            return;
        }
        // Restrict v[i] by the remaining lower contribution.
        Z a=-p*w[i-1], b=n*w[i-1];
        for (int j=0; j<i; ++j) {
            a+=m*lo[j]*w[j];
            b+=m*hi[j]*w[j];
        }
        Z l=max<Z>(-n-m*hi[i], (left+a)/w[i]-1);
        Z u=min<Z>( p-m*lo[i], (left+b)/w[i]+1);
        for (Z k=l; k<=u; ++k) {
            int d=int(k); // in [-287,287] by the two budget bounds
            r.v[i]=d;
            shifts(i-1,r,p-max(0,d+m*lo[i]),n-max(0,-d-m*hi[i]),left-d*w[i],out);
        }
    }

    bool cover(Digits a, Digits b, const vector<Shift>& rules) {
        ++visits;
        vector<Shift> next;
        for (const auto& r:rules) {
            int P=0,p=0,N=r.m,n=r.m;
            for (int i=0; i<=s; ++i) {
                int x=r.m*a[i]+r.v[i], y=r.m*b[i]+r.v[i];
                P+=max(0,y); p+=max(0,x);
                N+=max(0,-x); n+=max(0,-y);
            }
            if (P<=h && N<=h) return true;
            if (p<=h && n<=h) next.push_back(r);
        }
        Z x=value(a);
        if (x>=w[s+1] || value(b)<=w[s]) return true;
        int j=0;
        // Split lower coordinates before the leading coordinate.
        for (int i=1; i<s; ++i)
            if (b[i]-a[i]>b[j]-a[j]) j=i;
        if (b[j]==a[j]) j=s;
        if (a[j]==b[j]) {
            missed=x;
            return false;
        }
        int cut=a[j]+(b[j]-a[j])/2;
        auto c=b; c[j]=cut;
        if (!cover(a,c,next)) return false;
        a[j]=cut+1;
        return cover(a,b,next);
    }

    // Nearest integer to x/v, ties rounded toward positive infinity.
    static int nearest(Z x, Z v) {
        Z z=2*x+v;
        return int(z/(2*v) - (z%(2*v)<0));
    }

    bool smaller(int limit) {
        Z y=w[s+1];
        if (y==w[s]+1) return true;
        Digits last{};
        Z rem=y-1;
        for (int i=s; i>=0; --i) {
            last[i]=nearest(rem,w[i]);
            rem-=last[i]*w[i];
            if (i<s) {
                lo[i]=nearest(-w[i+1]/2,w[i]);
                hi[i]=nearest(w[i+1]/2,w[i]);
            }
        }
        check(rem==0);
        lo[s]=1;
        for (int i=s; i>=0; --i) {
            hi[i]=last[i]-(i!=0);
            if (lo[i]<=hi[i]) {
                vector<Shift> pool;
                for (int m=1; m<=min(h,limit); ++m)
                    shifts(s,Shift{m},h,h-m,0,pool);
                if (!cover(lo,hi,pool)) return false;
            }
            lo[i]=hi[i]=last[i];
        }
        return true;
    }

    void verify() {
        Z y=w[s+1];
        check(w[s]<y && y<=h*w[s]+1);
        for (int m=1; m<=h && m*y<=h*w[s]; ++m)
            check(!hit(w,s,m*y,h,h-m));

        // At index eight, determine whether one copy suffices.
        if (s==6) {
            if (smaller(1)) return;
            check(w[s]<missed && missed<y && h>=2);
            check(!hit(w,s,missed,h,h-1));
            check(hit(w,s,2*missed,h,h-2));
            cout<<"two "<<h<<" "<<missed<<'\n';
        }
        check(smaller(2));
    }
};

int main() {
    Row prior{}, w{};
    Z visits=0;
    for (int h=1; h<=95; ++h) {
        int id;
        check(bool(cin>>id) && h==id);
        for (Z& x:w) check(bool(cin>>x) && x>0 && x<=2000000000000LL);
        check(w[0]==1);
        for (int j=0; j<7; ++j) {
            Proof proof{w,h,j};
            proof.verify();
            visits+=proof.visits;
        }
        if (h>1) for (int j=1; j<8; ++j)
            check((h==95 && j==7) ? w[j]<prior[j] : w[j]>prior[j]);
        if (h>=94) cout<<"h="<<h<<" eighth="<<w[7]<<'\n';
        if (h==95) cout<<"drop="<<prior[7]-w[7]<<'\n';
        prior=w;
    }
    cin>>ws;
    check(cin.eof());
    cout<<"Checked orders 1..95 and all eight positive terms. Boxes "<<visits<<".\n";
}
