// Verify seed-local endpoint certificates; classify through a geometry-derived hexagon list. Bounded line-by-line memory.
// usage: pilot_audit census seed low_high17 high_high17_exclusive independent_expected_count < certificates
// For a full seed the independently pinned expected count comes from mitm.tsv or the branch-and-bound ledger.
// For a proper shard obtain an independent exact count first: total cardinality, uniqueness and admissibility then imply coverage.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
using namespace std;using U=uint64_t;static int atSeed=-1; static uint64_t atMask=0, audited=0; static void require(bool b){if(!b){cerr<<"audit failed seed "<<atSeed<<" mask "<<hex<<atMask<<dec<<" valid-prefix "<<audited<<endl;exit(2);}}
static int pc(U b){return __builtin_popcountll(b);}
struct Solver{
array<U,22> ordinary{};int index[22][22]{};vector<U> hexes;
void extend(int s,int v,int dep,U seen,U used){
 if(dep==6){if(!(ordinary[v]&(1u<<s)))return;
 U outside=((1u<<22)-1)^seen,ports=0;for(U z=seen;z;z&=z-1){int w=__builtin_ctzll(z);U ext=ordinary[w]&outside;if(pc(ext)!=1)return;ports|=ext;}if(pc(ports)!=6)return;
 U reach=outside&-outside;while(1){U r=reach;for(U z=reach;z;z&=z-1)r|=ordinary[__builtin_ctzll(z)]&outside;if(r==reach)break;reach=r;}if(reach==outside)hexes.push_back(used|(U(1)<<index[v][s]));return;}
 for(U z=ordinary[v]&~seen;z;z&=z-1){int w=__builtin_ctzll(z);if(w>s)extend(s,w,dep+1,seen|(1u<<w),used|(U(1)<<index[v][w]));}}
};
int main(int ac,char**av){ios::sync_with_stdio(false);cin.tie(nullptr);require(ac==6);
 int seed=stoi(av[2]),lo=stoi(av[3]),hi=stoi(av[4]);U target=stoull(av[5]);
 require(seed>=0&&seed<385&&lo>=0&&lo<hi&&hi<=131072);
 ifstream f(av[1]);string key="seed "+to_string(seed)+" girth 6 cut 4 : ",line;
 while(getline(f,line)&&line.compare(0,key.size(),key)!=0){}
 require(line.compare(0,key.size(),key)==0);istringstream source(line.substr(key.size()));
 vector<pair<unsigned,unsigned>> links;Solver solver;string t;
 while(source>>t){unsigned a,b;char junk;require(sscanf(t.c_str(),"%u-%u%c",&a,&b,&junk)==2&&a<b&&b<22);solver.ordinary[a]|=1u<<b;solver.ordinary[b]|=1u<<a;solver.index[a][b]=solver.index[b][a]=links.size();links.emplace_back(a,b);}
 require(links.size()==33&&is_sorted(links.begin(),links.end())&&adjacent_find(links.begin(),links.end())==links.end());
 for(int s=0;s<22;s++){require(pc(solver.ordinary[s])==3);solver.extend(s,s,1,U(1)<<s,0);}sort(solver.hexes.begin(),solver.hexes.end());solver.hexes.erase(unique(solver.hexes.begin(),solver.hexes.end()),solver.hexes.end());
 U prev=0,n=0,totpairs=0;while(getline(cin,line)){istringstream row(line);int id;U mask,P;string more;require(bool(row>>dec>>id>>hex>>mask>>P)&&!(row>>more));atSeed=id;atMask=mask;audited=n;
 require(id==seed&&mask>prev&&mask>>33==0&&pc(mask)==11&&(mask>>16)>=unsigned(lo)&&(mask>>16)<unsigned(hi)&&n<target&&pc(P)==32&&P>>55==0);prev=mask;
 for(U h:solver.hexes){int k=pc(h&mask);require(k>=3&&k<=5);}
 array<U,55> g{};U selected=0;auto add=[&](unsigned a,unsigned b){U A=U(1)<<a,B=U(1)<<b;if((P&A)&&(P&B)){g[a]|=B;g[b]|=A;selected|=A|B;}};
 int nv=22,ne=0;for(unsigned e=0;e<33;e++){auto[a,b]=links[e];if(mask&(U(1)<<e)){add(a,b);ne++;}else{add(a,22+e);add(b,22+e);nv++;ne+=2;}} require(nv==44&&ne==55);
 require(selected==P); // also rejects non-existent unit ids
 int edge2=0,c=0;for(U z=P;z;z&=z-1)edge2+=pc(g[__builtin_ctzll(z)]);
 U todo=P;while(todo){U b=todo&-todo;todo^=b;while(b){U x=b&-b;b^=x;U newv=g[__builtin_ctzll(x)]&todo;b|=newv;todo^=newv;}c++;}
 require(edge2==2*(32-c)); // endpoint-induced forest certificate.
 U rest=P;int pairs=0;while(rest){bool struck=false;for(U z=rest;z;z&=z-1){U b=z&-z,N=g[__builtin_ctzll(b)]&rest;if(N&&!(N&(N-1))){rest^=b|N;struck=true;pairs++;break;}}require(struck);}
 require(pairs==16);totpairs+=pairs;n++;}
 require(cin.eof()&&n==target);cout<<"seed "<<seed<<" high17 ["<<lo<<","<<hi<<") hex "<<solver.hexes.size()<<" exact_masks "<<n<<" verified_pairs "<<totpairs<<"\n";
}
