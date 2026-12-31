#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
using H=array<ll,20>;
int n, p[20],k[20],w[20],inv[20],ids[20],idw[20];
uint32_t adj[20];
int cycles(int *s,int *id,int offset){
 uint32_t seen=0;
 for(int i=0;i<n;i++)if(!(seen>>i&1)){
   int j=i;do{seen|=1u<<j;id[j]=offset;j=s[j];}while(j!=i);
   ++offset;
 }
 return offset;
}
H histogram(const vector<int>&part){
 n=accumulate(part.begin(),part.end(),0);
 int off=0;
 for(int len:part){for(int i=off;i<off+len;i++)p[i]=(i+1==off+len?off:i+1);off+=len;}
 iota(k,k+n,0);H h{};
 int target=n+2-(int)part.size();
 do{
  int b=cycles(k,ids,0);
  for(int i=0;i<n;i++)inv[k[i]]=i;
  for(int i=0;i<n;i++)w[i]=inv[p[i]];
  int v=cycles(w,idw,b);
  if(v!=target)continue;
  fill(adj,adj+v,0);
  for(int i=0;i<n;i++){adj[ids[i]]|=1u<<idw[i];adj[idw[i]]|=1u<<ids[i];}
  uint32_t all=(1u<<v)-1;
  int diameter=0;bool ok=true;
  for(int i=0;i<v;i++){
    uint32_t seen=1u<<i,front=seen;int d=0;
    while(seen!=all){
      uint32_t next=0;while(front){int u=countr_zero(front);front&=front-1;next|=adj[u];}
      front=next&~seen;if(!front){ok=false;break;}seen|=front;++d;
    }
    if(!ok)break;diameter=max(diameter,d);
  }
  if(ok)h[diameter]++;
 }while(next_permutation(k,k+n));
 return h;
}
void parts(int rem,int lo,vector<int>&p,vector<vector<int>>&res){
 if(!rem){res.push_back(p);return;}
 for(int i=lo;i<=rem;i++){p.push_back(i);parts(rem-i,i,p,res);p.pop_back();}
}
ll fact(int n){ll x=1;for(int i=2;i<=n;i++)x*=i;return x;}
ll binom(int n,int k){ll x=1;for(int i=1;i<=k;i++)x=x*(n-k+i)/i;return x;}
ll predicted(const vector<int>&p){
 int n=accumulate(p.begin(),p.end(),0), f=p.size(),v=n+2-f;
 // fixed face permutation histogram count = rooted map count * centralizer / n
 // = 2 (n-1)! prod_c [c*binom(2c-1,c)]^{d_c} / v!
 __int128 num=2*(__int128)fact(n-1);
 for(int c:p)num*=c*binom(2*c-1,c);
 if(num%fact(v))abort();return num/fact(v);
}
void printpart(const vector<int>&p){for(int k:p)cout<<k<<',';}
int main(int argc,char**argv){
 int maxn=argc>1?atoi(argv[1]):10;
 map<vector<int>,H> hist;
 long long comparisons=0, failures=0, totalmaps=0, profiles=0;
 for(int n=2;n<=maxn;n++){
  vector<vector<int>> ps;vector<int> tmp;parts(n,2,tmp,ps);
  for(auto &p:ps){
   H h=histogram(p);hist[p]=h;auto N=accumulate(h.begin(),h.end(),0LL);
   if(N!=predicted(p)){cout<<"ENUM ERROR ";printpart(p);cout<<" got "<<N<<" expected "<<predicted(p)<<endl;return 1;}
   totalmaps+=N;profiles++;
   cout<<"PROFILE ";printpart(p);cout<<" N="<<N<<" H=";for(int d=1;d<=n;d++)if(h[d])cout<<d<<':'<<h[d]<<',';cout<<endl;
   for(int i=0;i<(int)p.size();i++)for(int j=i+1;j<(int)p.size();j++){
    vector<int> q;for(int k=0;k<(int)p.size();k++)if(k!=i&&k!=j)q.push_back(p[k]);q.push_back(p[i]+p[j]-1);sort(q.begin(),q.end());
    const H& k=hist.at(q);ll M=accumulate(k.begin(),k.end(),0LL),a=0,b=0;
    for(int d=0;d<20;d++){a+=h[d];b+=k[d];comparisons++;if((__int128)a*M<(__int128)b*N){failures++;cout<<"FAIL ";printpart(p);cout<<" -> ";printpart(q);cout<<" d="<<d<<" "<<a<<"/"<<N<<" < "<<b<<"/"<<M<<endl;}}
   }
  }
  cout<<"CHECKPOINT "<<n<<" PROFILES "<<profiles<<" FIXED_MAPS "<<totalmaps<<" COMPARISONS "<<comparisons<<" FAILURES "<<failures<<endl;
 }
}

