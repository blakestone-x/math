// g++ -O3 -std=c++17 balanced.cpp -lgmpxx -lgmp -o balanced
// ./balanced 128 > terms.txt
#include <algorithm>
#include <array>
#include <iostream>
#include <map>
#include <cstdlib>
#include <stdexcept>
#include <gmpxx.h>
using C=std::array<int,4>;
struct State {
    mpz_class total, row[4], last[10];
};
int ix(int a,int b){ if(a>b)std::swap(a,b);return a*(9-a)/2+b-a; }
int mult(C q){
    int m=24;
    for(int i=0;i<4;i++){int s=1; while(i+1<4 && q[i]==q[i+1]){s++; i++; m/=s;}}
    return m;
}
int main(int argc,char**argv){
    int N=argc>1?std::stoi(argv[1]):80;
    std::map<C,State> prev,cur;
    prev[C{0,0,0,0}].total=1;
    for(int n=1;n<=N;n++){
        const int hi=n+n%2;
        for(int a=0;a<=n/2;a++)
          for(int b=std::max(a,2*n-a-2*hi);b<=(2*n-a)/3;b++)
            for(int c=std::max(b,2*n-a-b-hi);2*c<=2*n-a-b;c++){
                C q={a,b,c,2*n-a-b-c};
                State &s=cur[q];
                for(int i=0;i<4;i++) for(int j=i;j<4;j++){
                    C p=q; p[i]--;p[j]--;
                    if(p[i]<0||p[j]<0)continue;
                    C z={0,1,2,3};
                    for(int k=1;k<4;k++)
                        for(int l=k;l>0&&p[z[l]]<p[z[l-1]];l--)std::swap(z[l],z[l-1]);
                    C x;int r=-1,h=-1;
                    for(int k=0;k<4;k++){
                        x[k]=p[z[k]];
                        if(z[k]==i)r=k;
                        if(z[k]==j)h=k;
                    }
                    auto it=prev.find(x); if(it==prev.end())continue;
                    const State &u=it->second;
                    auto &v=s.last[ix(i,j)];
                    v=u.total-u.row[r]-u.row[h]+u.last[ix(r,h)];
                    s.row[i]+=v;
                    if(i!=j)s.row[j]+=v;
                }
                for(auto &v:s.row)s.total+=v;
            }
        mpz_class count=0;
        for(auto &[q,s]:cur) if(q[3]<=n){
            C z={n-q[3],n-q[2],n-q[1],n-q[0]};
            count+=mult(q)*s.total*cur.at(z).total;
        }
        if(count%24!=0)throw std::runtime_error("color normalization");
        std::cout<<n<<" "<<count/24<<std::endl;
        prev.swap(cur);cur.clear();
    }
}
