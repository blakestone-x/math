// Independent finite tests of exact verify.cpp routines. Not a proof by sampling.
#include <bitset>
#include <vector>
#define main uncalled_original_entry
#include "verify.cpp"
#undef main

constexpr int ACOUNT = 13;
using Flags = bitset<1300>; // 13 choose 8 = 1287
struct Dmd { I v; Flags cert; };
void stress_hit(){
    int atoms[ACOUNT] = {1,2,3,4,5,6,7,8,12,18,24,48,56};
    vector<int> admiss;
    for(int m=0;m<(1<<ACOUNT);m++){
        if(__builtin_popcount(unsigned(m))!=8)continue;
        int prev=0;bool ok=true;
        for(int i=0;i<ACOUNT;i++)if(m>>i&1){
            if(prev && atoms[i]>4*prev) ok=false;
            prev=atoms[i];
        }
        if(ok && 4*prev>=64)admiss.push_back(m);
    }
    assert(admiss.size()<=1300);
    vector<Dmd> v;
    for(int i=0;i<ACOUNT;i++)for(int j=i;j<ACOUNT;j++)for(int t=1;t<=2;t++){
        Dmd d{I(atoms[i]*(S/64),atoms[j]*(S/64)),Flags{}};
        d.v.cost=t;
        int a=(2<<j)-(1<<i);
        for(size_t k=0;k<admiss.size();k++){
            if(__builtin_popcount(unsigned(admiss[k]&a))>=t)d.cert.set(k);
        }
        v.push_back(d);
    }
    long long trials=0,true_rows=0;
    for(size_t i=0;i<v.size();i++) for(size_t j=i;j<v.size();j++){
        auto partial=v[i].cert&v[j].cert;
        for(size_t k=j;k<v.size();k++){
            ++trials;
            if((partial&v[k].cert).none())continue;
            ++true_rows;I slots[]={v[i].v,v[j].v,v[k].v};
            assert(fit(slots,3));
        }
    }
    printf("palettes %zu demand triples %lld feasible %lld\n",admiss.size(),trials,true_rows);
}
long long ctuple[5];
void stress_bins(int count,int index=0,int low=0){
    static int digits[4]={};
    if(index<count){
        for(int i=low;i<16;i++){digits[index]=i;stress_bins(count,index+1,i);}
        return;
    }
    ++ctuple[count];
    D2=I(5*S/4,5*S/4);
    for(int q:{14,15}){
        Cover c;c.collect=true;need=q;na=21-q;c.k=8-count;c.n=63;
        for(int j=0;j<c.k;j++)c.known[j]=I((j+1)*(S/65536),(j+1)*(S/65536));
        // Place one squared contact strictly inside each requested closed bin.
        L radius[4]={};
        for(int j=0;j<count;j++){
            for(int r=1;r<32;r++)
                if(digits[j]*64<r*r && r*r<(digits[j]+1)*64)radius[j]=r*(S/32);
            assert(radius[j]);
        }
        for(int r=0;r<need;r++){
            for(int h=0;h<na;h++){
                L d=h<2?(count?radius[(r+h)%count]:S/256):S;
                c.A[h]={I(d,d),0};
            }
            // Record two distinct candidate squares under each rectangle id.
            for(int z=0;z<2;z++){
                assert(!c.record({I(0,z),0},4*r));
                auto &row=c.cells[c.nc-1];
                assert(row.len==(count?2:0));
                for(int h=0;h<row.len;h++)assert(row.forced[h]==(1u<<digits[(r+h)%count]));
            }
        }
        assert(c.replay()); // one common tuple must support all IDs
        c.nc-=2;
        assert(!c.replay()); // duplicate records cannot replace one lost ID
    }
}
int main(){
    stress_hit();
    for(int k=0;k<=4;k++)stress_bins(k);
    printf("shared tuple rows for each of q=14,15:");
    for(long long v:ctuple)printf(" %lld",v);
    puts("");
    D2=I(5*S/4,5*S/4);na=6;need=15;
    for(int radius:{1,2,3}){
        Cover c;c.collect=true;c.k=0;c.n=1;
        for(int h=0;h<na;h++)c.A[h]={h<2?I(radius*(S/4),radius*(S/4)):I(1),0};
        assert(!c.record({0,0},0));
        const auto &row=c.cells[0];assert(row.len==2);
        unsigned both=3u<<(radius*radius-1);
        assert(row.forced[0]==both&&row.forced[1]==both);
    }
    puts("common squared-bin endpoints: 1/16 4/16 9/16");
}
