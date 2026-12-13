// Full one-copy cover or first escape found in each row.
// Specialized from ../finite/verify.cpp. The endpoint never moves.
// Only one-copy rules are permitted. No contact cuts or interpolation.
#if defined(__AVX2__) && !defined(SCALAR)
#include <immintrin.h>
#define VECTORIZED
#endif
#include <algorithm>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

using namespace std;
using Z=__int128_t;
using V=array<int,8>;
using Matrix=array<V,8>;
constexpr int G=60000;
void check(bool ok){if(!ok) throw runtime_error("certificate failed");}
int read(int a,int b){int x;check(bool(cin>>x)&&a<=x&&x<=b);return x;}
Z large(){
    string s;check(bool(cin>>s) && s.size()<=37);
    Z x=0;
    for(char c:s){check('0'<=c&&c<='9');x=10*x+(c-'0');}
    return x;
}
string str(Z x){return x<10?string(1,char('0'+x)):str(x/10)+char('0'+x%10);}
int down(int x,int h){long long a=1LL*x*G;return int(a/h-(a%h<0));}
int up(int x,int h){return -down(-x,h);}
int longest(const V& a,const V& b){
    int i=0;
    for(int j=1;j<8;++j)if(b[j]-a[j]>b[i]-a[i])i=j;
    return i;
}
V product(const Matrix& B,const V& z){
    V v{};
    for(int i=0;i<8;++i)for(int j=0;j<8;++j)v[j]+=B[i][j]*z[i];
    return v;
}
struct Rule {V v; int top;};
struct Box {V l,u; vector<int> ids;};

struct Row {
    int h;
    Z w[9], y, escape=0;
    Matrix B;
    V hi;
    long long nodes=0,fallback=0;
    // Exhaustive signed recursion. Intervals include rounded endpoints.
    mutable int vv[9];
    bool hit(int i,Z x,int p,int n)const{
        if(x>p*w[i]||x< -n*w[i])return false;
        if(i==0){vv[0]=int(x);return true;}
        int a=max(-n,int((x-p*w[i-1])/w[i])-1);
        int b=min(p,int((x+n*w[i-1])/w[i])+1);
        for(int k=a;k<=b;++k)
            if(hit(i-1,x-k*w[i],p-max(k,0),n-max(-k,0))){vv[i]=k;return true;}
        return false;
    }
    bool allowed(Z x)const{
        for(int m=1;m*x<=h*w[8];++m)
            if(hit(8,m*x,h,h-m))return false;
        return true;
    }
    Z value(const V& a)const{
        Z t=0;
        for(int j=0;j<8;++j)t+=a[j]*w[j];
        return t;
    }
    void load(){
        h=read(2,6600);
        for(Z& t:w){t=large();check(t>0 && t<(Z)1000000000000000LL*1000000000000000LL);}
        check(w[0]==1);
        y=large();
        check(y>w[8]&&y<=h*w[8]+1);
        for(int i=0;i<8;++i){
            check(w[i]<w[i+1]&&w[i+1]<=(h+1)*w[i]);
            hi[i]=int((w[i+1]-1)/w[i]);
            for(int& x:B[i])x=read(-2*h,2*h);
            check(value(B[i])==(i==7?w[8]:0));
        }
        ceiling=int((y-1)/w[8]);
        corner=int((y-1-ceiling*w[8])/w[7]);
    }
    int ceiling=0,corner=0;
    int qmax()const{return ceiling;}

    // Scalar definition of the integer rule. True means covered.
    bool apply(const Rule& r,V& a,V& b,int q,vector<Rule>& keep)const{
        int p=q+r.top,n=1,P=p,N=n;
        for(int j=0;j<8;++j){
            int x=a[j]+r.v[j],z=b[j]+r.v[j];
            p+=max(0,x);P+=max(0,z);n+=max(0,-z);N+=max(0,-x);
        }
        if(P<=h&&N<=h)return true;
        if(n>h||p>h+2)return false;
        if(P<=h&&N-h<20000){
            int t=N-h-1;
            for(int j=0;j<8;++j)if(-r.v[j]-a[j]>t)
                b[j]=min(b[j],a[j]+t);
        }else if(N<=h&&P-h<20000){
            int t=P-h-1;
            for(int j=0;j<8;++j)if(r.v[j]+b[j]>t)
                a[j]=max(a[j],b[j]-t);
        }
        if(p<=h+2)keep.push_back(r);
        return false;
    }
#ifdef VECTORIZED
    struct Fast{__m128i v;int top;};
    Fast pack(const Rule& r)const{
        for(int x:r.v)check(abs(x)<=20000);
        return {_mm_packs_epi32(_mm_loadu_si128((const __m128i*)r.v.data()),_mm_loadu_si128((const __m128i*)(r.v.data()+4))),r.top};
    }
    __m128i packed(const V& v)const{
        return _mm_packs_epi32(_mm_loadu_si128((const __m128i*)v.data()),_mm_loadu_si128((const __m128i*)(v.data()+4)));
    }
#else
    using Fast=Rule;
    Fast pack(const Rule& r)const{return r;}
#endif
    vector<Fast> stack[150];
    long long learned=0;
    // Convert a singleton collision into another checked zero-sum shift.
    // With top >= -1 the same collision covers every smaller positive q.
    bool learn(const V& a,int q,int depth){
        Rule r{};r.top=vv[8]-q;
        for(int i=0;i<8;++i)r.v[i]=vv[i]-a[i];
        check(value(r.v)+w[8]*r.top==0);
        if(r.top< -1)return false;
        Fast f=pack(r);
        ++learned;
        for(int i=1;i<=depth;++i)stack[i].push_back(f);
        return true;
    }
    void point(const V& a,int q,int depth){
        Z t=value(a);
        if(t>=w[8]||t+w[8]>=y)return;
        q=min(q,int((y-1-t)/w[8]));
        for(;q>=1;--q){
            Z x=t+q*w[8];
            if(x<=w[8])return;
            ++fallback;
            if(!hit(8,x,h,h-1)){escape=x;return;}
            if(learn(a,q,depth))return;
        }
    }
    void visit(V a,V b,int q,int depth){
        check(depth<149);
        ++nodes;
        auto& pool=stack[depth];
        auto& keep=stack[depth+1];keep.clear();
        q=min(q,ceiling-(a[7]>corner));
        if(q<1)return;
#ifdef VECTORIZED
        // Eight 16-bit coordinates. Each pair of costs is summed in
        // 32-bit lanes. The portable path below has the same cuts.
        auto aa=packed(a),bb=packed(b);
        const auto zero=_mm_setzero_si128(),ones=_mm_set1_epi16(1);
        for(const auto& r:pool){
            __m128i x=_mm_add_epi16(aa,r.v),y=_mm_add_epi16(bb,r.v);
            auto neg=_mm_sub_epi16(zero,x);
            auto pos=_mm_max_epi16(zero,y);
            auto np=_mm_max_epi16(zero,neg);
            auto lowp=_mm_max_epi16(zero,x);
            auto lown=_mm_max_epi16(zero,_mm_sub_epi16(zero,y));
            auto v1=_mm_hadd_epi32(_mm_madd_epi16(pos,ones),_mm_madd_epi16(np,ones));
            auto v2=_mm_hadd_epi32(_mm_madd_epi16(lowp,ones),_mm_madd_epi16(lown,ones));
            auto costs=_mm_hadd_epi32(v1,v2);
            int bud=h-q-r.top;
            int P=_mm_extract_epi32(costs,0)-bud,N=_mm_extract_epi32(costs,1)+1-h;
            if(P<=0&&N<=0)return;
            if(_mm_extract_epi32(costs,3)+1>h||_mm_extract_epi32(costs,2)>bud+2)continue;
            if(P<=0&&N<20000){
                auto t=_mm_set1_epi16(N-1);
                auto cut=_mm_add_epi16(aa,_mm_set1_epi16(N-1));
                bb=_mm_blendv_epi8(bb,_mm_min_epi16(bb,cut),_mm_cmpgt_epi16(neg,t));
            }else if(N<=0&&P<20000){
                auto t=_mm_set1_epi16(P-1);
                auto cut=_mm_sub_epi16(bb,_mm_set1_epi16(P-1));
                aa=_mm_blendv_epi8(aa,_mm_max_epi16(aa,cut),_mm_cmpgt_epi16(pos,t));
            }
            keep.push_back(r);
        }
        _mm256_storeu_si256((__m256i*)a.data(),_mm256_cvtepi16_epi32(aa));
        _mm256_storeu_si256((__m256i*)b.data(),_mm256_cvtepi16_epi32(bb));
#else
        for(const auto& r:pool)if(apply(r,a,b,q,keep))return;
#endif
        int i=longest(a,b);
        if(a[i]==b[i]){point(a,q,depth);return;}
        V l=a,u=b;
        u[i]=(a[i]+b[i])/2;l[i]=u[i]+1;
        visit(a,u,q,depth+1);
        if(!escape)visit(l,b,q,depth+1);
    }
    void solve(const vector<Box>& boxes,const vector<Rule>& shifts){
        vector<Fast> direct;
        for(const auto& r:shifts)direct.push_back(pack(r));
        for(const auto& box:boxes){
            V a,b;
            bool nonempty=true;
            for(int i=0;i<8;++i){
                a[i]=(box.l[i]*h+G-1)/G;
                b[i]=min(hi[i],box.u[i]*h/G);
                if(a[i]>b[i]){nonempty=false;break;}
            }
            if(!nonempty)continue;
            stack[0].clear();
            for(int id:box.ids)stack[0].push_back(direct[id]);
            visit(a,b,qmax(),0);
            if(escape)break;
        }
        check(allowed(y));
        cout<<h<<' '<<str(y)<<' '<<nodes<<' '<<fallback<<' '<<learned;
        if(escape)cout<<' '<<str(escape);
        cout<<endl;
    }
};

struct Hull {
    V lo{},hi{};
    int p=G,n=G,possible=0;
};
struct Batch {
    Matrix A;
    V hi{};
    int L,T,label,width;
    vector<Row> rows;
    vector<Hull> rules;
    vector<Rule> translates;
    vector<Box> boxes;
    long long nodes=0;

    // Coordinatewise outward bounds on the scale G/h, over this batch.
    void add(V z){
        if(z[7]>1)return;
        Hull r{};
        r.lo.fill(200*G);r.hi.fill(-200*G);
        for(auto& row:rows){
            V v=product(row.B,z);
            for(int j=0;j<8;++j){
                r.lo[j]=min(r.lo[j],down(v[j],row.h));
                r.hi[j]=max(r.hi[j],up(v[j],row.h));
            }
            int p=row.h-row.qmax()+z[7];
            r.p=min(r.p,down(p,row.h));
            r.n=min(r.n,down(row.h-1,row.h));
            r.possible=max(r.possible,up(p+2,row.h));
        }
        rules.push_back(r);
        translates.push_back({z,-z[7]});
    }
    // Search heuristics only. A missed or discarded shift never proves a box.
    void shifts(V v,V z,int i,int p,int n){
        if(i<0){add(z);return;}
        int t=A[i][i];
        for(int k=max(-20,-(v[i]+t+n)/t-1);k<=20&&k*t+v[i]<=p;++k){
            int a=v[i]+k*t,b=a+t;
            if(b< -n)continue;
            V w=v;
            for(int j=0;j<=i;++j)w[j]+=k*A[i][j];
            z[i]=k;
            shifts(w,z,i-1,p-max(0,a),n-max(0,-b));
        }
    }

    struct Bud{int p[256]{},n[256]{};}; vector<Bud> table;
    // Coefficients in mask have the same weak sign at the relevant
    // corner for every order. Optimize their combined contribution.
    int tight(int id,int mask,bool positive){
        int& val=positive?table[id].p[mask]:table[id].n[mask];
        if(val)return val;
        auto& r=rules[id];
        if(!mask)return val=positive?r.p:r.n;
        int baseline=0;
        for(int j=0;j<8;++j)if(mask>>j&1)baseline+=positive?r.hi[j]:-r.lo[j];
        V sum{};
        for(int j=0;j<8;++j)sum[j]=(mask>>j&1);
        auto& z=translates[id];
        int bound=G*320;
        for(auto& row:rows){
            V v=product(row.B,z.v);
            int p=row.h-(positive?row.qmax()+z.top:1);
            for(int j=0;j<8;++j)p-=sum[j]*(positive?v[j]:-v[j]);
            bound=min(bound,down(p,row.h));
        }
        return val=baseline+bound;
    }
    vector<int> stack[150];
    // Real intervals, including their common splitting planes. A surviving
    // coordinate lies strictly within t of its extreme. Round the
    // resulting absolute endpoint outward (see proof.tex).
    void common(V a,V b,int depth){
        check(depth<149);
        ++nodes;
        auto& keep=stack[depth+1];keep.clear();
        for(int id:stack[depth]){
            auto& r=rules[id];
            int p=0,n=0,P=0,N=0;
            for(int j=0;j<8;++j){
                int x=a[j]+r.lo[j],z=b[j]+r.hi[j];
                p+=max(0,x);P+=max(0,z);n+=max(0,-z);N+=max(0,-x);
            }
            if(P<=r.p&&N<=r.n)return;
            if(n>G)continue;
            int pb=r.p,nb=r.n;
            if(depth>=24){
                int maskP=0,maskN=0;
                for(int j=0;j<8;++j){
                    maskP|=(b[j]+r.lo[j]>=0)<<j;
                    maskN|=(a[j]+r.hi[j]<=0)<<j;
                }
                if(p<=r.possible)pb=tight(id,maskP,true);
                nb=tight(id,maskN,false);
                if(P<=pb&&N<=nb)return;
            }
            if(P<=pb){
                int t=N-nb;
                for(int j=0;j<8;++j)if(-(nb==r.n?r.lo[j]:r.hi[j])-a[j]>t){
                    b[j]=min(b[j],a[j]+t);
                }
            }else if(N<=nb){
                int t=P-pb;
                for(int j=0;j<8;++j)if((pb==r.p?r.hi[j]:r.lo[j])+b[j]>t){
                    a[j]=max(a[j],b[j]-t);
                }
            }
            if(p<=r.possible)keep.push_back(id);
        }
        int i=longest(a,b);
        if(b[i]-a[i]<=width||keep.empty()){
            boxes.push_back({a,b,keep});
            return;
        }
        V l=a,u=b;
        u[i]=l[i]=(a[i]+b[i])/2;
        common(a,u,depth+1);common(l,b,depth+1);
    }
    void run(int count){
        label=read(0,29);
        T=read(1,200000);L=read(1,200000);width=read(1,G);
        for(int i=0;i<8;++i){
            for(int& x:A[i])x=read(-2*L,2*L);
            check(A[i][i]>0);
        }
        rows.resize(count);
        for(auto& row:rows){
            row.load();
            for(int i=0;i<8;++i)hi[i]=max(hi[i],up(row.hi[i],row.h));
        }
        int H=rows.front().h;
        int pad=L/50;
        shifts({},{},7,L-T+pad,L+pad);
        for(int i=0;i<int(rules.size());++i)stack[0].push_back(i);
        table.resize(rules.size());common({},hi,0);
        cerr<<H<<' '<<label<<' '<<count<<' '<<rules.size()<<' '<<nodes<<' '<<boxes.size()<<endl;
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
int main(){
    try{
        int n=read(1,6600);Batch{}.run(n);
        cin>>ws;check(cin.eof());
    }catch(const runtime_error& e){
        cerr<<e.what()<<endl;
        return 2;
    }
}
