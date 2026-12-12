#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <utility>
#include <vector>
using namespace std;
static constexpr int n=17;
using Pair=pair<int,int>;
using Triple=array<int,3>;
struct Audit{
 int R[n][n]{},sg[n][n][n]{},rep[n*n],lo[n*n]{},hi[n*n]{};
 vector<Pair> E;
 int id(int a,int b)const{return min(a,b)*n+max(a,b);}
 int root(int x){while(rep[x]!=x){rep[x]=rep[rep[x]];x=rep[x];}return x;}
 int rankid(int a,int b){return root(id(a,b));}
 int lens(int e)const{return R[e/n][e%n];}
 void sign(int a,int b,int c,int v){
  assert(!sg[a][b][c]||sg[a][b][c]==v);
  sg[a][b][c]=sg[b][c][a]=sg[c][a][b]=v;
  sg[a][c][b]=sg[c][b][a]=sg[b][a][c]=-v;
 }
 void orientation(){
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)if(c<9||a>=9)sign(a,b,c,1);
  auto independent=[&](int m){for(auto [a,b]:E)if(R[a][b]==8&&(m>>a&1)&&(m>>b&1))return false;return true;};
  for(int m=1;m<512;m++){if(!independent(m))continue;bool mx=true;for(int a=0;a<9;a++)if(!(m>>a&1)&&independent(m|(1<<a)))mx=false;if(!mx)continue;
  vector<int> H,B;for(int a=0;a<9;a++)if(m>>a&1)H.push_back(a);
  for(int i=9;i<17;i++)if(any_of(H.begin(),H.end(),[&](int a){return R[i][a]==7;}))B.push_back(i);if(B.empty())continue;
  vector<int> Z=H;Z.insert(Z.end(),B.begin(),B.end());vector<Pair> F;vector<Triple> tris;
  for(int a:Z)for(int b:Z)if(a<b){if(R[a][b]>=6)F.emplace_back(a,b);for(int c:Z)if(b<c)tris.push_back({a,b,c});}
  vector<int> signs(tris.size());int found=0;
  for(int cut=0;cut<(int)B.size();cut++){
    vector<int> q={H[0]};auto rec=[&](auto&&self,int i,int j)->void{
     if(i<(int)H.size()){q.push_back(H[i]);self(self,i+1,j);q.pop_back();}
     if(j<(int)B.size()){q.push_back(B[(j+cut)%B.size()]);self(self,i,j+1);q.pop_back();}
     if(i!=(int)H.size()||j!=(int)B.size())return;
     int p[n];for(int k=0;k<(int)q.size();k++)p[q[k]]=k;
     for(int h=0;h<(int)F.size();h++)for(int k=0;k<h;k++){auto [a,b]=F[h];auto [c,d]=F[k];if(a==c||a==d||b==c||b==d)continue;
       array<int,4> l={a,b,c,d};sort(l.begin(),l.end(),[&](int x,int y){return p[x]<p[y];});if((l[0]==a||l[0]==b)==(l[2]==a||l[2]==b))continue;
       int e=R[a][b],f=R[c][d],g=R[l[0]][l[2]],s=R[l[1]][l[3]];
       if(e==7&&f==7)return;if(e+f==13&&min(g,s)<7)return;if(e+f==12&&max(g,s)<7)return;
     }
     found++;for(int t=0;t<(int)tris.size();t++){auto [a,b,c]=tris[t];int L=q.size();int u=(p[b]-p[a]+L)%L,v=(p[c]-p[a]+L)%L;signs[t]|=u<v?1:2;}
    };rec(rec,1,0);
  }assert(found);for(int j=0;j<(int)tris.size();j++)if(signs[j]!=3){auto [a,b,c]=tris[j];sign(a,b,c,signs[j]==1?1:-1);}
  }
 }
 bool reflected(){
  iota(rep,rep+n*n,0);int first[9];fill(first,first+9,-1);
  for(auto [a,b]:E){int v=R[a][b],x=id(a,b);if(v<6)continue;if(first[v]<0)first[v]=x;else rep[x]=first[v];}
  bool change=true;while(change){change=false;
   for(auto [a,b]:E){vector<Pair> M={{a,b},{b,a}};for(int x=0;x<n;x++)if(x!=a&&x!=b){if(rankid(a,x)==rankid(b,x))M.emplace_back(x,x);
    for(int y=0;y<n;y++)if(y!=x&&y!=a&&y!=b&&sg[a][b][x]!=0&&sg[a][b][x]==sg[a][b][y]&&rankid(a,x)==rankid(b,y)&&rankid(b,x)==rankid(a,y))M.emplace_back(x,y);}
    for(auto [x,y]:M)for(auto [u,v]:M)if(x!=u&&y!=v){int p=rankid(x,u),q=rankid(y,v);if(p==q)continue;if(lens(p)!=lens(q))return true;rep[p]=q;change=true;}
   }
  }
  return false;
 }
 bool eliminate(){
  for(int a=0;a<n;a++)for(int b=0;b<n;b++){int x=rankid(a,b);lo[x]=R[a][b]==5?1:R[a][b];hi[x]=R[a][b];}
  vector<vector<Pair>> clauses;
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++){
   array<int,4> q={a,b,c,d},s={sg[b][c][d],-sg[a][c][d],sg[a][b][d],-sg[a][b][c]};if(find(s.begin(),s.end(),0)!=s.end())continue;
   for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){vector<Pair> atoms;bool done=false;
    for(int k=0;k<4;k++){int x=rankid(i,q[k]),y=rankid(j,q[k]);if(s[k]<0)swap(x,y);if(hi[x]<lo[y]){done=true;break;}if(x!=y&&lo[x]<hi[y])atoms.emplace_back(x,y);}
    if(done)continue;if(atoms.empty())return true;sort(atoms.begin(),atoms.end());atoms.erase(unique(atoms.begin(),atoms.end()),atoms.end());clauses.push_back(move(atoms));
   }
  }
  bool change=true;while(change){change=false;for(auto& C:clauses){int count=0,a=-1,b=-1;for(auto [x,y]:C){if(hi[x]<lo[y]){count=2;break;}if(lo[x]<hi[y]){count++;a=x;b=y;if(count>1)break;}}
   if(!count)return true;if(count!=1)continue;int u=min(hi[a],hi[b]-1),v=max(lo[b],lo[a]+1);if(u<lo[a]||v>hi[b])return true;if(u<hi[a]||v>lo[b])change=true;hi[a]=u;lo[b]=v;
  }}return false;
 }
 bool check(string const& str,int& reflect){
  string alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";vector<int> octets;int bits=0;unsigned v=0;for(char c:str){if(c=='=')break;int p=alphabet.find(c);assert(p>=0&&p<64);v=(v<<6)|p;bits+=6;if(bits>=8){bits-=8;octets.push_back((v>>bits)&255);v&=(1<<bits)-1;}}
  assert(octets.size()==34);int k=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++,k++){R[a][b]=R[b][a]=5+((octets[k/4]>>(2*(k%4)))&3);E.emplace_back(a,b);}
  orientation();if(reflected()){reflect++;return true;}return eliminate();
 }
};
int main(int argc,char**argv){if(argc!=2)return 2;ifstream f(argv[1]);int t,k,total=0,r=0;string m;while(f>>t>>k>>m){Audit a;if(!a.check(m,r)){cerr<<"unresolved "<<t<<' '<<k<<' '<<total<<'\n';return 1;}total++;}cout<<total<<" records: "<<r<<" reflections, "<<total-r<<" affine interval contradictions\n";return total>0?0:2;}
