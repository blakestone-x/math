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
// Stream incidence-only masks in increasing unsigned order. Arguments: census, seed, high17 start, high17 end (exclusive).
// External caller checks pinned census SHA-256; this executable checks edge order and graph dimensions.
int main(int argc,char**argv){
 if(argc!=5)return 1;const auto start=C::now();int id=stoi(argv[2]),first=stoi(argv[3]),end=stoi(argv[4]);
 if(id<0||id>=385||first<0||end>131072||first>=end)return 1;
 ifstream fi(argv[1]);string row;getline(fi,row);for(int j=0;j<=id;j++)getline(fi,row);
 assert(row.find("seed "+to_string(id)+" girth 6 cut 4 : ")==0);
 vector<unsigned> rcls[17];for(unsigned v=0;v<65536;v++)rcls[bc(v)].push_back(v);
 istringstream ss(row.substr(row.find(":")+1));array<unsigned,22> nb{};vector<unsigned> edge;string token;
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

 assert(bad==0);
 struct Bucket{int words;vector<vector<U>> allow;};
 array<Bucket,14>buckets;
 for(int k=0;k<=13;k++){
 const auto& rv=rcls[k];int words=(rv.size()+63)/64;buckets[k].words=words;
 for(Ring h:rings){
 vector<U> exact(7*words),good(7*words);
 for(size_t i=0;i<rv.size();i++)exact[bc(h.b&rv[i])*words+i/64]|=U(1)<<(i%64);
 for(int z=0;z<=6;z++)for(int d=0;d<=6;d++)if(z+d>=3&&z+d<=5)for(int w=0;w<words;w++)good[z*words+w]|=exact[d*words+w];
 buckets[k].allow.push_back(move(good));}}
 U count=0;
 for(int left=first;left<end;left++){
 if((left&255)==0&&C::now()-start>chrono::seconds(25)){cerr<<"cap "<<id<<" "<<left<<endl;return 2;}
 int k=13-bc(left);if(k<0||k>13)continue;
 const auto& rv=rcls[k];const auto& bucket=buckets[k];
 vector<U> bits(bucket.words,~U(0));if(rv.size()%64)bits.back()=(U(1)<<(rv.size()%64))-1;
 int lo=0,hi=bucket.words;
 for(size_t j=0;j<rings.size();j++){
 const U* ptr=&bucket.allow[j][bc(left&rings[j].a)*bucket.words];
 for(int w=lo;w<hi;w++)bits[w]&=ptr[w];
 while(lo<hi&&!bits[lo])lo++;while(hi>lo&&!bits[hi-1])hi--;if(lo==hi)break;}
 for(int w=lo;w<hi;w++)for(U z=bits[w];z;z&=z-1){U right=rv[64*w+__builtin_ctzll(z)];U mask=(U(left)<<16)|right;
 cout<<dec<<id<<" "<<hex<<setfill('0')<<setw(9)<<mask<<"\n";count++;}}
 if(!cout)return 3;
 cerr<<dec<<"streamed "<<id<<" ["<<first<<","<<end<<") count "<<count<<endl;
}
