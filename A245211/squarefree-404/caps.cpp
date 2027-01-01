// Necessary residue tests for squarefree A245211. Each distinct prime in
// 2^r+1 has a mixed-radix digit for the multiplicity still available.
// Input product and primality are verified separately by the driver.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <stdexcept>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using U=uint64_t;
using I=int16_t;
static U residue(const string& s,U m) {
    U z=0;
    for (char c:s){assert('0'<=c&&c<='9');z=(10*z+c-'0')%m;}
    return z;
}
struct Node {
    U y; int f,lo,hi;
    bool operator==(const Node& b)const{return f==b.f&&lo==b.lo&&hi==b.hi&&y==b.y;}
};
struct H {
    size_t operator()(const Node& s)const{
        U h=s.y*1000099ull+s.f*1000003ull+s.lo*2048u+s.hi;
        return h*0x9e3779b97f4a7c15ull^(h>>23);
    }
};
struct Test {
    int m;
    vector<I> delay;
    bool reject(int rem, int lo, U y)const{
        return delay[size_t(rem)*m+y%m]<lo;
    }
};
class Families {
    int r,full,bnd;
    vector<string> primes;
    vector<int> exp,rad,wt,small;
    vector<vector<int>> choices;
    vector<Test> tests;
    U M;
    vector<U> coeff;
    unordered_set<Node,H> dead;
    vector<pair<int,int>> picked;
    U shift(U y)const{return (y+(y%2)*M)/2;}
    bool ok(U y)const{
        for(auto q:small) if(y%q==1) return false;
        return true;
    }
    vector<U> products(U m){
        vector<U> x(full+1,1);
        for(int i=0;i<(int)exp.size();i++){
            U v=residue(primes[i],m);
            for(int f=rad[i];f<rad[i]*(exp[i]+1);f++)
                x[f]=__uint128_t(x[f-rad[i]])*v%m;
        }
        return x;
    }
    void subs(int i,int f,int t,vector<int>&a){
        if(i<0){if(t)a.push_back(t);return;}
        for(int j=0;j<=f/rad[i];j++)subs(i-1,f%rad[i],t+j*rad[i],a);
    }
    // F(f,y) is the greatest length of an admissible completion beginning
    // immediately with a nonunit and ending with a nonunit at y=0.
    // D(f,y) additionally allows a leading run of at most bnd unit multipliers.
    // For y != 0 some component dies within bnd steps. Process y in order of
    // increasing time until an inadmissible residue, then D=max(F,1+D(next)).
    // For y=0 unit steps fix y. For the empty remainder allow no trailing step.
    bool build(int m){
        vector<I> d(size_t(m)*(full+1),-1),f(size_t(m)*(full+1),-1);
        auto cf=products(m);
        vector<int> half(m);vector<pair<int,int>> ord;
        for(int a=0;a<m;a++)half[a]=(a+(a%2)*m)/2;
        for(int a=0;a<m;a++){
            if(gcd(a+m-1,m)!=1)continue;
            int z=a,h=0;
            if(a)while(gcd(z+m-1,m)==1){
                z=half[z];h++;
                if(h>bnd+1)throw logic_error("unit depth");
            }
            ord.emplace_back(h,a);
        }
        sort(ord.begin(),ord.end());
        vector<unsigned short> step(m*m);
        for(int v=0;v<m;v++)for(auto [h,a]:ord)
            step[v*m+a]=half[(v*((a+m-1)%m)+1)%m];
        d[0]=f[0]=0;
        for(int t=1;t<=full;t++){
            size_t start=size_t(t)*m;
            for(auto k:choices[t]){
                auto z=&step[m*cf[k]];
                const auto row=&d[size_t(t-k)*m];
                auto here=&f[start];
                for(auto [h,a]:ord)if(row[z[a]]>=here[a]&&row[z[a]]>=0)here[a]=row[z[a]]+1;
            }
            for(auto [h,a]:ord){
                int u=f[start+a];
                if(a==0){if(u>=0)u+=bnd;}
                else if(d[start+half[a]]>=0)u=max(u,1+d[start+half[a]]);
                d[start+a]=u;
            }
        }
        if(d[size_t(full)*m]<r)return false;
        tests.push_back({m,std::move(f)});
        return true;
    }
    bool dfs(int rem,int lo,int hi,U y){
        lo=max(1,lo);
        hi=min(hi,(wt[rem]-1)*(bnd+1)+1);
        if(hi<lo)return false;
        for(const auto &t:tests) if(t.reject(rem,lo,y))return false;
        Node st{y,rem,lo,hi};
        if(dead.count(st))return false;
        visited++;
        for(int v:choices[rem]){
            int rest=rem-v;
            if(!rest&&lo>1)continue;
            if(rest&&hi<2)continue;
            if(wt[rest]*(bnd+1)+1<lo)continue;
            U z=shift((__uint128_t(coeff[v])*((y+M-1)%M)+1)%M);
            if(!rest){
                if(z==0){picked.emplace_back(v,0);return true;}
                continue;
            }
            if(!z){
                if(dfs(rest,lo-1-bnd,hi-1,0)){picked.emplace_back(v,-1);return true;}
                continue;
            }
            int low=max(0,lo-2-(wt[rest]-1)*(bnd+1)),high=min(bnd,hi-2);
            for(int g=0;g<=high&&ok(z);g++,z=shift(z))
                if(g>=low&&dfs(rest,lo-1-g,hi-1-g,z)){
                    picked.emplace_back(v,g);return true;
                }
        }
        if(dead.size()<600000)dead.insert(st);
        return false;
    }
public:
    U visited=0;
    Families(int r_,vector<string>a):r(r_){
        sort(a.begin(),a.end());assert(r>=2&&r<800&&a.size()>=1&&a.size()<=18);
        for(const auto&s:a){
            if(primes.empty()||s!=primes.back()){primes.push_back(s);exp.push_back(1);}
            else exp.back()++;
        }
        int total=1;for(auto e:exp){rad.push_back(total);total*=e+1;}
        full=total-1;wt.resize(total);choices.resize(total);
        for(int t=1;t<total;t++){
            int c=0;for(size_t i=0;i<exp.size();i++)c+=t/rad[i]%(exp[i]+1);
            wt[t]=c;
            subs((int)exp.size()-1,t,0,choices[t]);
            sort(choices[t].begin(),choices[t].end(),[&](int u,int v){return wt[u]<wt[v];});
        }
    }
    bool interval(int a,int b){
        bnd=b;M=1;small.clear();tests.clear();dead.clear();picked.clear();
        for(int q:{3,5,11,13,19,29,37,53,59,61,67,83}){
            if(q-2>a||q>=((1<<min(r,8))-1))break;
            small.push_back(q);M*=q;
        }
        if(M==1)return true;
        coeff=products(M);
        // Each projection is a separate necessary condition. Dropping a
        // projection for cost reasons can only increase the candidate set.
        for(int m:{3,5,11,13,19,29,37,53,59,61,67,83,15,33,39,55,65,143,57,165,195,209,247,319,377,407}){
            if(M%m==0){
                if(!build(m))return false;
            }
        }
        bool found=dfs(full,r-b,r-a,0);
        if(found){
            cerr<<"survivor "<<r<<" "<<a<<" "<<b<<" M="<<M<<" ";
            for(auto it=picked.rbegin();it!=picked.rend();it++)cerr<<it->first<<":"<<it->second<<" ";
            cerr<<"\n";
        }
        return found;
    }
    bool run(int low,int high){
        int a=max((r-1)/wt[full],low);
        while(a<r&&a<=high){
            int b=min(r-1,high);
            for(int q:{3,5,11,13,19,29,37,53,59,61,67,83})if(q-2>a)b=min(b,q-3);
            U old=visited;
            bool found=interval(a,b);
            cout<<r<<" range "<<a<<" "<<b<<" nodes "<<visited-old<<" found "<<found<<endl;
            if(found)return true;
            a=b+1;
        }
        return false;
    }
};
int main(int argc,char**argv){
    if(argc<3)return 2;
    int r=stoi(argv[1]);
    Families f(r,vector<string>(argv+2,argv+argc));
    bool hit=f.run(0,(r==315||r==385)?80:r-1);
    cout<<r<<" end "<<f.visited<<" "<<hit<<endl;
    return hit?1:0;
}
