#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <utility>
using namespace std;
using I = int64_t;
constexpr int LIMIT=50000000;
int jacobi(int a,int b){
  int s=1;
  while(a){
    while(!(a&1)){
      a/=2;
      int r=b&7;
      if(r==3||r==5) s=-s;
    }
    swap(a,b);
    if((a&3)==3&&(b&3)==3)s=-s;
    a%=b;
  }
  return b==1?s:0;
}
int inverse(int a,int p){
  I r=p,s=a,x=0,y=1;
  while(s){
    I q=r/s;
    I t=r-q*s;r=s;s=t;
    t=x-q*y;x=y;y=t;
  }
  return (int)((x+p)%p);
}
bool lehmer(int x,int p){return ((x^inverse(x,p))&1)!=0;}
int modpow(int a,int n,int p){
  I r=1,b=a;
  while(n){
    if(n&1)r=r*b%p;
    b=b*b%p; n>>=1;
  }
  return (int)r;
}
vector<int> factors(int n){
  vector<int> f;
  for(int d=2; I(d)*d<=n;d++)if(n%d==0){f.push_back(d);while(n%d==0)n/=d;}
  if(n>1)f.push_back(n);
  return f;
}
bool nonprimitive(int x,int p,const vector<int>& f){
  for(int d:f)if(modpow(x,(p-1)/d,p)==1)return true;
  return false;
}
template<class Pred> int pair_start(int p,Pred pred){
  bool prev=false;
  for(int a=1;a<p;a++){
    bool now=pred(a);
    if(prev&&now)return a-1;
    prev=now;
  }
  return 0;
}
int main(){
  vector<bool> composite(LIMIT,false);
  for(int i=2;I(i)*i<LIMIT;i++)if(!composite[i])
    for(I j=I(i)*i;j<LIMIT;j+=i)composite[(int)j]=true;
  int prime_count=0,sq_fail=0,lnpr_fail=0,max_sq_start=0,max_sq_prime=0;
  vector<vector<int>> missing(16);
  vector<int> exceptions;
  uint64_t checksum=14695981039346656037ULL;
  for(int p=3;p<LIMIT;p+=2)if(!composite[p]){
    prime_count++;
    unsigned mask=0;
    int prev=-1;
    for(int x=1;x<p;x++){
      int cur=(jacobi(x,p)==1?2:0)+(lehmer(x,p)?1:0);
      if(prev>=0)mask|=1u<<(4*prev+cur);
      if(mask==65535u) break;
      prev=cur;
    }
    for(int j=0;j<16;j++)if(!(mask&(1u<<j)))missing[j].push_back(p);
    int a=pair_start(p,[&](int x){return jacobi(x,p)==1 && lehmer(x,p);});
    if(a){
      if(a>max_sq_start){max_sq_start=a;max_sq_prime=p;}
    } else {
      sq_fail++;
      auto f=factors(p-1);
      a=pair_start(p,[&](int x){return lehmer(x,p)&&nonprimitive(x,p,f);});
      cout<<"no square pair "<<p<<" LNPR start "<<a<<"\n";
      if(!a){lnpr_fail++; exceptions.push_back(p);}
    }
    checksum ^= (uint64_t)p;checksum*=1099511628211ULL;
    checksum ^= (uint64_t)a;checksum*=1099511628211ULL;
  }
  cout<<"Odd primes tested "<<prime_count<<"\nSquare-pair failures "<<sq_fail<<"\nLNPR-pair failures "<<lnpr_fail<<"\nMax square witness start "<<max_sq_start<<" at "<<max_sq_prime<<"\nChecksum "<<checksum<<"\nExceptions:";
  for(auto p:exceptions)cout<<" "<<p;
  cout<<"\n";
  for(int j=0;j<16;j++){
    cout<<"Missing pattern "<<j/4<<"->"<<j%4<<":";
    for(int p:missing[j])cout<<" "<<p;
    cout<<"\n";
  }
}
