// Second enumeration by increasing position, with prefix ranks. C++20.
#include <algorithm>
#include <array>
#include <cstdint>
#include <bit>
#include <stdexcept>
#include <iostream>
#include <vector>
#include <string>
#include <numeric>
using namespace std;
using U=uint64_t;
using V=array<uint8_t,33>;
void check(bool b) { if(!b)throw runtime_error("audit failed"); }
int f[12],offset[12],group_id[11][11],num=0,total=0;
void init(){
    f[0]=1;
    for(int i=1;i<=11;i++){f[i]=f[i-1]*i;offset[i]=total;total+=f[i];}
    for(int i=0;i<=9;i++)for(int j=0;j<=min(9,10-i);j++){
        group_id[i][j]=num;num+=f[i]*f[j];
    }
}
vector<V> absent;
vector<int> gid;
vector<U> known;
int row33[33]={13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21};
int a[33];U low[33],selected[33];
template<int n>
void patterns(int start,U S,int code){
    for(int p=start;p<33;p++){
        const int c=n*code+popcount(S&low[p]);
        const int k=offset[n]+c;
        known[k>>6]|=1ull<<(k%64);
        if constexpr(n<11)patterns<n+1>(p+1,S|selected[p],c);
    }
}
// Grow the pattern by appending each possible final rank. The state
// (i,r,j,s) records lengths and ranks of the blocks on the two sides
// of the maximum. mask records all current values in the right block.
template<int n>void fillmap(int code,int i,int r,int j,int s,int mask){
    if(i<=9&&j<=9){
        int key=group_id[i][j]+f[j]*r+s;
        check(i+j+1==n&&r<f[i]&&s<f[j]&&key<num);
        gid[offset[n]+code]=key;
    }
    if constexpr(n<11){
        for(int a=0;a<n;a++){
            int m=(1<<a)-1;
            int t=popcount(unsigned(mask&m));
            int mask2=(mask&m)|((mask&~m)<<1)|(1<<a);
            fillmap<n+1>(code*(n+1)+a,i,r,j+1,(j+1)*s+t,mask2);
        }
        fillmap<n+1>(code*(n+1)+n,n,code,0,0,0);
    }
}
void counts(){
    gid.assign(total,-1);absent.resize(num);known.resize((total+63)/64);
    fillmap<1>(0,0,0,0,0,0);
    for(int p=0;p<33;p++){
        fill(known.begin(),known.end(),0);
        for(int q=0;q<33;q++){
            a[q]=row33[(p+q)%33]-1;
            selected[q]=1ull<<a[q];low[q]=selected[q]-1;
        }
        patterns<1>(0,0,0);
        for(int j=0;j<(int)known.size();j++){
            U v=~known[j];
            while(v){
                int k=j*64+countr_zero(v);
                if(k>=total)break;
                check(k>=offset[8]);
                if(gid[k]>=0){ auto& x=absent[gid[k]][p]; check(x<252); x++; }
                v&=v-1;
            }
        }
    }
}
using Types=array<vector<int>,10>;
int rank_mask(const int* a,int n,unsigned mask){
    int r=0,j=0;unsigned vals=0;
    for(int k=0;k<n;k++)if(mask>>k&1){
        unsigned b=1u<<a[k];
        r=r*(++j)+popcount(vals&(b-1));vals|=b;
    }
    return r;
}
array<int,12> word(int n,int code){
    array<int,12> a{};
    for(int i=n-1;i>=0;i--){a[i]=code%(i+1);code/=i+1;}
    for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(a[j]>=a[i])a[j]++;
    return a;
}
// Every side type needed here is obtained by at most three deletions.
Types subtypes(int n,int code){
    Types t;
    auto w=word(n,code);
    for(unsigned skip=0;skip<(1u<<n);++skip){
        int k=popcount(skip);if(k>3)continue;
        int a=rank_mask(w.data(),n,~skip);
        t[n-k].push_back(a);
    }
    for(int i=max(0,n-3);i<=n;i++){
        auto& l=t[i];sort(l.begin(),l.end());l.erase(unique(l.begin(),l.end()),l.end());
    }
    check(t[n][0]==code);
    return t;
}
void bound(int s,int t){
    U sum=0,squares=0;
    vector<Types> v(f[t]);
    for(int k=0;k<f[t];k++)v[k]=subtypes(t,k);
    int high=0,how=0;long long cases=0;
    for(int a=0;a<f[s];a++){
        auto u=subtypes(s,a);
        for(int b=0;b<f[t];b++){
            array<uint16_t,33> h{};
            for(int i=max(0,7-t);i<=s;i++)for(int j=7-i>0?7-i:0;j<=t;j++){
                for(int r:u[i])for(int y:v[b][j]){
                    const auto& x=absent[group_id[i][j]+r*f[j]+y];
                    for(int p=0;p<33;p++)h[p]+=x[p];
                }
            }
            for(int p=0;p<33;++p){
                high=max(high,int(h[p]));
                sum+=h[p];squares+=U(h[p])*h[p];
                constexpr int cutoff[]={0,0,0,0,0,0,0,4,48,243,996};
                if(h[p]>cutoff[s+t]){
                    how++;cout<<"exception ";
                    auto alpha=word(s,a),beta=word(t,b);
                    for(int k=0;k<s;k++)cout<<alpha[k];
                    cout<<" ";
                    for(int k=0;k<t;k++)cout<<beta[k];
                    cout<<" "<<p<<" "<<h[p]<<endl;
                }
                cases++;
            }
        }
    }
    check(cases==33*f[s]*f[t]);
    cout<<s<<" "<<t<<" "<<cases<<" "<<high<<" "<<how<<" "<<sum<<" "<<squares<<endl;
}
int main(){
    init();counts();
    for(int n=7;n<=10;n++)for(int s=1;s<n;s++)bound(s,n-s);
    int a[]={2,0,3,1,4}, b[]={5,2,3,1,4,0};
    Types A=subtypes(5,rank_mask(a,5,31)), B=subtypes(6,rank_mask(b,6,63));
    int witness=0;
    for(int i=4;i<=5;i++)for(int r:A[i])for(int u:B[10-i])
        witness+=absent[group_id[i][10-i]+r*f[10-i]+u][21];
    check(witness==2089);
    cout<<"boundary 20314 523140 21 "<<witness<<endl;
}
