#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using V=array<int,9>;
int id[9][9],C[6][9],P[24][4],G[24][4096],eq[4096][4],dig[4096][6];
int rank3[6];U col[6];set<V>out;long long nodes[7],hits=0;vector<unsigned char>good[7];vector<uint32_t>cache[6];vector<unsigned char>fresh[6];
bool geodesic(int d,int a,int b){unsigned v=~0u,m=0;int ed=d;for(int i=6-d;i<6;i++){unsigned e=eq[a][dig[b][i]]>>(6-d),h=(((e&v)+v)^v)|e,j=e|m,p=m|~(h|v),n=v&h;ed+=int(p>>(d-1)&1)-int(n>>(d-1)&1);p=2*p+1;n*=2;v=n|~(j|p);m=j&p;}int z=a^b;return ed==__builtin_popcount((z|z>>1)&1365);}
void init(){for(int i=0,t=0;i<9;i++)for(int j=i+1;j<9;j++)id[i][j]=id[j][i]=t++;
array<int,4>p={0,1,2,3};int g=0;do{for(int j=0;j<4;j++)P[g][j]=p[j];for(int x=0;x<4096;x++){int y=0;for(int j=0;j<6;j++){dig[x][j]=(x>>(10-2*j))&3;eq[x][dig[x][j]]|=1<<j;y=y*4+p[dig[x][j]];}G[g][x]=y;}g++;}while(next_permutation(p.begin(),p.end()));
for(int d=1;d<=6;d++){int n=1<<(2*d);good[d].assign(n*n,1);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)good[d][a*n+b]=good[d][b*n+a]=geodesic(d,a,b);}
for(int d=0;d<6;d++){int n=1<<(4*d+4);cache[d].resize(n);fresh[d].resize(n);}}
uint32_t phase(int d,int a,int b,int s,int t){int N=1<<(2*d),i=((a*N+b)*4+s)*4+t;if(!fresh[d][i]){fresh[d][i]=1;uint32_t v=0;for(int g=0;g<24;g++)if(good[d+1][(4*a+P[g][s])*(4*N)+4*b+P[g][t]])v|=1u<<g;cache[d][i]=v;}return cache[d][i];}
void dfs(int d,int used,const V&w){nodes[d]++;if(d==6){hits++;V best;best.fill(4096);for(int g=0;g<24;g++){V a;for(int i=0;i<9;i++)a[i]=G[g][w[i]];sort(a.begin(),a.end());best=min(best,a);}out.insert(best);return;}
for(int c=0;c<6;c++)if(!(used>>c&1)&&!(c&&col[c]==col[c-1]&&!(used>>(c-1)&1))){uint32_t ph=d?(1u<<24)-1:1;for(int i=0;i<9&&ph;i++)for(int j=0;j<i&&ph;j++)ph&=phase(d,w[i],w[j],C[c][i],C[c][j]);while(ph){int g=__builtin_ctz(ph);ph&=ph-1;V v;for(int i=0;i<9;i++)v[i]=4*w[i]+P[g][C[c][i]];dfs(d+1,used|(1<<c),v);}}}
int main(){init();string tag;int designs=0;while(cin>>tag){assert(tag=="DESIGN");for(int j=0;j<6;j++){cin>>col[j];fill(C[j],C[j]+9,-1);int v=0;for(int i=0;i<9;i++)if(C[j][i]<0){C[j][i]=v;for(int k=i+1;k<9;k++)if(col[j]>>id[i][k]&1)C[j][k]=v;v++;}assert(v==4);}designs++;V w{};dfs(0,0,w);}fprintf(stderr,"H-designs %d nodes",designs);for(auto v:nodes)fprintf(stderr," %lld",v);fprintf(stderr," raw completions %lld oriented halfsets %zu\n",hits,out.size());for(auto&w:out){printf("HALF:");for(int x:w)printf(" %d",x);puts("");}}
