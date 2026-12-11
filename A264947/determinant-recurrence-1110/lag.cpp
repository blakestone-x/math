// g++ -O3 -std=c++17 lag.cpp -lgmpxx -lgmp -o lag
#include <array>
#include <algorithm>
#include <map>
#include <iostream>
#include <stdexcept>
#include <gmpxx.h>
using namespace std;
using C=array<int,4>;
using Poly=map<C,mpz_class>;
Poly P[5][5];
int main(int argc,char**argv){
    const int N=argc<2?83:stoi(argv[1]);
    map<C,mpz_class> R[5][5];
    R[0][4][C{}]=1;
    for(int n=1;n<=4;n++)
        for(int k=0;k<5;k++)for(auto &[q,z]:R[n-1][k])
            for(int i=0;i<4;i++)if(i!=k){ C r=q;r[i]++;R[n][i][r]+=z; }
    for(int n=0;n<=4;n++)for(int d=0;d<=n;d++){
        for(int i=0;i<5;i++)for(int j=0;j<5;j++)
            for(auto &[x,z]:R[n][i])for(auto &[y,w]:R[n-d][j]){
                C q;for(int k=0;k<4;k++)q[k]=x[k]+y[k];
                if(is_sorted(q.begin(),q.end()))P[n][d][q]+=z*w;
            }
    }
    for(int n=1;n<=N;n++){
        if(n>4)for(int d=4;d>=0;d--){
            auto &out=P[n%5][d];out.clear();
            int total=2*n-d, hi=(n+1)/2+(n-d+1)/2;
            for(int i=0;i<=total/4;i++)
              for(int j=i;j<=(total-i)/3;j++)
                for(int k=max(j,total-i-j-hi);k<=(total-i-j)/2;k++){
                    C q{i,j,k,total-i-j-k};
                    mpz_class &v=out[q];
                    for(int mask=3;mask<16;mask++){
                        int s=__builtin_popcount(mask);
                        if(s<2)continue;
                        C r=q;for(int a=0;a<4;a++)r[a]-=mask>>a&1;
                        sort(r.begin(),r.end());
                        if(r[0]<0)continue;
                        auto &source=P[(n-min(s,d))%5][abs(s-d)];
                        auto it=source.find(r);
                        if(it!=source.end())v+=(s-1)*it->second;
                    }
                }
        }
        mpz_class answer=0;
        auto &poly=P[n%5][0];
        for(auto &[q,z]:poly)if(q[3]<=n){
            C r{n-q[3],n-q[2],n-q[1],n-q[0]};
            int mult=1;
            C u=q;while(next_permutation(u.begin(),u.end()))mult++;
            auto it=poly.find(r);
            if(it!=poly.end())answer+=z*it->second*mult;
        }
        if(answer%24!=0)throw runtime_error("normalization");
        cout<<n<<" "<<answer/24<<endl;
    }
}
