// Independent ninth-column generation with balanced digits.
// Adapted from ../eighth/verify.cpp. Supply the first eight columns only.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>

using namespace std;
using Z = int64_t;
using Row = array<Z,9>;
using Digits = array<int,8>;
struct Shift { int m; Digits v{}; };
void check(bool ok) { if (!ok) throw runtime_error("certificate failed"); }

// Existence of a signed sum with the two indicated budgets.
// All attainable coefficients are included by rounding the limits outward.
bool hit(const Row& w, int i, Z target, int plus, int minus) {
    if (target < -minus*w[i] || target > plus*w[i]) return false;
    if (i==0) return true;
    for (int a=max(-minus,int((target-plus*w[i-1])/w[i])-1); a<=min(plus,int((target+minus*w[i-1])/w[i])+1); ++a)
        if (hit(w, i-1, target-a*w[i], plus-max(0,a), minus-max(0,-a)))
            return true;
    return false;
}

struct Proof {
    const Row& w;
    int h, s; // w[0],...,w[s] have already been verified
    Z visits=0;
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
            int d=int(k);
            r.v[i]=d;
            shifts(i-1,r,p-max(0,d+m*lo[i]),n-max(0,-d-m*hi[i]),left-d*w[i],out);
        }
    }

    Z best, points=0;
    int mult=0;
    vector<Shift> stack[85];
    void cover(Digits a, Digits b, int depth) {
        check(depth<84);
        b[s]=min(b[s],nearest(best-1,w[s]));
        if(a[s]>b[s])return;
        auto& rules=stack[depth];
        ++visits;
        auto& next=stack[depth+1];next.clear();
        for (const auto& r:rules) {
            int P=0,p=0,N=r.m,n=r.m;
            for (int i=0; i<=s; ++i) {
                int x=r.m*a[i]+r.v[i], y=r.m*b[i]+r.v[i];
                P+=max(0,y); p+=max(0,x);
                N+=max(0,-x); n+=max(0,-y);
            }
            if (P<=h && N<=h) return;
            // Discarding a shift is only a speed heuristic.
            if (p + max(0,(b[s]-a[s]-3)*r.m)<=h && n<=h) next.push_back(r);
        }
        Z x=value(a);
        if (x>=best || value(b)<=w[s]) return;
        int j=0;
        // Split lower coordinates before the leading coordinate.
        for (int i=1; i<s; ++i)
            if (b[i]-a[i]>b[j]-a[j]) j=i;
        if (b[j]==a[j]) j=s;
        if (a[j]==b[j]) {
            points++;
            for(int m=1;m*x<=h*w[s];m++) if(hit(w,s,m*x,h,h-m)){
                check(m<=2);
                mult=max(m,mult); return;
            }
            best=x;
            return;
        }
        int cut=a[j]+(b[j]-a[j])/2;
        auto c=b; c[j]=cut;
        cover(a,c,depth+1);
        a[j]=cut+1;
        cover(a,b,depth+1);
    }

    // Nearest integer to x/v, ties rounded toward positive infinity.
    static int nearest(Z x, Z v) {
        Z z=2*x+v;
        return int(z/(2*v) - (z%(2*v)<0));
    }

    void solve(){
        for(int i=0;i<s;++i){
            lo[i]=nearest(-w[i+1]/2,w[i]);
            hi[i]=nearest(w[i+1]/2,w[i]);
        }
        // Use a restricted search for shifts, then restore the full range.
        lo[s]=h*30/100-1;
        hi[s]=(h*40+99)/100+3;
        best=hi[s]*w[s];
        for(int m=1;m<=min(2,h);m++)shifts(s,Shift{m},h,h-m,0,stack[0]);
        lo[s]=1;cover(lo,hi,0);
        check(best<hi[s]*w[s]);
        cout<<h<<" "<<best<<" "<<visits<<" "<<points<<" "<<mult<<endl;
    }
};
int main(){
    int h;
    while(cin>>h){
        Row w{};
        check(h>=1 && h<=112);
        for(int j=0;j<8;j++) {
            check(bool(cin>>w[j]) && w[j]>0 && w[j]<=6100000000000LL);
            if(j)check(w[j-1]<w[j] && w[j]<=h*w[j-1]+1);
        }
        check(w[0]==1);
        Proof p{w,h,7};p.solve();
    }
}
