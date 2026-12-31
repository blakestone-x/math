#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int mul[4][4],sq[4]; uint8_t mm[256][256],fr[256],mv[256][16]; bool ind[16][16];
int enc(int a,int b,int c,int d){return a|(b<<2)|(c<<4)|(d<<6);}
int el(int A,int j){return A>>(2*j)&3;}
int det(int A){return mul[el(A,0)][el(A,3)]^mul[el(A,1)][el(A,2)];}
int vdet(int a,int b){return mul[a&3][b>>2]^mul[a>>2][b&3];}
int frobvec(int v){return sq[v&3]|(sq[v>>2]<<2);}
void run(int e, array<int,3> tw){
vector<int> gl;for(int a=0;a<256;++a)if(det(a))gl.push_back(a);
vector<bool> seen(1u<<(8*e));long long stableCount=0, orbitCount=0;
map<int,long long> stabs;
int lines[5]={1,5,9,13,4};
for(unsigned x=0;x<seen.size();++x){array<int,3>A{};for(int l=0;l<e;++l)A[l]=(x>>(8*l))&255;
bool stable=true;for(int v:lines){int u[3]={0,0,0};for(int l=0;l<e;++l)u[l]=mv[A[l]][tw[l]?frobvec(v):v];bool two=false;for(int i=0;i<e;++i)for(int j=0;j<i;++j)two|=ind[u[i]][u[j]];if(!two){stable=false;break;}}
if(!stable){assert(!seen[x]);continue;}++stableCount;if(seen[x])continue;
++orbitCount;int stab=0,sz=0;
for(int p:gl)for(int q:gl){unsigned z=0;for(int l=0;l<e;++l)z|=unsigned(mm[mm[p][A[l]]][tw[l]?fr[q]:q])<<(8*l);if(z==x)++stab;if(!seen[z])++sz;seen[z]=true;}
assert(stab*sz==int(gl.size()*gl.size()));++stabs[stab];}
long long check=0;for(bool b:seen)check+=b;assert(check==stableCount);
cout<<"e="<<e<<" twists="<<tw[0]<<tw[1]<<tw[2]<<" all="<<seen.size()<<" stable="<<stableCount<<" orbits="<<orbitCount<<" stabilizers";for(auto [k,v]:stabs)cout<<" "<<k<<":"<<v;cout<<" PASS\n";
if(e==2&&tw[1]==1){assert(orbitCount==1&&stableCount==10800);}
}
int main(){for(int a=0;a<4;++a)for(int b=0;b<4;++b){int x=0;for(int i=0;i<2;++i)if(b>>i&1)x^=a<<i;if(x&4)x^=7;mul[a][b]=x;}for(int a=0;a<4;++a)sq[a]=mul[a][a];
for(int a=0;a<256;++a){fr[a]=enc(sq[el(a,0)],sq[el(a,1)],sq[el(a,2)],sq[el(a,3)]);for(int v=0;v<16;++v)mv[a][v]=(mul[el(a,0)][v&3]^mul[el(a,1)][v>>2])|((mul[el(a,2)][v&3]^mul[el(a,3)][v>>2])<<2);
for(int b=0;b<256;++b)mm[a][b]=enc(mul[el(a,0)][el(b,0)]^mul[el(a,1)][el(b,2)],mul[el(a,0)][el(b,1)]^mul[el(a,1)][el(b,3)],mul[el(a,2)][el(b,0)]^mul[el(a,3)][el(b,2)],mul[el(a,2)][el(b,1)]^mul[el(a,3)][el(b,3)]);}
for(int a=0;a<16;++a)for(int b=0;b<16;++b)ind[a][b]=vdet(a,b)!=0;
run(2,{0,1,0});run(3,{0,0,1});run(3,{0,0,0});
}
