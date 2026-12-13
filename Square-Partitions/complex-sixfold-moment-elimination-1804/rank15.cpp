/*
 Independent certificate for the six-moment obstruction.
 Derive homogeneous C_j by inverse COSINE SERIES (no copied coefficient tables).
 Set u_j=v_(j+1)-v_j cyclically, v_0=0 to impose sum u_j=0.
 In five variables, degree-15 Macaulay matrix of C_2..C_6 cyclic sums.
 Compile with g++ -O3 -std=c++17 -o rank15 rank15.cpp; run ./rank15.
*/
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
#include <utility>
#include <cstdint>
using namespace std;
constexpr int p=101;
using U=uint32_t;
int mod(int a){a%=p;return a<0 ? a+p:a;}
int inv(int a){for(int i=1;i<p;i++) if(mod(i*a)==1)return i; assert(false);return 0;}
using Poly=map<U,int>;
Poly sum(Poly x,const Poly&y,int b=1){
 for(auto [t,c]:y)if(!(x[t]=mod(x[t]+b*c)))x.erase(t);
 return x;
}
Poly mul(const Poly &x,const Poly &y){
 Poly z;
 for(auto [t,a]:x)for(auto [s,b]:y)z[t+s]=mod(z[t+s]+a*b);
 for(auto it=z.begin();it!=z.end();)
   if(!it->second)it=z.erase(it);else ++it;
 return z;
}
Poly num(int t){return {{0,mod(t)}};}
using Ser=array<Poly,7>;
Ser prod(const Ser&x,const Ser&y){
 Ser out;
 for(int i=0;i<=6;i++)for(int j=0;j+i<=6;j++)out[i+j]=sum(out[i+j],mul(x[i],y[j]));
 return out;
}
Ser invroot(const Poly&X){
 Ser b; b[0]=num(1);
 for(int i=1;i<=6;i++)b[i]=mul(mul(b[i-1],X),num((2*i-1)*inv(2*i)));
 return b;
}
Ser angle(const Poly&x,const Poly&y){
 Ser rhs=prod(invroot(x),invroot(y));
 Poly xy=sum(x,y);
 for(int i=6;i>=1;i--)rhs[i]=sum(rhs[i],mul(xy,rhs[i-1]),-1);
 // 2cos(pi/3 + B/sqrt(3)) = cos(B/sqrt(3)) - sqrt(3) sin(B/sqrt(3)).
 int coef[]={1,-1,-inv(6),inv(18),inv(216),-inv(1080),-inv(19440)};
 Ser b;
 for(int k=1;k<=6;k++){
   Poly w=sum({},rhs[k],-1);
   Ser term=b;
   for(int r=2;r<=k;r++){term=prod(term,b);w=sum(w,term[k],coef[r]);}
   b[k]=w;
 }
 return b;
}
vector<U> mons(int t,int n=5){
 if(n==1)return {U(t)};
 vector<U> out;
 for(int i=0;i<=t;i++)for(U w:mons(t-i,n-1))out.push_back(w+(U(i)<<(5*(n-1))));
 return out;
}
int main(){
 array<Poly,6> v,u;
 for(int i=1;i<=5;i++)v[i]={{1u<<(5*(i-1)),1}};
 for(int i=0;i<6;i++)u[i]=sum(v[(i+1)%6],v[i],-1);
 Ser M;
 for(int i=0;i<6;i++){
   Ser r=angle(u[i],u[(i+1)%6]);
   for(int j=1;j<=6;j++)M[j]=sum(M[j],r[j]);
 }
 assert(M[1].empty());
 const auto mon=mons(15);const int n=mon.size();
 assert(n==3876);
 map<U,int> idx;for(int i=0;i<n;i++)idx[mon[i]]=i;
 // Rows below are exact in F_101. Byte entries, integer products <= 10100.
 vector<vector<uint8_t>> piv(n);
 int rank=0,nrow=0;
 for(int j=2;j<=6;j++){
   auto list=mons(15-j);
   for(U t:list){
     nrow++;
     vector<uint8_t> a(n);
     for(auto [m,c]:M[j])a[idx.at(t+m)]=c;
     for(int l=n-1;l>=0;l--){
       if(!a[l])continue;
       if(piv[l].empty()){
         const int q=inv(a[l]);
         for(int i=0;i<=l;i++)a[i]=(a[i]*q)%p;
         piv[l]=move(a);rank++;break;
       }
       const int q=p-a[l];
       for(int i=0;i<=l;i++)a[i]=(a[i]+q*piv[l][i])%p;
     }
   }
   cout << "through degree "<<j<<": "<<nrow<<" rows, rank "<<rank<<" of "<<n<<endl;
 }
 if(nrow!=7281 || rank!=n-2) return 1;
 cout << "PASS: quotient dimension over C at most 2 in degree 15" << endl;
}
