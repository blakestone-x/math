// Finite bridge from 96 to 14999. Read the output of orders.py.
// This is a search, not a list of presupposed answers.
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Z=__int128_t;
using V=array<int,6>;
using Matrix=array<V,6>; // column first
constexpr int G=38400;

void check(bool ok){if(!ok) throw runtime_error("certificate failed");}
int read(int a,int b){int x;check(bool(cin>>x)&&a<=x&&x<=b);return x;}
Z large(){
    string s;check(bool(cin>>s) && s.size()<=28);
    Z x=0;
    for(char c:s){check('0'<=c&&c<='9');x=10*x+(c-'0');}
    return x;
}
string str(Z x){return x<10?string(1,char('0'+x)):str(x/10)+char('0'+x%10);}
int down(int x,int h){long long a=1LL*x*G;return int(a/h-(a%h<0));}
int up(int x,int h){return -down(-x,h);}
int longest(const V& a,const V& b){
    int i=0;
    for(int j=1;j<6;++j)if(b[j]-a[j]>b[i]-a[i])i=j;
    return i;
}
V product(const Matrix& B,const V& z){
    V v{};
    for(int i=0;i<6;++i)for(int j=0;j<6;++j)v[j]+=B[i][j]*z[i];
    return v;
}
struct Rule {V v; int m, top;}; // top shift = -z[5]
struct Contact {Rule r; V sign; int side;};
struct Box {V l,u; vector<int> ids;};

struct Row {
    int h;
    Z w[7], y, best;
    Matrix B;
    V hi;
    vector<Contact> contacts;
    long long nodes=0,local=0,fallback=0;

    // Every possible coefficient of w[i] is included. At i=0, w[0]=1.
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
        for(int m=1;m*x<=h*w[6];++m)if(hit(6,m*x,h,h-m)){
            check(m<=2);
            return false;
        }
        return true;
    }
    Z value(const V& a)const{
        Z t=0;
        for(int j=0;j<6;++j)t+=a[j]*w[j];
        return t;
    }
    void load(){
        h=read(96,14999);
        for(Z& t:w)t=large();
        check(w[0]==1);
        y=large();
        check(y>w[6]&&y+3*w[6]<=h*w[6]);
        for(int i=0;i<6;++i){
            check(w[i+1]>w[i]&&w[i+1]<=(h+1)*w[i]);
            hi[i]=int((w[i+1]-1)/w[i]);
            for(int& x:B[i])x=read(-h-1,h+1);
            check(value(B[i])==(i==5?w[6]:0));
        }
        // A failed target gets a provisional cap. We require an actual
        // admissible point strictly below that cap before accepting a row.
        best=allowed(y)?y:y+3*w[6];
    }
    int qmax()const{return int((best-1)/w[6]);}

    // Exactly the contact test of the earlier integer-minimum lemma.
    bool close(const V& a,const V& b,int q)const{
        if(best>y)return false;
        for(auto& c:contacts){
            auto& r=c.r;
            int p=r.m*q+r.top,n=r.m;
            for(int i=0;i<6;++i){
                int x=r.m*a[i]+r.v[i],z=r.m*b[i]+r.v[i];
                if(c.sign[i]>0?x<=0:z>=0)return false;
                p+=max(0,z); n+=max(0,-x);
            }
            if(c.side==1?n>h:p>h)return false;
        }
        return true;
    }

    vector<Rule> stack[100];
    void visit(V a,V b,int q,int depth){
        ++nodes;
        auto& pool=stack[depth];
        auto& keep=stack[depth+1];keep.clear();
        for(const auto& r:pool){
            int p=r.m*q+r.top,n=r.m,P=p,N=n;
            for(int j=0;j<6;++j){
                int x=r.m*a[j]+r.v[j], z=r.m*b[j]+r.v[j];
                p+=max(0,x);P+=max(0,z);n+=max(0,-z);N+=max(0,-x);
            }
            if(P<=h&&N<=h)return;
            if(p<=h+12&&n<=h)keep.push_back(r);
        }
        if(close(a,b,q)){++local;return;}
        Z t=value(a);
        if(t+w[6]>=best)return;
        q=min(q,int((best-1-t)/w[6]));
        int i=longest(a,b);
        if(a[i]==b[i]){
            for(;q>=1;--q){
                Z x=t+q*w[6];
                if(x<=w[6])break;
                for(const auto& r:pool){
                    int p=r.m*q+r.top,n=r.m;
                    for(int j=0;j<6;++j){
                        int u=r.m*a[j]+r.v[j];
                        p+=max(0,u);n+=max(0,-u);
                    }
                    if(p<=h&&n<=h)return; // same shift works down through q=1
                }
                ++fallback;
                if(allowed(x))best=x;
            }
            return;
        }
        V l=a,u=b;
        u[i]=(a[i]+b[i])/2;l[i]=u[i]+1;
        visit(a,u,q,depth+1);
        visit(l,b,q,depth+1);
    }
    void solve(const vector<Box>& boxes,const vector<Rule>& shifts){
        for(const auto& box:boxes){
            V a,b;
            bool nonempty=true;
            for(int i=0;i<6;++i){
                a[i]=(box.l[i]*h+G-1)/G;
                b[i]=min(hi[i],box.u[i]*h/G);
                if(a[i]>b[i]){nonempty=false;break;}
            }
            if(!nonempty)continue;
            stack[0].clear();
            for(int id:box.ids)stack[0].push_back(shifts[id]);
            visit(a,b,qmax(),0);
        }
        check(best<y+3*w[6]&&best>w[6]&&allowed(best));
        cout<<h<<' '<<str(best)<<' '<<str(y)<<' '<<nodes<<' '<<local<<' '<<fallback<<'\n';
    }
};

struct Hull {
    V lo{},hi{};
    int m,p=G,n=G,possible=0;
};
struct Batch {
    Matrix A;
    V pt,hi{};
    int T,label,width;
    vector<Row> rows;
    vector<Hull> rules;
    vector<Rule> translates;
    vector<Box> boxes;
    long long nodes=0;

    void add(V z,int m){
        if(z[5]>m)return;
        Hull r{};r.m=m;
        r.lo.fill(100*G);r.hi.fill(-100*G);
        for(auto& row:rows){
            V v=product(row.B,z);
            for(int j=0;j<6;++j){
                r.lo[j]=min(r.lo[j],down(v[j],row.h));
                r.hi[j]=max(r.hi[j],up(v[j],row.h));
            }
            int p=row.h-m*row.qmax()+z[5];
            r.p=min(r.p,down(p,row.h));
            r.n=min(r.n,down(row.h-m,row.h));
            r.possible=max(r.possible,up(p+12,row.h));
        }
        rules.push_back(r);
        translates.push_back({z,m,-z[5]});
    }
    // Heuristic shifts. Incompleteness can only cost more work.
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

    void common(V a,V b,const vector<int>& ids){
        ++nodes;
        vector<int> keep;
        for(int id:ids){
            auto& r=rules[id];
            int p=0,n=0,P=0,N=0;
            for(int j=0;j<6;++j){
                int x=a[j]*r.m+r.lo[j],z=b[j]*r.m+r.hi[j];
                p+=max(0,x);P+=max(0,z);n+=max(0,-z);N+=max(0,-x);
            }
            if(P<=r.p&&N<=r.n)return;
            if(p<=r.possible&&n<=G)keep.push_back(id);
        }
        int i=longest(a,b);
        if(b[i]-a[i]<=width){
            boxes.push_back({a,b,move(keep)});
            return;
        }
        V l=a,u=b;
        u[i]=l[i]=(a[i]+b[i])/2;
        common(a,u,keep);common(l,b,keep);
    }

    void run(int count){
        label=read(0,29);
        for(int& x:pt)x=read(0,600);
        T=read(1,600);
        for(int i=0;i<6;++i){
            for(int& x:A[i])x=read(-600,600);
            check(A[i][i]>0);
        }
        vector<Contact> active;
        for(int i=read(7,8);i>0;--i){
            int m=read(1,2),s=read(-1,1);
            V z;
            for(int& x:z)x=read(-20,20);
            check(z[5]<=m&&s!=0);
            V v=product(A,z);
            for(int j=0;j<6;++j){v[j]+=m*pt[j];check(v[j]!=0);}
            active.push_back({{z,m,-z[5]},v,s});
        }
        rows.resize(count);
        for(auto& row:rows){
            row.load();
            for(auto c:active){
                c.r.v=product(row.B,c.r.v);
                row.contacts.push_back(c);
            }
            for(int i=0;i<6;++i)hi[i]=max(hi[i],up(row.hi[i],row.h));
        }
        int H=rows.front().h;
        width=H<300?8000:H<700?4500:H<1500?2400:H<3000?1400:H<5000?900:640;
        for(int m=1;m<=2;++m)shifts({},{},m,5,600-m*T+30,600+30);
        vector<int> ids;
        for(int i=0;i<int(rules.size());++i)ids.push_back(i);
        common({},hi,ids);
        cerr<<H<<' '<<label<<' '<<count<<' '<<rules.size()<<' '<<nodes<<' '<<boxes.size()<<'\n';
        for(auto& row:rows){
            vector<Rule> pool;
            for(auto r:translates){
                r.v=product(row.B,r.v);
                pool.push_back(r);
            }
            row.solve(boxes,pool);
        }
        cout.flush();
    }
};
int main(){
    for(int n;(n=read(0,5000));)Batch{}.run(n);
    cin>>ws;check(cin.eof());
}
