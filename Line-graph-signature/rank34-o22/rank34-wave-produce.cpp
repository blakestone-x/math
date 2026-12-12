#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <utility>
#include <sstream>
#include <vector>
using namespace std;
using U=uint64_t; using C=chrono::steady_clock;
int bc(U x){return __builtin_popcountll(x);}
struct Ring{unsigned a,b;};
static U step(U&s){s^=s>>12;s^=s<<25;s^=s>>27;return s*2685821657736338717ULL;}
static U certificate(const vector<pair<int,int>>& base,int id,U mask,int trials){
array<pair<int,int>,55> es;array<array<int,3>,55> adj;array<int,55> degree{};int ne=0;
auto link=[&](int a,int b){es[ne++]={a,b};adj[a][degree[a]++]=b;adj[b][degree[b]++]=a;};
for(int e=0;e<33;e++){auto [a,b]=base[e];if((mask>>e)&1)link(a,b);else {link(a,22+e);link(b,22+e);}}
array<int,55> perm;iota(perm.begin(),perm.end(),0);U rng=0x9e3779b97f4a7c15ULL^mask^(U(id)<<40);U endpoints=0;
for(int t=0;t<trials&&!endpoints;t++){for(int i=54;i>0;i--)swap(perm[i],perm[step(rng)%(i+1)]);
array<int,55> par;iota(par.begin(),par.end(),0);auto root=[&](int i){while(par[i]!=i)i=par[i];return i;};
int m=0;U live=0;
for(int ix:perm){auto[a,b]=es[ix];U add=(U(1)<<a)|(U(1)<<b);if(live&add)continue;
array<int,6> reps;int h=0;bool good=true;
for(int v:{a,b})for(int j=0;j<degree[v];j++){int w=adj[v][j];if(live&(U(1)<<w)){int z=root(w);for(int x=0;x<h;x++)if(reps[x]==z)good=false;reps[h++]=z;}}
if(!good)continue;par[b]=a;for(int i=0;i<h;i++)par[reps[i]]=a;live|=add;if(++m==16){endpoints=live;break;}}}
return endpoints;
}
// Stream incidence-only masks in increasing unsigned order. Arguments: census, seed, high17 start, high17 end (exclusive).
// External caller checks pinned census SHA-256; this executable checks edge order and graph dimensions.
int main(int argc,char**argv){
 ios::sync_with_stdio(false); cin.tie(nullptr);
 if(argc!=7)return 1;const auto start=C::now();int id=stoi(argv[2]),first=stoi(argv[3]),end=stoi(argv[4]),trials=stoi(argv[5]); U target=stoull(argv[6]);
 if(trials<=0||trials>128||target==0)return 1;
 if(id<0||id>=385||first<0||end>131072||first>=end)return 1;
 ifstream fi(argv[1]);string row;getline(fi,row);for(int j=0;j<=id;j++)getline(fi,row);
 assert(row.find("seed "+to_string(id)+" girth 6 cut 4 : ")==0);
 vector<unsigned> rcls[17];for(unsigned v=0;v<65536;v++)rcls[bc(v)].push_back(v);
 istringstream ss(row.substr(row.find(":")+1));array<unsigned,22> nb{};vector<unsigned> edge;vector<pair<int,int>> base;string token;
 while(ss>>token){int a,b;assert(sscanf(token.c_str(),"%d-%d",&a,&b)==2&&a>=0&&a<b&&b<22);base.emplace_back(a,b);nb[a]|=1u<<b;nb[b]|=1u<<a;edge.push_back((1u<<a)|(1u<<b));}
 assert(edge.size()==33&&is_sorted(base.begin(),base.end())&&adjacent_find(base.begin(),base.end())==base.end());for(auto z:nb)assert(bc(z)==3);
 vector<Ring> rings; int bad=0;unsigned shore=63;
 auto reach=[&](unsigned p,unsigned q){unsigned seen=p;while(1){unsigned next=seen;for(unsigned v=seen;v;v&=v-1)next|=nb[__builtin_ctz(v)]&q;if(next==seen)break;seen=next;}return seen;};
 while(shore<(1u<<22)){
 bool ok=true;unsigned ports=0;
 for(unsigned v=shore;v;v&=v-1){unsigned n=nb[__builtin_ctz(v)];if(bc(n&shore)!=2){ok=false;break;}ports|=n&~shore;}
 if(ok&&reach(shore&-shore,shore)==shore){
 unsigned out=((1u<<22)-1)^shore;
 if(bc(ports)!=6||reach(out&-out,out)!=out)bad++;
 else{U ring=0;for(unsigned j=0;j<edge.size();j++)if((edge[j]&shore)==edge[j])ring|=U(1)<<j;assert(bc(ring)==6);rings.push_back({unsigned(ring>>16),unsigned(ring&65535)});}}
 unsigned c=shore&-shore,r=shore+c;shore=(((r^shore)>>2)/c)|r;}
 sort(rings.begin(),rings.end(),[](auto x, auto y){return bc(x.b)<bc(y.b);});

 assert(bad==0);
 struct Bucket{int words;vector<vector<U>> allow;};
 array<Bucket,12>buckets;
 for(int k=0;k<=11;k++){
 const auto& rv=rcls[k];int words=(rv.size()+63)/64;buckets[k].words=words;
 for(Ring h:rings){
 vector<U> exact(7*words),good(7*words);
 for(size_t i=0;i<rv.size();i++)exact[bc(h.b&rv[i])*words+i/64]|=U(1)<<(i%64);
 for(int z=0;z<=6;z++)for(int d=0;d<=6;d++)if(z+d>=3&&z+d<=5)for(int w=0;w<words;w++)good[z*words+w]|=exact[d*words+w];
 buckets[k].allow.push_back(move(good));}}
 U count=0;
 for(int left=first;left<end;left++){
 if((left&255)==0&&C::now()-start>chrono::seconds(25)){cerr<<"cap "<<id<<" "<<left<<endl;return 2;}
 int k=11-bc(left);if(k<0||k>11)continue;
 const auto& rv=rcls[k];const auto& bucket=buckets[k];
 vector<U> bits(bucket.words,~U(0));if(rv.size()%64)bits.back()=(U(1)<<(rv.size()%64))-1;
 int lo=0,hi=bucket.words;
 for(size_t j=0;j<rings.size();j++){
 const U* ptr=&bucket.allow[j][bc(left&rings[j].a)*bucket.words];
 for(int w=lo;w<hi;w++)bits[w]&=ptr[w];
 while(lo<hi&&!bits[lo])lo++;while(hi>lo&&!bits[hi-1])hi--;if(lo==hi)break;}
 for(int w=lo;w<hi;w++)for(U z=bits[w];z;z&=z-1){U right=rv[64*w+__builtin_ctzll(z)];U mask=(U(left)<<16)|right;
 if(count==target){cerr<<"excess "<<id<<" "<<hex<<mask<<endl;return 4;}
 U P=certificate(base,id,mask,trials);if(!P){cerr<<"witness failure "<<id<<" "<<hex<<mask<<endl;return 3;}
 cout<<dec<<id<<" "<<hex<<setfill('0')<<setw(9)<<mask<<" "<<setw(14)<<P<<"\n";count++;}}
 if(!cout||count!=target){cerr<<"wrong count "<<id<<" "<<count<<" "<<target<<endl;return 4;}
 cerr<<dec<<"streamed "<<id<<" ["<<first<<","<<end<<") count "<<count<<endl;
}
