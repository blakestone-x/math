// Two-sided modular certificate for a long gap in a squarefree A245211 cycle.
// C++20. Use a fresh, empty scratch directory. Python handles all input validation.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <filesystem>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
static void check(bool ok){if(!ok)throw runtime_error("invalid inputs, incomplete file or arithmetic failure");}
static U mulmod(U a,U b,U m){return __uint128_t(a)*b%m;}
constexpr int QS[]={3,5,11,13,19,29,37,53,59,61,67,83};
constexpr int B=256;
constexpr int BUFLEN=16384;
struct Bins {
    string tag;
    array<FILE*,B> files{};
    array<vector<U>,B> buf;
    array<U,B> counts{};
    explicit Bins(string s):tag(s){}
    string name(int id)const{return tag+"-"+to_string(id)+".bin";}
    void open(){
        for(int id=0;id<B;++id){
            auto p=name(id);
            check(!filesystem::exists(p));
            files[id]=fopen(p.c_str(),"wb");
            check(files[id]);
            buf[id].reserve(BUFLEN);
        }
    }
    void flush(int id){
        auto &z=buf[id];
        if(z.empty())return;
        check(fwrite(z.data(),sizeof(U),z.size(),files[id])==z.size());
        z.clear();
    }
    void put(U key,unsigned mask){
        int id=key&(B-1);
        check(mask<65536 && (key>>56)==0);
        buf[id].push_back(((key>>8)<<16)|mask);
        ++counts[id];
        if(buf[id].size()==BUFLEN)flush(id);
    }
    void finish(){
        for(int id=0;id<B;++id){
            flush(id);check(fclose(files[id])==0);
            files[id]=nullptr;
        }
    }
    vector<U> read(int id)const{
        auto fp=fopen(name(id).c_str(),"rb");
        check(fp);
        vector<U> z(counts[id]);
        check(fread(z.data(),sizeof(U),z.size(),fp)==z.size());
        check(getc(fp)==EOF && feof(fp));
        check(fclose(fp)==0);
        sort(z.begin(),z.end());
        return z;
    }
};

struct Problem {
    int n=0,full=0,limit=0;
    U M=1;
    vector<int> mult,radix,probes;
    vector<U> val;
    vector<int> wt;
    vector<vector<int>> options;
    explicit Problem(const vector<string>& A,int lower):n(int(A.size())){
        check(n>=3 && n<=17);
        for(int q:QS)if(q-2<=lower){probes.push_back(q);M*=q;}
        check(M>1 && M<(U(1)<<56));
        map<string,int> powers;
        for(auto &s:A)++powers[s];
        vector<U> prime;
        int total=1;
        for(auto &[s,e]:powers){
            U c=0;
            for(char ch:s){
                check('0'<=ch && ch<='9');
                c=(10*c+ch-'0')%M;
            }
            prime.push_back(c);
            radix.push_back(total);mult.push_back(e);
            total*=e+1;
        }
        check(total<=65536);
        full=total-1;
        val.assign(total,1);
        wt.assign(total,0);
        for(size_t i=0;i<prime.size();i++){
            int r=radix[i];
            for(int t=r;t<r*(mult[i]+1);t++){
                val[t]=mulmod(val[t-r],prime[i],M);
                wt[t]=1+wt[t-r];
            }
        }
        check(wt[full]==n);
        options.resize(total);
    }
    void subsets(int j,int rem,int b,int t,vector<int>& out){
        if(j<0||b==0){
            if(t)out.push_back(t);
            return;
        }
        int r=radix[j],k=min(b,rem/r);
        for(int i=0;i<=k;i++)subsets(j-1,rem%r,b-i,t+r*i,out);
    }
    bool live(U x,U v)const{
        for(int q:probes)if((x%q==0)!=(v%q==0))return false;
        return true;
    }
    bool disjoint(int a,int b)const{
        for(int j=int(mult.size())-1;j>=0;j--){
            int r=radix[j];
            if(a/r+b/r>mult[j])return false;
            a%=r;b%=r;
        }
        return true;
    }
    U entries=0,tests=0;int maxLength=0;
    void search(Bins& out,bool right,int rem,U x,int len,int upper){
        ++entries;
        int used=full-rem;
        U u=right?val[used]:1;
        U key=right?(2*x+u)%M:mulmod(val[rem],x,M);
        out.put(key,used);
        maxLength=max(maxLength,len);
        int b=limit-wt[used];
        if(!b)return;
        auto &cuts=options[rem];
        if(cuts.empty())subsets(int(mult.size())-1,rem,b,0,cuts);
        for(int t:cuts){
            ++tests;
            int left=rem-t;
            U v=right?val[full-left]:1;
            U y=right?key:(mulmod(x,val[t],M)+M-1)%M;
            if(!right)y=(y+(y%2)*M)/2;
            if(y==(M-v)%M){
                if(live(y,v))search(out,right,left,y,len+upper+1,upper);
                continue;
            }
            for(int gap=0;gap<=upper && live(y,v);gap++){
                search(out,right,left,y,len+gap+1,upper);
                y=right?(2*y+v)%M:((y&1)?y/2:(y+M-1)/2);
            }
        }
    }
    void generate(Bins& dest,bool right,int upper){
        entries=tests=maxLength=0;
        for(auto &v:options)v.clear();
        limit=right?(n-1)/2:n/2;
        dest.open();
        search(dest,right,full,M-1,0,upper);
        dest.finish();
        check(entries==accumulate(dest.counts.begin(),dest.counts.end(),U(0)));
        cout<<(right?"right":"left")<<" "<<entries<<" "<<tests<<" "<<maxLength<<endl;
    }
    void combine(const Bins &a,const Bins &b){
        U equal=0,possible=0;
        for(int id=0;id<B;id++){
            auto L=a.read(id),R=b.read(id);
            auto j=R.begin();
            for(auto u:L){
                U key=u>>16;
                while(j!=R.end()&&(*j>>16)<key)++j;
                for(auto k=j;k!=R.end()&&(*k>>16)==key;++k){
                    ++equal;
                    if(disjoint(u&65535,*k&65535)){
                        if(possible<8)cerr<<"candidate "<<(key*256+id)<<" "<<(u&65535)<<" "<<(*k&65535)<<endl;
                        ++possible;
                    }
                }
            }
        }
        cout<<"equal "<<equal<<" possible "<<possible<<endl;
        check(possible==0);
    }
};
int main(int argc,char**argv){
    check(argc>=7);
    const int r=stoi(argv[1]),lower=stoi(argv[2]),upper=stoi(argv[3]);
    check(1<=lower&&lower<=upper&&upper<r&&r<800);
    Problem p(vector<string>(argv+4,argv+argc),lower);
    cout<<r<<" "<<lower<<" "<<upper<<" "<<p.M<<endl;
    Bins a("left"),b("right");
    p.generate(a,false,upper);
    p.generate(b,true,upper);
    p.combine(a,b);
}
