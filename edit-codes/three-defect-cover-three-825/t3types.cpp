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
void init(){array<int,4>p={0,1,2,3};int t=0;do{copy(p.begin(),p.end(),perm[t]);for(int x=0;x<N;x++){int y=0;for(int j=0;j<6;j++){W[x][j]=x>>(10-2*j)&3;y=4*y+p[W[x][j]];}G[t][x]=y;}for(int l=0;l<4;l++)for(int r=0;r<4;r++)if(p[r]!=l)pass[l][r]|=1u<<t;t++;}while(next_permutation(p.begin(),p.end()));}
void prep(Half&c){int f[100]={};c.t=0;for(int i=0;i<9;i++){int v=0;int *x=W[c.r[i]];c.hi[i]=x[0];c.lo[i]=x[5];for(int j=0;j<9;j++)if(i!=j){int*y=W[c.r[j]],m=0;for(int k=0;k<6;k++)m+=(x[k]==y[k]);c.m[i][j]=m;v+=(m==2)+10*(m==0);c.t+=(i<j&&m==2);int s=-(x[5]==y[5]),a=s;for(int k=4;k>=0;k--)s+=(x[k]==y[k+1])-(x[k]==y[k]),a=max(a,s);c.sf[i][j]=a;
s=-(x[0]==y[0]);int b=s;for(int k=1;k<6;k++)s+=(x[k-1]==y[k])-(x[k]==y[k]),b=max(b,s);c.pf[i][j]=b;}c.typ[i]=v;f[v]++;c.ord[i]=i;}
sort(c.ord.begin(),c.ord.end(),[&](int i,int j){if(f[c.typ[i]]!=f[c.typ[j]])return f[c.typ[i]]<f[c.typ[j]];return c.typ[i]!=c.typ[j]?c.typ[i]>c.typ[j]:i<j;});c.key=shape(c,0);c.dual=shape(c,1);}

struct Sh{string tag;int tau,n,h1,h2;Half c;long long ct;};int I[9];
bool eq(const Half&a,const Half&b,int d,int used){if(d==9)return true;int i=a.ord[d];for(int y=0;y<9;y++)if(!(used>>y&1)&&a.typ[i]==b.typ[y]){bool ok=1;for(int w=0;w<d;w++){int j=a.ord[w];if(a.m[i][j]!=b.m[y][I[j]])ok=0;}if(ok){I[i]=y;if(eq(a,b,d+1,used|1<<y))return true;}}return false;}
int main(int ac,char**av){if(ac<3)return 1;init();ifstream csv(av[1]);vector<Sh>T;map<U,vector<int>>M;string s;int n,t,d,h1,h2;while(csv>>s>>n>>t>>d>>h1>>h2){Half c{};for(int i=0;i<9;i++)for(int j=0;j<9;j++)c.m[i][j]=1;for(int i=0;i<6;i++){int a=s[2*i]-'1',b=s[2*i+1]-'1';c.m[a][b]=c.m[b][a]=i<3?2:0;c.typ[a]+=i<3?1:10;c.typ[b]+=i<3?1:10;}M[shape(c,0)].push_back(T.size());T.push_back({s,t,n,h1,h2,c,0});}set<array<int,9>> seen;for(int k=2;k<ac;k++){ifstream fi(av[k]);string line;while(getline(fi,line))if(line.find("HALF:")==0){array<int,9>W;const char*p=line.c_str()+5;for(int&i:W){char*e=0;i=strtol(p,&e,10);if(e==p||i<0||i>=4096)return 2;p=e;}seen.insert(W);}}long long tested=0;for(auto&w:seen){Half c{};c.r=w;prep(c);if(c.t!=3)continue;int hit=-1;for(int z:M[c.key])if(eq(c,T[z].c,0,0)){if(hit!=-1)return 3;hit=z;}if(hit<0)return 4;T[hit].ct++;tested++;}
for(auto&v:T)printf("%s %d %d %d %d %lld\n",v.tag.c_str(),v.n,v.tau,v.h1,v.h2,v.ct);fprintf(stderr,"catalog %zu fingerprint buckets %zu t3 profiles classified %lld\n",T.size(),M.size(),tested);}

