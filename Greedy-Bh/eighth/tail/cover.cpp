// Prove the box dichotomy in proof.tex for every h >= 15000.
// C++17. Read the exact output models.txt from derive.py on standard input.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using Z = long long;
using Vec = array<Z,6>;
using Matrix = array<Vec,6>;  // column first
constexpr Z K=15000, F=32, D=600*F*K;

void check(bool ok) { if(!ok) throw runtime_error("failed cover certificate"); }
Z read(Z lo,Z hi) {
    Z x;
    check(bool(cin>>x) && lo<=x && x<=hi);
    return x;
}
struct Error { Z q; Matrix e; };
struct Contact { Z m,s; Vec z; };
struct Rule {
    Vec lower{},upper{};  // shift bounds after scaling by D/h
    Z m,p,n,s;            // m, remaining budgets, active sign (0 for ordinary rules)
    array<bool,6> positive{};
};

struct Model {
    Z label,T;
    Vec point,hi;
    Matrix A;
    vector<Error> errors;
    vector<Rule> active,ordinary;
    Z nodes=0,local=0,covered=0;

    // Upper bound the top cost by m q* - z[5], charging zero negative cost.
    // Use the componentwise hull of all errors and zero, for h >= K.
    Rule rule(Z m,Vec z,Z s) const {
        check(z[5]<=m);
        Rule r{};
        r.m=m;
        r.s=s;
        Z extra=0;
        for(const auto &err:errors) {
            extra=max(extra,m*err.q-600*z[5]);
            for(int j=0;j<6;j++) {
                Z x=0;
                for(int i=0;i<6;i++) x+=z[i]*err.e[i][j];
                r.lower[j]=min(r.lower[j],x);
                r.upper[j]=max(r.upper[j],x);
            }
        }
        for(int j=0;j<6;j++) {
            Z x=0;
            for(int i=0;i<6;i++) x+=z[i]*A[i][j];
            if(s) check(x+m*point[j]!=0);
            r.positive[j]=(x+m*point[j]>0);
            r.lower[j]=F*(K*x+r.lower[j]);
            r.upper[j]=F*(K*x+r.upper[j]);
        }
        r.p=D-F*(K*m*T+extra);
        r.n=D-600*F*m;
        return r;
    }

    // Heuristic list of ordinary shifts. Only successful covers are used.
    // v denotes F*A*z for the columns already processed.
    void shifts(Vec v,Vec z,Z m,int i,Z p,Z n) {
        if(i<0) {
            if(z[5]<=m) ordinary.push_back(rule(m,z,0));
            return;
        }
        Z step=F*A[i][i];
        Z start=max(-100LL,-((v[i]+m*hi[i]+n)/step)-1);
        for(Z k=start;k<=100 && k*step+v[i]<=p;k++) {
            Z a=v[i]+k*step,b=a+m*hi[i];
            if(b < -n) continue;
            Vec w=v;
            for(int j=0;j<=i;j++) w[j]+=F*k*A[i][j];
            z[i]=k;
            shifts(w,z,m,i-1,p-max(0LL,a),n-max(0LL,-b));
        }
    }

    // Every contact has the prescribed signs and its OTHER budget fits.
    // A survivor must therefore violate all of the active budgets.
    bool local_box(Vec lo,Vec up) const {
        for(const auto &r:active) {
            Z p=0,n=0;
            for(int j=0;j<6;j++) {
                Z x=lo[j]*r.m*K+r.lower[j], y=up[j]*r.m*K+r.upper[j];
                if(r.positive[j] ? x<=0 : y>=0) return false;
                p+=max(y,0LL);
                n+=max(-x,0LL);
            }
            if(r.s>0 ? n>r.n : p>r.p) return false;
        }
        return true;
    }

    void visit(Vec lo,Vec up,const vector<Rule>& rules) {
        nodes++;
        vector<Rule> keep;
        for(const auto &r:rules) {
            Z pl=0,nl=0,pu=0,nu=0;
            for(int j=0;j<6;j++) {
                Z x=lo[j]*r.m*K+r.lower[j], y=up[j]*r.m*K+r.upper[j];
                pl+=max(x,0LL); nl+=max(-y,0LL);
                pu+=max(y,0LL); nu+=max(-x,0LL);
            }
            if(pu<=r.p && nu<=r.n) { covered++; return; }
            if(pl<=r.p && nl<=r.n) keep.push_back(r);
        }
        if(local_box(lo,up)) { local++; return; }
        int i=0;
        for(int j=1;j<6;j++) if(up[j]-lo[j]>up[i]-lo[i]) i=j;
        check(up[i]-lo[i]>1);   // never accept an unresolved box
        Vec a=lo,b=up;
        a[i]=b[i]=(lo[i]+up[i])/2;
        visit(lo,b,keep);
        visit(a,up,keep);
    }

    void run() {
        label=read(0,29);
        T=read(1,600);
        for(Z &x:point) x=read(0,600);
        for(int i=0;i<6;i++) {
            for(Z &x:A[i]) x=read(-600,600);
            check(A[i][i]>0);
            hi[i]=F*A[i][i];
        }
        vector<Contact> contacts(read(7,8));
        for(auto &c:contacts) {
            c.m=read(1,2);
            c.s=read(-1,1);
            check(c.s!=0);
            for(Z &x:c.z) x=read(-100,100);
        }
        errors.resize(read(1,600));
        for(auto &err:errors) {
            err.q=read(-30000,30000);
            for(int i=0;i<6;i++) {
                for(Z &x:err.e[i]) x=read(-30000,30000);
                Z correction=(max(err.e[i][i],0LL)*F+K-1)/K;
                hi[i]=max(hi[i],F*A[i][i]+correction);
            }
        }
        for(const auto &c:contacts) active.push_back(rule(c.m,c.z,c.s));
        for(Z m=1;m<=2;m++) shifts({},{},m,5,F*(600-m*T),F*600);
        visit({},hi,ordinary);
        check(nodes==2*(covered+local)-1);
        cout<<label<<" "<<ordinary.size()<<" "<<nodes<<" "<<covered<<" "<<local<<"\n";
    }
};

int main() {
    cout<<"model shifts boxes collision_leaves local_leaves\n";
    for(int i=0;i<5;i++) Model{}.run();
    cin>>ws;
    check(cin.eof());
}
