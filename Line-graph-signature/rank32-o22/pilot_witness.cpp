// Stream one compact endpoint certificate per mask, no mask bank. Binary format is NOT used: all fields in text.
// usage: pilot_witness census seed max_masks trials_per_mask < ordered_scope.txt
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <utility>
#include <vector>
using namespace std;using U=uint64_t;
static void need(bool ok){if(!ok){cerr<<"invalid input or cap"<<endl;exit(2);}}
static U step(U&s){s^=s>>12;s^=s<<25;s^=s>>27;return s*2685821657736338717ULL;}
int main(int ac,char**av){ios::sync_with_stdio(false);cin.tie(nullptr);need(ac==5);
int seed=stoi(av[2]),limit=stoi(av[3]),trials=stoi(av[4]);need(seed>=0&&seed<385&&limit>=0&&trials>0&&trials<=4096);
ifstream f(av[1]);string line;getline(f,line);for(int i=0;i<=seed;i++)getline(f,line);need(line.find("seed "+to_string(seed)+" girth 6 cut 4 : ")==0);
istringstream s(line.substr(line.find(":")+1));array<pair<int,int>,33> base;for(auto& e:base){char dash;s>>e.first>>dash>>e.second;need(s.good()||s.eof());need(dash=='-'&&e.first>=0&&e.first<e.second&&e.second<22);}string extra;need(!(s>>extra));need(is_sorted(base.begin(),base.end()));
int sid,n=0;U mask,last=0;while(cin>>dec>>sid>>hex>>mask){need(sid==seed&&mask>last&&mask<(U(1)<<33)&&__builtin_popcountll(mask)==13&&++n<=limit);last=mask;
array<pair<int,int>,53> es;array<array<int,3>,55> adj;array<int,55> degree{};int ne=0;
auto link=[&](int a,int b){es[ne++]={a,b};adj[a][degree[a]++]=b;adj[b][degree[b]++]=a;};
for(int e=0;e<33;e++){auto [a,b]=base[e];if((mask>>e)&1)link(a,b);else {link(a,22+e);link(b,22+e);}}
array<int,53> perm;iota(perm.begin(),perm.end(),0);U rng=0x9e3779b97f4a7c15ULL^mask^(U(seed)<<40);U endpoints=0;
for(int t=0;t<trials&&!endpoints;t++){for(int i=52;i>0;i--)swap(perm[i],perm[step(rng)%(i+1)]);
array<int,55> par;iota(par.begin(),par.end(),0);auto root=[&](int i){while(par[i]!=i)i=par[i];return i;};
int m=0;U live=0;
for(int ix:perm){auto[a,b]=es[ix];U add=(U(1)<<a)|(U(1)<<b);if(live&add)continue;
array<int,6> reps;int h=0;bool good=true;
for(int v:{a,b})for(int j=0;j<degree[v];j++){int w=adj[v][j];if(live&(U(1)<<w)){int z=root(w);for(int x=0;x<h;x++)if(reps[x]==z)good=false;reps[h++]=z;}}
if(!good)continue;par[b]=a;for(int i=0;i<h;i++)par[reps[i]]=a;live|=add;if(++m==15){endpoints=live;break;}}}
if(!endpoints){cerr<<"witness failure "<<seed<<" "<<hex<<mask<<endl;return 3;}
cout<<dec<<seed<<" "<<hex<<setfill('0')<<setw(9)<<mask<<" "<<setw(14)<<endpoints<<"\n";}
need(cin.eof()&&cout.good());}
