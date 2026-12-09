#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <sstream>
#include <vector>
using namespace std;
using U=uint64_t; using C=chrono::steady_clock;
int bc(U x){return __builtin_popcountll(x);}
struct Ring{unsigned a,b;};
constexpr int K=11, FIRST=10, SEEDS=385, SMALL=64;
static void show(vector<U> v){sort(v.begin(),v.end());if(v.empty()){cout<<"-";return;}bool first=true;for(U z:v){if(!first)cout<<",";first=false;cout<<hex<<setfill('0')<<setw(9)<<z<<dec;}}
int main(int argc,char**argv){
 if(argc!=2)return 1; const auto start=C::now();
 vector<unsigned> lcls[18],rcls[17]; for(unsigned v=0;v<131072;v++)lcls[bc(v)].push_back(v);for(unsigned v=0;v<65536;v++)rcls[bc(v)].push_back(v);
 ifstream fi(argv[1]); string row; getline(fi,row); for(int i=0;i<FIRST;i++)getline(fi,row);for(int id=FIRST;id<SEEDS;id++){
 const auto before=C::now();getline(fi,row);assert(row.find("seed "+to_string(id)+" girth 6 cut 4 : ")==0);istringstream ss(row.substr(row.find(":")+1));array<unsigned,22> nb{};vector<unsigned> edge;string token;
 while(ss>>token){int a,b;assert(sscanf(token.c_str(),"%d-%d",&a,&b)==2&&a>=0&&a<22&&b>=0&&b<22);nb[a]|=1u<<b;nb[b]|=1u<<a;edge.push_back((1u<<a)|(1u<<b));}
 assert(edge.size()==33);for(auto z:nb)assert(bc(z)==3);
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
 U total=0;vector<U> masks;
 for(int k=0;k<=K;k++){
 const auto& rv=rcls[k];int words=(rv.size()+63)/64;
 vector<vector<U>> allow;vector<U> uni(words,~U(0));if(rv.size()%64)uni.back()=(U(1)<<(rv.size()%64))-1;
 for(Ring h:rings){
 vector<U> exact(7*words),good(7*words);
 for(size_t i=0;i<rv.size();i++)exact[bc(h.b&rv[i])*words+i/64]|=U(1)<<(i%64);
 for(int z=0;z<=6;z++)for(int d=0;d<=6;d++)if(z+d>=3&&z+d<=5)for(int w=0;w<words;w++)good[z*words+w]|=exact[d*words+w];
 allow.push_back(move(good));}
 vector<U> bits(words);
 for(unsigned left:lcls[K-k]){
 bool active=true,first=true;int lo=0,hi=words;
 for(size_t j=0;j<rings.size();j++){
 const U* f=&allow[j][bc(left&rings[j].a)*words];
 if(first){copy(f,f+words,bits.begin());first=false;}else for(int w=lo;w<hi;w++)bits[w]&=f[w];
 while(lo<hi&&!bits[lo])lo++;while(hi>lo&&!bits[hi-1])hi--;if(hi==lo){active=false;break;}}
 if(active){
 if(first){total+=rv.size();if(total<=SMALL)for(auto x:rv)masks.push_back((U(left)<<16)|x);}
 else for(int w=lo;w<hi;w++){total+=bc(bits[w]);if(total<=SMALL)for(U z=bits[w];z;z&=z-1)masks.push_back((U(left)<<16)|rv[w*64+__builtin_ctzll(z)]);}}}
 if(C::now()-start>chrono::seconds(19)||C::now()-before>chrono::seconds(3)){cerr<<"cap at "<<id<<endl;return 2;}}
 cout<<id<<" "<<rings.size()<<" "<<bad<<" "<<total<<" ";vector<U> rb;for(const auto&r:rings)rb.push_back((U(r.a)<<16)|r.b);show(rb);cout<<" ";
 if(total<=SMALL){assert(masks.size()==total);show(masks);}else cout<<"NA";
 cout<<endl;}
}
