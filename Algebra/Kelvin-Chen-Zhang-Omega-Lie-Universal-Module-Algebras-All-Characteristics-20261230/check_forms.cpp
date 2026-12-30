#include <cstdio>
#include <cstdint>
#include <array>
using namespace std;
int idx[4][4]={{-1,0,1,2},{0,-1,3,4},{1,3,-1,5},{2,4,5,-1}};
int br(int a,int b,const int v[6]){int z=0;for(int i=0;i<4;i++)if(a>>i&1)for(int j=0;j<4;j++)if(i!=j&&(b>>j&1))z^=v[idx[i][j]];return z;}
int main(){int w[6]={1,0,0,0,0,1};for(int typ=2;typ<=4;typ+=2){w[5]=(typ==4);long long cnt=0, mul=0,weyl=0,zero=0;int first[6];bool got=false;
for(uint32_t code=0;code<(1u<<24);code++){int v[6];for(int k=0;k<6;k++)v[k]=(code>>(4*k))&15;bool good=true;for(int i=0;i<4&&good;i++)for(int j=i+1;j<4&&good;j++)for(int k=j+1;k<4&&good;k++){
int lhs=br(v[idx[i][j]],1<<k,v)^br(v[idx[j][k]],1<<i,v)^br(v[idx[i][k]],1<<j,v);
int rhs=(w[idx[i][j]]<<k)^(w[idx[j][k]]<<i)^(w[idx[i][k]]<<j);
if(lhs!=rhs)good=false;
}if(!good)continue;cnt++;bool mult=false;for(int l=0;l<16;l++){bool ok=true;for(int i=0;i<6;i++)if((__builtin_popcount(l&v[i])&1)!=w[i]){ok=false;break;}if(ok){mult=true;break;}}
if(mult){mul++;continue;}bool W=typ==2;
if(W){for(int i=2;i<4;i++)for(int j=0;j<4;j++)if(i!=j&&(v[idx[i][j]]&3))W=false;if(v[0]&3)W=false;}
if(W)weyl++;else{zero++;if(!got){got=true;for(int i=0;i<6;i++)first[i]=v[i];}}
}
printf("rank%d total%lld mult%lld Weyl%lld zero%lld ",typ,cnt,mul,weyl,zero);if(got){for(int i=0;i<6;i++)printf("%d ",first[i]);}puts("");
}}

