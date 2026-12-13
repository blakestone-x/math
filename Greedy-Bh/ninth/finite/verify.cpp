// Verify ninth-term upper and lower bounds, or regenerate from a provisional
// cap. Adapts ../../eighth/cutoff/bridge.cpp. See proof.tex for the new
// coordinate contractions, their integer rounding, and the proof invariant.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using namespace std;
using Z=__int128_t;
using V=array<int,7>;
using Matrix=array<V,7>;
constexpr int G=38400;
void check(bool ok){if(!ok) throw runtime_error("certificate failed");}
int read(int a,int b){int x;check(bool(cin>>x)&&a<=x&&x<=b);return x;}
Z large(){
    string s;check(bool(cin>>s) && s.size()<=33);
    Z x=0;
    for(char c:s){check('0'<=c&&c<='9');x=10*x+(c-'0');}
    return x;
}
string str(Z x){return x<10?string(1,char('0'+x)):str(x/10)+char('0'+x%10);}
int down(int x,int h){long long a=1LL*x*G;return int(a/h-(a%h<0));}
int up(int x,int h){return -down(-x,h);}
int longest(const V& a,const V& b){
    int i=0;
    for(int j=1;j<7;++j)if(b[j]-a[j]>b[i]-a[i])i=j;
    return i;
}
V product(const Matrix& B,const V& z){
    V v{};
    for(int i=0;i<7;++i)for(int j=0;j<7;++j)v[j]+=B[i][j]*z[i];
    return v;
}
struct Rule {V v; int m, top;};
struct Box {V l,u; vector<int> ids;};
bool search_mode=false;

struct Row {
    int h;
    Z w[8], y, best;
    Matrix B;
    V hi;
    long long nodes=0,fallback=0;
    int limit;
    // Exhaustive signed recursion. Intervals include rounded endpoints.
    bool hit(int i,Z x,int p,int n)const{
        if(x>p*w[i]||x< -n*w[i])return false;
        if(i==0)return true;
        int a=max(-n,int((x-p*w[i-1])/w[i])-1);
        int b=min(p,int((x+n*w[i-1])/w[i])+1);
        for(int k=a;k<=b;++k)
            if(hit(i-1,x-k*w[i],p-max(k,0),n-max(-k,0)))return true;
        return false;
    }
    bool allowed(Z x)const{
        for(int m=1;m*x<=h*w[7];++m)if(hit(7,m*x,h,h-m)){
            check(search_mode||m<=limit);
            return false;
        }
        return true;
    }
    Z value(const V& a)const{
        Z t=0;
        for(int j=0;j<7;++j)t+=a[j]*w[j];
        return t;
    }
    void load(int cap){
        limit=cap;
        h=read(113,23323);
        for(Z& t:w){t=large();check(t>0);}
        check(w[0]==1);
        y=large();
        check(y>w[7]&&y+10*w[7]<=h*w[7]);
        for(int i=0;i<7;++i){
            check(w[i+1]>w[i]&&w[i+1]<=(h+1)*w[i]);
            hi[i]=int((w[i+1]-1)/w[i]);
            for(int& x:B[i])x=read(-h-1,h+1);
            check(value(B[i])==(i==6?w[7]:0));
        }
        best=search_mode&&!allowed(y)?y+10*w[7]:y;
    }
    int qmax()const{return int((best-1)/w[7]);}

    vector<Rule> stack[150];
    // Inspect all bottom digits a..b and top digits 1..q before best.
    // One budget may hold everywhere while the other fails in a corner.
    // Then every surviving coordinate lies within the budget overrun
    // (minus one for integral costs), divided by the multiplicity.
    void visit(V a,V b,int q,int depth){
        check(depth<149);
        ++nodes;
        auto& pool=stack[depth];
        auto& keep=stack[depth+1];keep.clear();
        for(const auto& r:pool){
            int p=r.m*q+r.top,n=r.m,P=p,N=n;
            for(int j=0;j<7;++j){
                int x=r.m*a[j]+r.v[j], z=r.m*b[j]+r.v[j];
                p+=max(0,x);P+=max(0,z);n+=max(0,-z);N+=max(0,-x);
            }
            if(P<=h&&N<=h)return;
            if(n>h)continue;
            if(P<=h){
                int t=N-h-1;
                for(int j=0;j<7;++j)if(-r.v[j]-r.m*a[j]>t){
                    b[j]=min(b[j],a[j]+t/r.m);
                }
            }else if(N<=h){
                int t=P-h-1;
                for(int j=0;j<7;++j)if(r.v[j]+r.m*b[j]>t){
                    a[j]=max(a[j],b[j]-t/r.m);
                }
            }
            if(p<=h+4)keep.push_back(r);
        }
        int i=longest(a,b);
        if(a[i]==b[i]){
            Z t=value(a);
            if(t+w[7]>=best)return;
            q=min(q,int((best-1-t)/w[7]));
            for(;q>=1;--q){
                Z x=t+q*w[7];
                if(x<=w[7])break;
                for(const auto& r:pool){
                    int p=r.m*q+r.top,n=r.m;
                    for(int j=0;j<7;++j){
                        int u=r.m*a[j]+r.v[j];
                        p+=max(0,u);n+=max(0,-u);
                    }
                    if(p<=h&&n<=h)return;
                }
                ++fallback;
                if(allowed(x))best=x;
            }
            return;
        }
        if(depth%8==0){
            Z t=value(a);
            if(t+w[7]>=best)return;
            q=min(q,int((best-1-t)/w[7]));
        }
        V l=a,u=b;
        u[i]=(a[i]+b[i])/2;l[i]=u[i]+1;
        visit(a,u,q,depth+1);
        visit(l,b,q,depth+1);
    }
    void solve(const vector<Box>& boxes,const vector<Rule>& shifts){
        // Only generation can require a retry with a larger cap.
        for(int pad=1;pad<=10;++pad){
            if(best>y) best=y+pad*w[7];
            for(const auto& box:boxes){
                V a,b;
                bool nonempty=true;
                for(int i=0;i<7;++i){
                    a[i]=(box.l[i]*h+G-1)/G;
                    b[i]=min(hi[i],box.u[i]*h/G);
                    if(a[i]>b[i]){nonempty=false;break;}
                }
                if(!nonempty)continue;
                stack[0].clear();
                for(int id:box.ids)stack[0].push_back(shifts[id]);
                visit(a,b,qmax(),0);
            }
            if(best<y+pad*w[7])break;
        }
        check(search_mode||best==y);
        check(best<y+10*w[7]&&best>w[7]&&allowed(best));
        cout<<h<<' '<<str(best)<<' '<<nodes<<' '<<fallback<<'\n';
    }
};

struct Hull {
    V lo{},hi{};
    int m,p=G,n=G,possible=0;
};
struct Batch {
    Matrix A;
    V hi{};
    int T,label,width;
    vector<Row> rows;
    vector<Hull> rules;
    vector<Rule> translates;
    vector<Box> boxes;
    long long nodes=0;

    // Coordinatewise outward bounds on the scale G/h, over this batch.
    void add(V z,int m){
        if(z[6]>m)return;
        Hull r{};r.m=m;
        r.lo.fill(200*G);r.hi.fill(-200*G);
        for(auto& row:rows){
            V v=product(row.B,z);
            for(int j=0;j<7;++j){
                r.lo[j]=min(r.lo[j],down(v[j],row.h));
                r.hi[j]=max(r.hi[j],up(v[j],row.h));
            }
            int p=row.h-m*row.qmax()+z[6];
            r.p=min(r.p,down(p,row.h));
            r.n=min(r.n,down(row.h-m,row.h));
            r.possible=max(r.possible,up(p+4,row.h));
        }
        rules.push_back(r);
        translates.push_back({z,m,-z[6]});
    }
    // Search heuristics only. A missed or discarded shift never proves a box.
    void shifts(V v,V z,int m,int i,int p,int n){
        if(i<0){add(z,m);return;}
        int t=A[i][i];
        for(int k=max(-20,-(v[i]+m*t+n)/t-1);k<=20&&k*t+v[i]<=p;++k){
            int a=v[i]+k*t,b=a+m*t;
            if(b< -n)continue;
            V w=v;
            for(int j=0;j<=i;++j)w[j]+=k*A[i][j];
            z[i]=k;
            shifts(w,z,m,i-1,p-max(0,a),n-max(0,-b));
        }
    }
    vector<int> stack[150];
    // Real intervals, including their common splitting planes. A surviving
    // coordinate lies strictly within t/m of its extreme. Round the
    // resulting absolute endpoint outward (see proof.tex).
    void common(V a,V b,int depth){
        check(depth<149);
        ++nodes;
        auto& keep=stack[depth+1];keep.clear();
        for(int id:stack[depth]){
            auto& r=rules[id];
            int p=0,n=0,P=0,N=0;
            for(int j=0;j<7;++j){
                int x=a[j]*r.m+r.lo[j],z=b[j]*r.m+r.hi[j];
                p+=max(0,x);P+=max(0,z);n+=max(0,-z);N+=max(0,-x);
            }
            if(P<=r.p&&N<=r.n)return;
            if(n>G)continue;
            if(P<=r.p){
                int t=N-r.n;
                for(int j=0;j<7;++j)if(-r.lo[j]-r.m*a[j]>t){
                    b[j]=min(b[j],a[j]+(t+r.m-1)/r.m);
                }
            }else if(N<=r.n){
                int t=P-r.p;
                for(int j=0;j<7;++j)if(r.hi[j]+r.m*b[j]>t){
                    a[j]=max(a[j],b[j]-(t+r.m-1)/r.m);
                }
            }
            if(p<=r.possible)keep.push_back(id);
        }
        int i=longest(a,b);
        if(b[i]-a[i]<=width){
            boxes.push_back({a,b,keep});
            return;
        }
        V l=a,u=b;
        u[i]=l[i]=(a[i]+b[i])/2;
        common(a,u,depth+1);common(l,b,depth+1);
    }
    void run(int count){
        label=read(0,29);
        T=read(1,600);
        for(int i=0;i<7;++i){
            for(int& x:A[i])x=read(-600,600);
            check(A[i][i]>0);
        }
        rows.resize(count);
        for(auto& row:rows){
            row.load(label==1?1:2);
            if(search_mode && count==1 && row.h<850){
                row.y=(34*row.h/100)*row.w[7];
                row.best=row.y+10*row.w[7];
            }
            for(int i=0;i<7;++i)hi[i]=max(hi[i],up(row.hi[i],row.h));
        }
        int H=rows.front().h;
        width=H<300?8000:H<700?4500:H<1500?2400:H<3000?1400:H<5000?900:640;

        for(int m=1;m<=(label==1?1:2);++m)shifts({},{},m,6,600-m*T+30,630);
        for(int i=0;i<int(rules.size());++i)stack[0].push_back(i);
        common({},hi,0);
        cerr<<H<<' '<<label<<' '<<count<<' '<<rules.size()<<' '<<nodes<<' '<<boxes.size()<<" ";
        long long individual=0,tests=0;
        for(auto& row:rows){
            vector<Rule> pool;
            for(auto r:translates){
                r.v=product(row.B,r.v);
                pool.push_back(r);
            }
            row.solve(boxes,pool);
            individual+=row.nodes;tests+=row.fallback;
        }
        cerr<<individual<<" "<<tests<<endl;
    }
};
int main(int argc,char** argv){
    search_mode=(argc==2&&string(argv[1])=="--generate");
    check(argc==1||search_mode);
    for(int n;(n=read(0,24000));)Batch{}.run(n);
    cin>>ws;check(cin.eof());
}
