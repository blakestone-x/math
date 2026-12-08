#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <numeric>
#include <vector>
#include <unordered_set>
using U=uint64_t;
int m,ds,arr[7];
U bs[129][129];
std::unordered_set<U> primers;
uint64_t leaves, nodes[9];
bool rank_zero() {
  const int p=67;
  int from[65],to[65],bas[6][6]{};
  bool occ[6]{};
  std::fill(from,from+65,-1);
  int rank=0;
  auto add=[&](int *q){
    for(int k=0;k<6;k++)if(q[k]){
      if(occ[k]){
        int b=q[k];
        for(int l=k;l<6;l++)q[l]=(q[l]+p*p-b*bas[k][l])%p;
      }else{
        int inv=1;
        for(int b=q[k],a=p-2;a;a>>=1,b=b*b%p)if(a&1)inv=inv*b%p;
        if(inv<0)inv+=p;
        for(int l=k;l<6;l++)bas[k][l]=(q[l]*inv+p*p)%p;
        occ[k]=true;rank++;break;
      }
    }
    return rank==6;
  };
  for(int i=0;i<7;i++) for(int j=i+1;j<7;j++) {
    int d=arr[j]-arr[i],u=j,v=i;
    if(2*d>m){d=m-d;std::swap(u,v);}
    if(from[d]<0){
      from[d]=u;to[d]=v;
      if(2*d==m){
        int q[6]{};
        if(u)q[u-1]+=2;if(v)q[v-1]-=2;
        if(add(q))return true;
      }
      continue;
    }
    int q[6]{};
    if(u)q[u-1]++;if(v)q[v-1]--;
    if(from[d])q[from[d]-1]--;if(to[d])q[to[d]-1]++;
    if(add(q))return true;
  }
  return false;
}
void dfs(int n,int lo,U used){
  nodes[n]++;
  if(n==7){
    if(__builtin_popcountll(used)!=8)return;
    int g=m;
    for(int j=1;j<7;j++)g=std::gcd(g,arr[j]);
    if(g!=1)return;
    if(rank_zero()){primers.insert(used);leaves++;}
    return;
  }
  const int hi=m-(7-n)*ds;
  for(int x=lo;x<=hi;x++){
    U u=used;
    int j=0;
    for(;j<n;j++){
      U b=bs[x][arr[j]];
      if(!b)break;
      u|=b;
      if(__builtin_popcountll(u)>8)break;
    }
    if(j==n){
      arr[n]=x;
      dfs(n+1,x+ds,u);
    }
  }
}
int main(int argc,char**argv){
  const int lo=argc>=2?atoi(argv[1]):16, hi=argc>=3?atoi(argv[2]):64;
  if(lo<16||hi>64||hi<lo)return 1;
  for(int mm=lo;mm<=hi;mm++){
    m=mm;primers.clear();leaves=0;std::fill(nodes,nodes+9,0);
    for(ds=1;ds<=m/7;ds++){
      if(m%ds)continue;
      for(int i=0;i<m;i++)for(int j=0;j<m;j++){
        int k=abs(i-j);
        k=std::min(k,m-k);
        bs[i][j]=(k&&2*k<=m&&std::gcd(k,m)>=ds)?(U(1)<<(k-1)):0;
      }
      arr[0]=0;arr[1]=ds;
      dfs(2,2*ds,U(1)<<(ds-1));
    }
    std::unordered_set<U> geometric;
    for(U s:primers)for(int u=1;u<m;u++)if(std::gcd(u,m)==1){
      U t=0;
      for(int i=1;i<=m/2;i++)if(s&(U(1)<<(i-1))){
        int d=(i*u)%m;
        d=std::min(d,m-d);
        t|=U(1)<<(d-1);
      }
      geometric.insert(t);
    }
    printf("%d %llu %zu %zu",m,(unsigned long long)leaves,primers.size(),geometric.size());
    for(int n=2;n<=8;n++)printf(" %llu",(unsigned long long)nodes[n]);
    puts("");fflush(stdout);
    std::vector<U> pal(geometric.begin(),geometric.end());std::sort(pal.begin(),pal.end());
    for(U s:pal){
      printf("P %d",m);
      for(int i=1;i<=m/2;i++)if(s&(U(1)<<(i-1)))printf(" %d",i);
      puts("");
    }
    fflush(stdout);
  }
}
