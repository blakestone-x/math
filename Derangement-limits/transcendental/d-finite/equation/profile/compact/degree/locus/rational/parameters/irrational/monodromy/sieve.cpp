// Enumerate reduced fractions surviving the indicated projective masks.
// Input lines: prime and a zero-one string indexed from residue zero.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using Word = uint64_t;
constexpr int stages=20;
constexpr int batch=32;
struct Mask {
    int p; string s;
    vector<int> inv;
    vector<Word> words;
    Mask(int prime, string allowed):p(prime),s(allowed),inv(p) {
        assert(149<=p&&p<1000&&int(s.size())==p&&s[0]=='1');
        inv[1]=1;
        for(int d=2;d<p;++d) {
            inv[d]=(p-p/d)*inv[p%d]%p;
            assert(inv[d]*d%p==1);
        }
    }
    void prepare(int H) {
        // Starts advance by 64 and have period p in words.
        words.resize(p*(p+batch));
        for(int d=0;d<p;++d) {
            Word* row=words.data()+d*(p+batch);
            int r=(p-H%p)*inv[d]%p;
            for(int j=0;j<p;++j) {
                Word w=0;
                for(int k=0;k<64;++k) {
                    w|=Word(s[r]=='1')<<k;
                    r+=inv[d];
                    if(r>=p)r-=p;
                }
                row[j]=w;
            }
            copy(row,row+batch,row+p);
        }
    }
};
int main(int argc,char**argv) {
    if(argc!=2)return 1;
    int H=stoi(argv[1]);
    assert(0<H&&H<=1000000);
    vector<Mask> masks;
    int p; string s;
    while(cin>>p>>s) masks.emplace_back(p,s);
    assert(masks.size()>=stages);
    for(int i=0;i<stages;++i)masks[i].prepare(H);
    Word count=0,kept=0;
    vector<int> inv(masks.size());
    for(int d=1;d<=H;++d) {
        int offsets[stages]={};
        const Word *row[stages];
        for (int i=0;i<stages;++i) {
            auto& m=masks[i];
            row[i]=m.words.data()+(d%m.p)*(m.p+batch);
        }
        for(size_t i=stages;i<masks.size();++i)inv[i]=masks[i].inv[d%masks[i].p];
        for(int n=-H;n<=H;n+=64*batch) {
            alignas(64) Word z[batch];
            fill(z,z+batch,~Word(0));
            for(int i=0;i<stages;++i) {
                const Word* x=row[i]+offsets[i];
                for(int j=0;j<batch;++j)z[j]&=x[j];
                offsets[i]+=batch;
                if(offsets[i]>=masks[i].p)offsets[i]-=masks[i].p;
            }
            for(int j=0;j<batch;++j) for(Word w=z[j];w;w&=w-1) {
                int a=n+64*j+__builtin_ctzll(w);
                if(a>H)break;
                ++count;
                bool pass=true;
                for(size_t i=stages;i<masks.size();++i) {
                    auto& m=masks[i];
                    int v=(a*inv[i])%m.p;
                    if(m.s[v<0?v+m.p:v]=='0') {pass=false;break;}
                }
                if(pass&&gcd(a,d)==1) {
                    ++kept;
                    cout<<a<<' '<<d<<'\n';
                }
            }
        }
    }
    cerr<<"height "<<H<<" primes "<<masks.size()<<" after "<<stages<<" masks "<<count
        <<" final primitive "<<kept<<'\n';
}
