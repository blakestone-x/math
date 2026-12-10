#include <algorithm>
#include <array>
#include <vector>
#include <map>
#include <cstdio>
#include <cstdlib>
#include <cassert>
using namespace std;using U=unsigned long long;using B=unsigned __int128;
constexpr int N=9;struct Graph{int a[N][N]{},tag[N]{},ord[N]{};};
using P=array<int,N>; 
void make(Graph &g){array<int,N> f{};map<int,int>freq;for(int i=0;i<N;i++){for(int j=0;j<N;j++)if(i!=j)f[i]+=(g.a[i][j]==2)+10*(g.a[i][j]==0);freq[f[i]]++;g.ord[i]=i;}copy(f.begin(),f.end(),g.tag);sort(g.ord,g.ord+N,[&](int i,int j){return freq[f[i]]!=freq[f[j]]?freq[f[i]]<freq[f[j]]:f[i]!=f[j]?f[i]<f[j]:i<j;});}
using Key=array<array<int,9>,9>;
Key key(const Graph&g){Key k{};for(int i=0;i<N;i++){int n=0;for(int j=0;j<N;j++)if(i!=j&&g.a[i][j]!=1)k[i][n++]=100*(g.a[i][j]+1)+g.tag[j];sort(k[i].begin(),k[i].begin()+n);k[i][8]=1+g.tag[i];}sort(k.begin(),k.end());return k;}
template<class F>bool iso(const Graph &a,const Graph &b,int d,int used,P&p,F&&fn){if(d==N)return fn(p);int i=a.ord[d];for(int j=0;j<N;j++)if(!(used>>j&1)&&a.tag[i]==b.tag[j]){bool ok=1;for(int k=0;k<d;k++){int u=a.ord[k];if(a.a[i][u]!=b.a[j][p[u]]){ok=0;break;}}if(!ok)continue;p[i]=j;if(iso(a,b,d+1,used|(1<<j),p,fn))return true;}return false;}
struct Raw{array<array<int,6>,9>w;int sf[9][9],pf[9][9];Graph g,h;};
void prep(Raw &x,array<int,9>r){for(int i=0;i<N;i++)for(int k=0;k<6;k++)x.w[i][k]=(r[i]>>(10-2*k))&3;for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j){auto&a=x.w[i];auto&b=x.w[j];int t=0;for(int k=0;k<6;k++)t+=a[k]==b[k];assert(t>=0&&t<=2);x.g.a[i][j]=t;x.h.a[i][j]=2-t;int sf=-100,pf=-100;for(int e=0;e<6;e++){int s=0,p=0;for(int k=e;k<5;k++)s+=a[k]==b[k+1];for(int k=e;k<6;k++)s-=a[k]==b[k];for(int k=0;k<e;k++)p+=a[k]==b[k+1];for(int k=0;k<=e;k++)p-=a[k]==b[k];sf=max(sf,s);pf=max(pf,p);}assert(sf>=-1&&sf<=1&&pf>=-1&&pf<=1);x.sf[i][j]=sf;x.pf[i][j]=pf;}make(x.g);make(x.h);}
struct View{array<int,9> id{};array<int,4> fc{};B pos=0,zero=0;array<B,4> cells{};};
View view(Raw &x,const P&p,bool left){View v;int n=0,fc[4]={-1,-1,-1,-1},nc=0;for(int i=0;i<N;i++){int t=x.w[p[i]][left?5:0];if(fc[t]<0)fc[t]=nc++;for(int a:x.w[p[i]])v.id[i]=4*v.id[i]+a;}for(int i=0;i<4;i++)v.fc[i]=fc[i];for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j){B b=B(1)<<n++;int z=left?x.sf[p[i]][p[j]]:x.pf[p[i]][p[j]];if(z==1)v.pos|=b;if(z==0)v.zero|=b;int l=left?x.w[p[i]][5]:x.w[p[j]][0];v.cells[fc[l]]|=b;}return v;}
struct Group{Graph g;long long nh[2]{};vector<View>L,R;vector<P>aut;};vector<Group>gp;map<Key,vector<int>> buckets;unsigned char perms[65536];
bool material=false;void store(Raw &x,bool left){Graph &g=left?x.g:x.h;auto&b=buckets[key(g)];P p{};int id=-1;for(int h:b)if(iso(gp[h].g,g,0,0,p,[](auto&){return true;})){id=h;break;}if(id<0){id=gp.size();b.push_back(id);gp.emplace_back();gp.back().g=g;for(int i=0;i<N;i++)p[i]=i;P q;iso(g,g,0,0,q,[&](auto&v){gp.back().aut.push_back(v);return false;});}
Group &h=gp[id];if(!material){h.nh[left?0:1]++;return;}if(!h.nh[0]||!h.nh[1])return;if(left)h.L.push_back(view(x,p,1));else for(auto &a:h.aut){P q;for(int i=0;i<N;i++)q[i]=p[a[i]];h.R.push_back(view(x,q,0));}}
void emit(const View&l,const View&r,int ban){array<int,4>p={0,1,2,3};do{bool ok=true;for(int j=0;j<4;j++)if(ban>>(4*l.fc[p[j]]+r.fc[j])&1)ok=false;if(!ok)continue;
printf("CODE");for(int i=0;i<9;i++){printf(" ");for(int j=5;j>=0;j--)printf("%d",(l.id[i]>>(2*j))&3);for(int j=5;j>=0;j--)printf("%d",p[(r.id[i]>>(2*j))&3]);}puts("");
}while(next_permutation(p.begin(),p.end()));}
int main(int argc,char**argv){assert(argc==2);array<int,4>p={0,1,2,3};do{int mask=0;for(int i=0;i<4;i++)mask|=1<<(4*p[i]+i);for(int sub=65535^mask;;sub=(sub-1)&(65535^mask)){perms[sub]++;if(!sub)break;}}while(next_permutation(p.begin(),p.end()));char line[200];long long n=0;
for(int it=0;it<2;it++){material=it;FILE *fi=fopen(argv[1],"r");assert(fi);n=0;while(fgets(line,sizeof(line),fi)){array<int,9>a;int z=sscanf(line,"HALF: %d %d %d %d %d %d %d %d %d",&a[0],&a[1],&a[2],&a[3],&a[4],&a[5],&a[6],&a[7],&a[8]);assert(z==9);Raw x{};prep(x,a);store(x,true);store(x,false);n++;}fclose(fi);}
long long pairs=0,align=0,gain=0,phase=0;int dual=0,nhg=0;for(auto&g:gp){nhg+=g.nh[0]!=0;if(g.L.empty()||g.R.empty())continue;dual++;pairs+=g.nh[0]*g.nh[1];align+=g.nh[0]*g.nh[1]*g.aut.size();for(auto&l:g.L)for(auto&r:g.R){if(l.pos&r.pos)continue;gain++;B forbid=(l.pos&r.zero)|(l.zero&r.pos);int ban=0;for(int i=0;i<4;i++){B u=forbid&l.cells[i];for(int j=0;j<4;j++)if(u&r.cells[j])ban|=1<<(4*i+j);}phase+=perms[ban];if(perms[ban])emit(l,r,ban);}}
printf("halfsets %lld left-shapes %d dual-shapes %d exact-pairs %lld row-bijections %lld unphased %lld phases %lld\n",n,nhg,dual,pairs,align,gain,phase);}
