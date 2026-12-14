#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=std::uint64_t;
using Row=std::array<int,51>;
struct Eq {U mask; Row row;};
std::vector<Eq> through[49];
bool hit[49]; Row basis[49]; int stack[49],rk;
int target; long long count[8],pass[8],qn;
int pop[128];
int inv[7]={0,1,4,5,2,3,6};

bool good(int i,int j){
 int x=i%7-j%7,y=i/7-j/7,c=(x*x+y*y)%7;
 if(c!=1&&c!=2&&c!=4)return false;
 return target==30 || !(c==1 && (!x||!y));
}

void prepare(){
 for(auto& v:through)v.clear();
 int rel=0;
 for(int i=0;i<49;i++)for(int j=i+1;j<49;j++)
  for(int k=i+1;k<49;k++){
   if(k==j || !good(i,k))continue;
   int a=i%7+j%7-k%7,b=i/7+j/7-k/7;
   int l=(a+7)%7 + 7*((b+7)%7);
   if(l<=k || l==j || !good(i,l))continue;
   if(((k%7-i%7)*(l/7-i/7)-(k/7-i/7)*(l%7-i%7))%7==0)continue;
   Eq e{};
   e.mask=(1ull<<i)|(1ull<<j)|(1ull<<k)|(1ull<<l);
   e.row[i]=e.row[j]=1;e.row[k]=e.row[l]=6;
   e.row[49]=((a-l%7)/7+7)%7;
   e.row[50]=((b-l/7)/7+7)%7;
   for(int p:{i,j,k,l})through[p].push_back(e);
   ++rel;
  }
 std::cout<<"equations "<<rel<<std::endl;
}
bool push(Row r) {
 for(int j=0;j<49;++j){
  int q=r[j];if(!q)continue;
  if(!hit[j]){
   for(int i=j;i<51;i++)r[i]=r[i]*inv[q]%7;
   basis[j]=r;hit[j]=true;stack[rk++]=j;
   return true;
  }
  for(int i=j+1;i<51;i++)r[i]=(r[i]+42-q*basis[j][i])%7;
 }
 return !r[49]&&!r[50];
}

bool check(U S,int v){
 for(const auto& p:through[v])if((p.mask&S)==p.mask){
   ++qn;
   if(!push(p.row))return false;
 }
 return true;
}
void solve(int d,int n,int last,int prev,U S,int Ys){
 assert(n<target);
 if(d==7)return;
 int need=(target-n+6-d)/(7-d);
 for(int z=need;z<=last;z++)for(int y=0;y<7;++y){
  if(Ys>>y&1)continue;
  if(d==0&&y!=0)continue;
  if(d>0&&z==last&&y<prev)continue;
  for(int T=1;T<128;T++){
   if(pop[T]!=z)continue;
   if(!d){
    bool ok=true;
    for(int i=1;i<7;i++)if(((T<<i|T>>(7-i))&127)<T)ok=false;
    if(!ok)continue;
   }
   ++count[d+1];
   int old=rk;
   bool ok=true;U H=S;
   for(int x=0;x<7&&ok;x++)if(T>>x&1){
    int j=7*y+x;H|=1ull<<j;
    ok=check(H,j);
   }
   if(ok){
    ++pass[d+1];
    solve(d+1,n+z,z,y,H,Ys|(1<<y));
   }
   while(rk>old)hit[stack[--rk]]=false;
  }
 }
}
int main(){
#ifdef NDEBUG
 return 2;
#endif
 for(int i=0;i<128;i++)pop[i]=__builtin_popcount((unsigned)i);
 for(int b:{30,32}){
  target=b;
  std::fill(count,count+8,0);std::fill(pass,pass+8,0);qn=0;
  prepare();solve(0,0,7,0,0,0);
  assert(!rk);
  for(int j=1;j<=7;j++) std::cout<<target<<" "<<j<<" "<<count[j]<<" "<<pass[j]<<std::endl;
  std::cout<<"eliminations "<<qn<<std::endl;
 }
}
