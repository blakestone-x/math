#include <algorithm>
#include <array>
#include <map>
#include <set>
#include <vector>
#include <string>
#include <fstream>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using namespace std;
constexpr int N=4096;using U=uint64_t;
int W[N][6],G[24][N],perm[24][4];unsigned pass[4][4];struct Half{array<int,9> r,typ,ord;int m[9][9],sf[9][9],pf[9][9],hi[9],lo[9],t;U key,dual;};
U feed(U h,U x){return (h^x)*1099511628211ULL;}
U shape(const Half&c,int sw){array<U,9>k{};for(int i=0;i<9;i++)k[i]=sw?10*(c.typ[i]%10)+c.typ[i]/10:c.typ[i];for(int it=0;it<3;it++){array<U,9>a{};for(int i=0;i<9;i++){vector<pair<int,U>>v;for(int j=0;j<9;j++)if(j!=i&&c.m[i][j]!=1)v.push_back({sw?2-c.m[i][j]:c.m[i][j],k[j]});sort(v.begin(),v.end());U h=feed(14695981039346656037ULL,k[i]);for(auto [z,w]:v)h=feed(feed(h,z+17),w);a[i]=h;}k=a;}sort(k.begin(),k.end());U h=14695981039346656037ULL;for(auto u:k)h=feed(h,u);return h;}
unsigned permitted[65536];void halltable(){for(int ban=0;ban<65536;ban++){unsigned g=0;for(int q=0;q<24;q++){bool ok=true;for(int r=0;r<4;r++)if(ban>>(4*perm[q][r]+r)&1u)ok=false;if(ok)g|=1u<<q;}permitted[ban]=g;}}
void init(){array<int,4>p={0,1,2,3};int t=0;do{copy(p.begin(),p.end(),perm[t]);for(int x=0;x<N;x++){int y=0;for(int j=0;j<6;j++){W[x][j]=x>>(10-2*j)&3;y=4*y+p[W[x][j]];}G[t][x]=y;}for(int l=0;l<4;l++)for(int r=0;r<4;r++)if(p[r]!=l)pass[l][r]|=1u<<t;t++;}while(next_permutation(p.begin(),p.end()));}
void prep(Half&c){int f[100]={};c.t=0;for(int i=0;i<9;i++){int v=0;int *x=W[c.r[i]];c.hi[i]=x[0];c.lo[i]=x[5];for(int j=0;j<9;j++)if(i!=j){int*y=W[c.r[j]],m=0;for(int k=0;k<6;k++)m+=(x[k]==y[k]);c.m[i][j]=m;v+=(m==2)+10*(m==0);c.t+=(i<j&&m==2);int aa=-100,bb=-100;for(int t=0;t<6;t++){int u=0,v=0;for(int k=t;k<6;k++)u-=(x[k]==y[k]);for(int k=t;k<5;k++)u+=(x[k]==y[k+1]);for(int k=0;k<=t;k++)v-=(x[k]==y[k]);for(int k=0;k<t;k++)v+=(x[k]==y[k+1]);aa=max(aa,u);bb=max(bb,v);}c.sf[i][j]=aa;c.pf[i][j]=bb;}c.typ[i]=v;f[v]++;c.ord[i]=i;}
sort(c.ord.begin(),c.ord.end(),[&](int i,int j){if(f[c.typ[i]]!=f[c.typ[j]])return f[c.typ[i]]<f[c.typ[j]];return c.typ[i]!=c.typ[j]?c.typ[i]>c.typ[j]:i<j;});c.key=shape(c,0);c.dual=shape(c,1);}
long long profile[19]={},ph[19]={},surv[19]={},tested[19]={},wins=0;int im[9];
int dp(const int*a,const int*b){int p[13],q[13];for(int j=0;j<=12;j++)p[j]=j;for(int i=0;i<12;i++){q[0]=i+1;for(int j=0;j<12;j++)q[j+1]=min({q[j]+1,p[j+1]+1,p[j]+(a[i]!=b[j])});copy(q,q+13,p);}return p[12];}
void rec(const Half&a,const Half&b,int d,int used,unsigned mask){if(d==9){mask=permitted[mask];while(mask){int g=__builtin_ctz(mask);mask&=mask-1;surv[a.t]++;int v[9][12];bool ok=true;for(int i=0;i<9;i++){copy(W[a.r[i]],W[a.r[i]]+6,v[i]);copy(W[G[g][b.r[im[i]]]],W[G[g][b.r[im[i]]]]+6,v[i]+6);for(int j=0;j<i;j++)if(dp(v[i],v[j])!=10)ok=false;}printf("PHASE g=%d minED=",g);int md=12,bi=-1,bj=-1;for(int i=0;i<9;i++)for(int j=0;j<i;j++){int d=dp(v[i],v[j]);if(d<md){md=d;bi=i;bj=j;}}printf("%d failingpair=%d,%d\n",md,bi,bj);for(auto&x:v){for(int s:x)printf("%d",s);puts("");}if(ok)puts("WIN");}return;}
int i=a.ord[d],want=10*(a.typ[i]%10)+a.typ[i]/10;for(int y=0;y<9;y++)if(!(used>>y&1)&&b.typ[y]==want){unsigned z=mask;bool ok=true;
for(int q=0;q<d&&ok;q++){int j=a.ord[q],w=im[j];if(a.m[i][j]+b.m[y][w]!=2){ok=false;break;}int u=a.sf[i][j]+b.pf[y][w],v=a.sf[j][i]+b.pf[w][y];if(u>1||v>1){ok=false;break;}if(u==1)z|=1u<<(4*a.lo[i]+b.hi[w]);if(v==1)z|=1u<<(4*a.lo[j]+b.hi[y]);}if(ok&&permitted[z]){im[i]=y;rec(a,b,d+1,used|1<<y,z);}}}
int main(int ac,char**av){init();halltable();set<array<int,9>>raws,cls;for(int i=1;i<ac;i++){ifstream in(av[i]);string l;while(getline(in,l))if(l.rfind("HALF: ",0)==0){array<int,9>v;int j=0;const char*c=l.c_str()+6;for(;j<9&&*c;j++){char*e;int t=strtol(c,&e,10);if(e==c||t<0||t>=N)break;v[j]=t;c=e;}if(j!=9)continue;sort(v.begin(),v.end());raws.insert(v);}}for(auto&r:raws){array<int,9>ca;ca.fill(N);for(int g=0;g<24;g++){array<int,9>b;for(int i=0;i<9;i++)b[i]=G[g][r[i]];sort(b.begin(),b.end());ca=min(ca,b);}cls.insert(ca);}
vector<Half>C;map<U,vector<int>>idx;for(auto&r:cls){Half c{};c.r=r;prep(c);idx[c.dual].push_back(C.size());C.push_back(c);profile[c.t]++;}
fprintf(stderr,"profiles %zu shapes %zu\n",C.size(),idx.size());for(auto&a:C){auto it=idx.find(a.key);if(it==idx.end())continue;tested[a.t]+=it->second.size();if(getenv("COUNT"))continue;for(int j:it->second)rec(a,C[j],0,0,0);}
for(int t=0;t<=18;t++)if(profile[t])printf("t %d profiles %lld ordered pairs %lld one-gap survivors %lld\n",t,profile[t],tested[t],surv[t]);}

