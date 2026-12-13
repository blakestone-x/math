// Independent 2346 census, using physical vertices and original compositions.
// g++ -O3 -std=c++20 audit_rows.cpp -o audit_rows
#include <algorithm>
#include <cassert>
#include <bit>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
#include <array>
using namespace std;
#ifdef NDEBUG
#error enable assertions
#endif
using M=unsigned;
M bit(int a){assert(a>=0&&a<21);return 1u<<a;}
int t,N,S,a,T,H,leftMode,rightMode;
M A;
int prevV[21],nextV[21],junction[21],owner[21],num[21],base;
M diam[21],unit[21],witness[21],supp[21],ctrl[21],high[21],cand[21];
int row[21][9],len[21],where[21];
using Pair=pair<int,int>;
set<array<int,4>> used;
long long original,compressed,pre,post,erat,subs,one,exceptions; int best;
void join(M* x,int i,int j){x[i]|=bit(j);x[j]|=bit(i);}
void chart(int n){
    Pair pairs[211]; int L=0,del=0;
    for(int i=0;i<n;i++) for(M b=cand[i]&(bit(i)-1);b;b&=b-1){
        int j=countr_zero(b);
        if(!(cand[j]&bit(i)))continue;
        if(i<=t && i-j==5 && t>=7)++del;
        else pairs[L++]={i,j};
    }
    best=max(best,L);
    if(L+del>=22)++pre;
    if(L<22)return;
    ++post;
    assert(leftMode>=2&&rightMode>=2&&L<=23&&5<=t&&t<=9);
    if(L==23)++erat;
    int E[2]={leftMode==2?N:S,rightMode==2?N:S};
    int F[2]={E[0]==N?H:T,E[1]==N?0:1};
    int mode=int(E[0]==S)+2*int(E[1]==S);
    if(t==5)assert(mode==1||mode==2);
    for(int skip=L==23?0:-1;skip<(L==23?23:0);++skip){
        ++subs;
        int erase=0;
        M to[21]{};
        for(int z=0;z<L;++z)if(z!=skip)join(to,pairs[z].first,pairs[z].second);
        for(int q=0;q<2;++q)if(!(to[E[q]]&bit(F[q]))){
            assert(!erase && (t==7||t==8) && E[0]==E[1] && L==23);
            erase=1+q;
        }
        if(erase)++exceptions;
        int mask=0;
        for(int x=base;x<n;++x){
            int c=owner[x];
            if(2<=c&&c<=t-2&&(to[x]&bit(c-2))&&(to[x]&bit(c+2)))mask|=1<<(c%2);
        }
        assert(mask);
        if(mask<3){++one;assert(t<=6);}
        used.insert({t,mode,mask,erase});
    }
}
void evaluate(unsigned profile){
    ++compressed;
    int n=base;
    for(int k=0;k<a;++k){
        num[k]=profile%3;profile/=3;
        where[k]=n;
        for(int j=0;j<num[k];++j){
            owner[n]=k; supp[n]=bit(k);ctrl[n]=0;
            for(int h:{prevV[k],k})if(junction[h]<0)ctrl[n]|=witness[h];
            ++n;
        }
    }
    assert(n<=21);
    M all=(1u<<n)-1;
    for(int i=0;i<a;++i)high[i]=unit[i]|diam[i];
    for(int x=a;x<n;++x){
        high[x]=supp[x];
        for(M b=supp[x];b;b&=b-1)high[countr_zero(b)]|=bit(x);
    }
    // Start with every different pair of sites not at one or diameter.
    for(int i=0;i<n;++i)cand[i]=all&~(high[i]|bit(i));
    // Flanking works directly by adjacency to high actives.
    for(int j=0;j<a;++j){
        M neigh=bit(prevV[j])|bit(nextV[j]);
        for(int i=0;i<n;++i)if(!(high[i]&neigh))cand[i]&=~bit(j);
    }
    for(int i=a;i<n;++i)for(int j=a;j<n;++j)if(!(ctrl[i]&supp[j]))cand[i]&=~bit(j);
    // For each pair (center, target), filter the WHOLE unit row directly.
    for(int i=0;i<a;++i){
        int p=prevV[i],q=nextV[i],r=0;
        M first=unit[i]&diam[p],last=unit[i]&diam[q];
        assert(popcount(first)<=1&&popcount(last)<=1&&!(first&last)&&(first|last)==unit[i]);
        int* w=row[i];
        if(first)w[r++]=countr_zero(first);
        if(junction[p]>=0)w[r++]=junction[p];
        for(int j=0;j<num[i];++j)w[r++]=where[i]+j;
        if(junction[i]>=0)w[r++]=junction[i];
        if(last)w[r++]=countr_zero(last);
        assert(r<9&&r==popcount(high[i]^diam[i]));
        if(r<2)continue;
        for(int j=0;j<n;++j){
            M c=cand[j]&(high[i]^diam[i]);
            if(!c)continue;
            int m=0,h=r-1;
            while(m<r && (high[j]&bit(w[m])))++m;
            while(h>=m && (high[j]&bit(w[h])))--h;
            assert(m<=h);
            M valid=(j==p?0:bit(w[h]))|(j==q?0:bit(w[m]));
            cand[j]&=~(c&~valid);
        }
    }
    chart(n);
}
unordered_set<unsigned> seen;
void split(int k,int rest,unsigned value){
    if(k<0){
        assert(rest==0);++original;
        if(seen.insert(value).second)evaluate(value);
        return;
    }
    for(int j=k?0:rest;j<=rest;++j)split(k-1,rest-j,3*value+min(j,2));
}
void setup(){
    N=t+1;S=t+2;a=t+3;T=t-t%2;H=t-1+t%2;A=(1u<<a)-1;
    vector<int> cycle;
    for(int i=0;i<=t;i+=2)cycle.push_back(i);
    cycle.push_back(N);
    for(int i=1;i<=t;i+=2)cycle.push_back(i);
    cycle.push_back(S);
    for(int i=0;i<a;++i){
        int v=cycle[i];
        prevV[v]=cycle[(i+a-1)%a]; nextV[v]=cycle[(i+1)%a];
        diam[v]=unit[v]=witness[v]=0;junction[v]=-1;
    }
    for(int i=0;i<t;++i)join(diam,i,i+1);
    join(diam,N,S);
    for(int i=0;i<=t-3;++i)join(unit,i,i+3);
    base=a;
    auto jump=[](int u,int v,int mode,int cN,int cS){
        if(mode!=2)join(unit,N,cN);
        if(mode!=3)join(unit,S,cS);
        M both=bit(N)|bit(S)|bit(cN)|bit(cS);
        for(int f:{u,v}){
            M side=bit(f)|bit(nextV[f]);
            witness[f]=mode>=2?both:(both^side);
            if(mode>=2||f==(mode?v:u)){
                junction[f]=base;supp[base]=side;ctrl[base]=witness[f];++base;
            }
        }
    };
    jump(T,H,leftMode,H,T);
    jump(N,S,rightMode,0,1);
    for(int i=0;i<a;++i){
        M hi=unit[i]|diam[i];
        assert(!(unit[i]&diam[i])&&!(hi&(bit(prevV[i])|bit(nextV[i]))));
        int blocks=0;
        for(int j=0;j<a;++j)blocks+=((hi&bit(j))&&!(hi&bit(prevV[j])));
        assert(blocks==1);
        if(!witness[i]){witness[i]=diam[i]&diam[nextV[i]];assert(popcount(witness[i])==1);}
    }
    seen.clear();split(a-1,21-base,0);
}
int main(){
    cout<<"Only one physical reading per symmetry orbit; ledger counts are twice these.\n";
    cout<<"t original compressed raw kept max23_or_less cost23 subsets parity1only exceptions\n";
    for(t=4;t<=11;++t){
        original=compressed=pre=post=best=erat=subs=one=exceptions=0;
        for(leftMode=0;leftMode<4;++leftMode)for(rightMode=0;rightMode<4;++rightMode)setup();
        cout<<t<<" "<<original<<" "<<compressed<<" "<<pre<<" "<<post<<" "<<best<<" "<<erat<<" "<<subs<<" "<<one<<" "<<exceptions<<endl;
    }
    cout<<"Actual needed charts by (t,mode,parity,omission): "<<used.size()<<"\n";
    for(auto z:used)cout<<z[0]<<":"<<z[1]<<z[2]<<z[3]<<" ";
    cout<<"\n";
}
