#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <utility>
#include <unordered_map>
#include <vector>
using namespace std;
using B=uint64_t;
using E=pair<int,int>;
constexpr B bit(int i){return B(1)<<i;}
int take(B& b){int v=countr_zero(b);b&=b-1;return v;}
constexpr int n=18,N=22,cores=5646,perCore=126;
constexpr uint64_t pairCap=uint64_t(cores)*perCore,autoNodeCap=10'000'000,autOneCap=20'000;
const auto started=chrono::steady_clock::now();
uint64_t autNodes=0,autTotal=0,raw=0,pairOrbits=0,maxAuto=0,maxNodes=0;
void deadline(){
 if(chrono::steady_clock::now()-started>=chrono::seconds(30)){cerr<<"time cap; incomplete\n";exit(2);}
}
template<int V> using Adj=array<B,V>;
template<int V> Adj<V> adjacency(const vector<E>& edges){
 Adj<V> A{};
 for(auto [x,y]:edges){
  assert(0<=x&&x<y&&y<V&&!(A[x]&bit(y)));
  A[x]|=bit(y);A[y]|=bit(x);
 }
 for(B a:A)assert(popcount(a)==3);
 return A;
}

template<int V> int cutClass(const vector<E>& edges,B triangles=0){
 auto A=adjacency<V>(edges);
 const auto toggle=[&](int k){auto [u,v]=edges[k];A[u]^=bit(v);A[v]^=bit(u);};
 const auto reach=[&](){
  B seen=1,q=1;
  while(q){B z=A[take(q)]&~seen;q|=z;seen|=z;}
  return seen;
 };
 assert(reach()==bit(V)-1);
 for(int i=0;i<int(edges.size());i++){
  toggle(i);
  if(reach()!=bit(V)-1)return 1;
  toggle(i);
 }
 for(int i=0;i<int(edges.size());i++){
  toggle(i);
  for(int j=i+1;j<int(edges.size());j++){
   toggle(j);
   if(reach()!=bit(V)-1)return 2;
   toggle(j);
  }
  toggle(i);
 }
 for(int i=0;i<int(edges.size());i++){
  toggle(i);
  for(int j=i+1;j<int(edges.size());j++){
   toggle(j);
   for(int k=j+1;k<int(edges.size());k++){
    toggle(k);B side=reach();toggle(k);
    int nn=popcount(side);
    if(nn>1&&nn<V-1){
     if(triangles&&min(nn,V-nn)==3){
      if(nn>V/2)side^=bit(V)-1;
      if((side&triangles)==side)continue;
     }
     return 3;
    }
   }
   toggle(j);
  }
  toggle(i);
 }
 return 4;
}
template<int V> vector<B> trianglesOf(const Adj<V>& A){
 vector<B> ts;
 for(int a=0;a<V;a++)for(B bs=A[a]&~(bit(a+1)-1);bs;){
  const int b=take(bs);
  for(B cs=A[a]&A[b]&~(bit(b+1)-1);cs;)
   ts.push_back(bit(a)|bit(b)|bit(take(cs)));
 }
 sort(ts.begin(),ts.end());return ts;
}
struct Expanded{vector<E> edges;uint64_t eligible;};
Expanded expand(const vector<E>& E0,B t,bool literalCut){
 const auto A=adjacency<n>(E0);
 array<array<int,n>,n> port{};
 for(auto& a:port)a.fill(-1);
 array<int,N> retract{};
 iota(retract.begin(),retract.end(),0);
 vector<B> expectedTriangles;
 vector<E> E1;
 int z=n;
 for(B q=t;q;){
  const int i=take(q);
  array<int,3> a{i,z,z+1};
  retract[z]=retract[z+1]=i;z+=2;
  expectedTriangles.push_back(bit(a[0])|bit(a[1])|bit(a[2]));
  for(int j=0;j<3;j++)for(int k=j+1;k<3;k++)E1.emplace_back(a[j],a[k]);
  B nbr=A[i];for(int v:a){assert(nbr);const int x=take(nbr);assert(0<=x&&x<n);port[i][x]=v;}
  assert(!nbr);
 }
 assert(z==N&&expectedTriangles.size()==2);
 for(auto [u,v]:E0){
  int x=(t&bit(u))?port[u][v]:u,y=(t&bit(v))?port[v][u]:v;
  assert(x>=0&&y>=0&&x!=y);
  E1.emplace_back(min(x,y),max(x,y));
 }
 sort(E1.begin(),E1.end());
 assert(E1.size()==33);
 const auto Eadj=adjacency<N>(E1);
 sort(expectedTriangles.begin(),expectedTriangles.end());
 assert(trianglesOf<N>(Eadj)==expectedTriangles);
 // Independent literal contraction and markability audit from the
 // validated expanded triangles, not from the construction map.
 vector<B> literal;
 for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(Eadj[a]&bit(b))
  for(int c=b+1;c<N;c++)if((Eadj[a]&bit(c))&&(Eadj[b]&bit(c)))literal.push_back(bit(a)|bit(b)|bit(c));
 assert(literal.size()==2);
 array<int,N> map{};
 iota(map.begin(),map.end(),0);
 B sterile=0;
 for(B tri:literal){
  assert(!(sterile&tri));sterile|=tri;
  const int center=countr_zero(tri);
  for(B q=tri;q;)map[take(q)]=center;
 }
 assert(map==retract);
 vector<E> back;
 uint64_t eligible=0;
 for(int j=0;j<33;j++){
  const auto[u,v]=E1[j];
  if(map[u]==map[v])continue;
  assert(!(sterile&bit(u))||!(sterile&bit(v)));
  if(!(sterile&(bit(u)|bit(v))))eligible|=uint64_t(1)<<j;
  back.emplace_back(min(map[u],map[v]),max(map[u],map[v]));
 }
 sort(back.begin(),back.end());assert(back==E0&&popcount(eligible)==21);
 if(literalCut)assert(cutClass<N>(E1,sterile)==4);
 return {E1,eligible};
}




template<int V> vector<B> squareSets(const Adj<V>& A){
 vector<B> out;
 for(int i=0;i<V;i++)for(int j=i+1;j<V;j++){
  for(B a=A[i]&A[j];a;){
   const int k=take(a);
   for(B b=a;b;){
    const int l=take(b);
    // The vertices i,j are the lexicographically smaller opposite pair.
    if(i<k)out.push_back(bit(i)|bit(j)|bit(k)|bit(l));
   }
  }
 }
 sort(out.begin(),out.end());
 assert(adjacent_find(out.begin(),out.end())==out.end());
 return out;
}

using Perm=array<int,n>;
vector<Perm> automorphisms(const Adj<n>& A){
 // Distance shell counts are invariant under every automorphism.
 array<array<int,n>,n> color{};
 for(int u=0;u<n;u++){
  B q=bit(u),visited=q;
  for(int j=0;q;j++){
   color[u][j]=popcount(q);
   B p=0;for(B x=q;x;)p|=A[take(x)];
   q=p&~visited;visited|=q;
  }
  assert(visited==bit(n)-1);
 }
 vector<Perm> all;
 Perm image{};image.fill(-1);
 uint64_t local=0;
 auto rec=[&](auto&& self,B domain,B range)->void{
  if(++autNodes>autoNodeCap||++local>autOneCap){cerr<<"automorphism cap; incomplete\n";exit(2);}
  if(domain==0){
   for(int u=0;u<n;u++)for(int v=0;v<n;v++)
    assert(bool(A[u]&bit(v))==bool(A[image[u]]&bit(image[v])));
   all.push_back(image);return;
  }
  int chosen=-1;B accept=0;
  for(B d=domain;d;){
   const int u=take(d);
   B good=0;
   for(B r=range;r;){
    const int v=take(r);
    if(color[u]!=color[v])continue;
    bool ok=true;
    for(B q=(bit(n)-1)^domain;q;){
     const int w=take(q);
     if(bool(A[u]&bit(w))!=bool(A[v]&bit(image[w]))){ok=false;break;}
    }
    if(ok)good|=bit(v);
   }
   if(!good)return;
   if(chosen<0||popcount(good)<popcount(accept)){chosen=u;accept=good;}
  }
  for(B r=accept;r;){
   const int v=take(r);image[chosen]=v;
   self(self,domain^bit(chosen),range^bit(v));
  }
  image[chosen]=-1;
 };
 rec(rec,bit(n)-1,bit(n)-1);
 sort(all.begin(),all.end());
 assert(!all.empty()&&adjacent_find(all.begin(),all.end())==all.end());
 for(int i=0;i<n;i++)assert(all.front()[i]==i);
 autTotal+=all.size();maxAuto=max<uint64_t>(maxAuto,all.size());maxNodes=max(maxNodes,local);
 return all;
}

array<array<uint64_t,7>,28> choose{};
constexpr uint64_t n0=192'209, nPilot=16, callsCap=30'000'000, localCap=100'000, memoCap=100'000;
constexpr uint64_t choices6=54'264;
uint64_t calls=0,localCalls=0,maxCalls=0;
void init(){
 choose[0][0]=1;
 for(int i=1;i<=27;i++){
  choose[i][0]=1;
  for(int j=1;j<=6;j++)choose[i][j]=choose[i-1][j-1]+choose[i-1][j];
 }
 assert(choose[21][6]==choices6);
}

struct Cycle{ B vertices,duplicate; vector<int> inside,spokes; };
struct Core{
 vector<E> edges;
 Adj<n> A;
 array<array<int,n>,n> ix;
 vector<Cycle> q,p,h;
 explicit Core(const vector<E>& es):edges(es),A(adjacency<n>(es)){
  for(auto& x:ix)x.fill(-1);
  for(int i=0;i<27;i++){auto [u,v]=es[i];ix[u][v]=ix[v][u]=i;}
  q=cycles(4);p=cycles(5);h=cycles(6);
 }
 vector<Cycle> cycles(int length)const{
  vector<Cycle> out;
  array<int,6> path{};
  auto go=[&](auto&&self,int r,int u,B used,int d)->void{
   if(d==length){
    if(!(A[u]&bit(r))||path[1]>u)return;
    Cycle o{used,0,{},{}};
    B neighbors=0;
    for(int i=0;i<length;i++){
     const int x=path[i],y=path[(i+1)%length],z=path[(i+length-1)%length];
     const B outside=A[x]&~(bit(y)|bit(z));
     assert(popcount(outside)==1);
     if(outside&used)return;
     const int w=countr_zero(outside);
     if(outside&neighbors)o.duplicate|=outside;
     neighbors|=outside;
     o.inside.push_back(ix[x][y]);o.spokes.push_back(ix[x][w]);
    }
    const B left=(bit(n)-1)^used;
    B reached=left&(-left),queue=reached;
    while(queue){B add=A[take(queue)]&left&~reached;reached|=add;queue|=add;}
    assert(reached==left);
    out.push_back(o);return;
   }
   for(B q=A[u]&~(used|(bit(r)-1));q;){
    int v=take(q);path[d]=v;self(self,r,v,used|bit(v),d+1);
   }
  };
  for(int r=0;r<n;r++){path[0]=r;go(go,r,r,bit(r),1);}
  return out;
 }
};

array<B,27> conflict{};
unordered_map<B,uint64_t> cache;
uint64_t cacheHits=0,maxMemo=0;
uint64_t solve(B q,int k){
 if(++calls>callsCap||++localCalls>localCap){cerr<<"square-pentagon DP call cap; incomplete\n";exit(2);}
 if(calls%65536==1)deadline();
 if(!k)return 1;
 if(popcount(q)<k)return 0;
 const B key=(q<<3)|k;
 if(auto it=cache.find(key);it!=cache.end()){++cacheHits;return it->second;}
 int e=-1,largest=0;
 for(B a=q;a;){
  const int f=take(a),degree=popcount(conflict[f]&q);
  if(degree>largest){e=f;largest=degree;}
 }
 if(e<0)return choose[popcount(q)][k];
 q^=bit(e);
 const auto no=solve(q,k),yes=solve(q&~conflict[e],k-1);
 if(cache.size()>=memoCap){cerr<<"square-pentagon DP memo cap; incomplete\n";exit(2);}
 cache.emplace(key,no+yes);
 return no+yes;
}
void fold(uint64_t& d,uint64_t x){for(int i=0;i<8;i++){d^=x&255;d*=0x100000001b3ULL;x>>=8;}}
constexpr uint64_t NONE=0xcbf29ce484222325ULL;
uint64_t visits=0,globalVerdict=NONE,manifestDigest=NONE,preDigest=NONE;
array<bool,4096> chart{},oldAccept{};
void initHex(){
 for(int p:{3,9,65,7,11,67,69,70,73,76,81,82,97,193,194,321,324,577})
  for(int a=0;a<6;a++)for(int d:{-1,1}){
   int key=0;
   for(int j=0;j<6;j++){
    const int v=(a+d*j+6)%6,e=d==1?v:(v+5)%6;
    if(p&1<<j)key|=1<<e;
    if(p&1<<(j+6))key|=1<<(v+6);
   }
   chart[key]=true;
  }
 assert(count(chart.begin(),chart.end(),true)==171);
 for(int z=0;z<4096;z++){
  const int inside=z&63,outside=z>>6;
  if(popcount(B(inside))>=4)continue;
  for(int p=outside;;p=(p-1)&outside){
   if(chart[inside|(p<<6)]){oldAccept[z]=true;break;}
   if(!p)break;
  }
 }
}
int verdict(B chosen,const vector<const Cycle*>& H){
 bool pure=false;
 for(const auto h:H){
  int m=0;
  for(int j=0;j<6;j++){
   if(chosen&bit(h->inside[j]))m|=1<<j;
   if(chosen&bit(h->spokes[j]))m|=1<<(j+6);
  }
  if(oldAccept[m])return 1;
  pure|=popcount(B(m&63))>=4;
 }
 return pure?2:0;
}
struct Scope{int j,start,stop,active,square,post;};
constexpr array<Scope,124> allowedShards{{
 {1,1184,2368,994,1112692,333107},
 {2,2368,3552,1061,1106691,364953},
 {3,3552,4736,1037,1121744,335796},
 {4,4736,5921,1036,1122049,372915},
 {5,5921,7105,1040,1101255,391775},
 {6,7105,8289,1082,1132671,430428},
 {7,8289,9473,1059,1152392,352214},
 {8,9473,10657,995,1152082,281450},
 {9,10657,11842,994,1122509,324408},
 {10,11842,13026,1111,1108664,460993},
 {11,13026,14210,1013,1140888,323234},
 {12,14210,15394,1052,1140449,367279},
 {13,15394,16578,1062,1140201,477547},
 {14,16578,17763,1062,1122912,421945},
 {15,17763,18947,1047,1146246,369745},
 {16,18947,20131,1028,1173897,313234},
 {17,20131,21315,1037,1149752,348977},
 {18,21315,22499,1040,1132151,408031},
 {19,22499,23684,1038,1138080,362861},
 {20,23684,24868,1059,1120895,425757},
 {21,24868,26052,1026,1136233,362658},
 {22,26052,27236,1020,1147084,306572},
 {23,27236,28420,1024,1155691,336832},
 {24,28420,29605,1041,1149375,369256},
 {25,29605,30789,1050,1133540,497998},
 {26,30789,31973,1086,1144280,499063},
 {27,31973,33157,992,1142404,288630},
 {28,33157,34341,1040,1125343,331748},
 {29,34341,35526,985,1121377,275531},
 {30,35526,36710,1047,1143725,366886},
 {31,36710,37894,1092,1091992,445277},
 {33,39078,40262,1078,1092374,425571},
 {34,40262,41447,1022,1152441,308698},
 {35,41447,42631,1020,1129006,362586},
 {36,42631,43815,1039,1131495,384923},
 {37,43815,44999,1031,1142680,311492},
 {38,44999,46183,1079,1121366,516798},
 {39,46183,47368,1081,1115872,417026},
 {40,47368,48552,1100,1107752,490576},
 {41,48552,49736,1063,1156941,430589},
 {42,49736,50920,1056,1136530,344793},
 {43,50920,52104,1081,1126728,441848},
 {44,52104,53289,1027,1128751,351333},
 {45,53289,54473,1073,1114426,421323},
 {46,54473,55657,1062,1100792,365748},
 {47,55657,56841,1114,1091926,438530},
 {48,56841,58025,1049,1127236,428190},
 {49,58025,59210,1012,1144356,325707},
 {50,59210,60394,1084,1122750,482978},
 {51,60394,61578,1048,1146207,379637},
 {52,61578,62762,1064,1136637,401231},
 {53,62762,63946,1107,1088574,470342},
 {54,63946,65131,1119,1115207,517905},
 {55,65131,66315,1079,1131833,487761},
 {56,66315,67499,1051,1136617,387887},
 {57,67499,68683,1018,1116216,362441},
 {58,68683,69867,1056,1107293,437658},
 {59,69867,71052,1089,1110973,461719},
 {60,71052,72236,1080,1149018,419387},
 {61,72236,73420,1020,1158951,362960},
 {62,73420,74604,1090,1119882,534939},
 {63,74604,75789,1064,1082810,439944},
 {65,76973,78157,1065,1113092,478444},
 {66,78157,79341,994,1173538,323580},
 {67,79341,80525,992,1171641,344232},
 {68,80525,81710,1087,1128431,438451},
 {69,81710,82894,1000,1162224,338402},
 {70,82894,84078,1072,1167068,344089},
 {71,84078,85262,1014,1168772,326273},
 {72,85262,86446,1037,1147897,354984},
 {73,86446,87631,1000,1176193,295754},
 {74,87631,88815,1074,1161117,381184},
 {75,88815,89999,1071,1130115,464935},
 {76,89999,91183,1060,1161309,360116},
 {77,91183,92367,1044,1163986,350664},
 {78,92367,93552,1083,1147057,426000},
 {79,93552,94736,1097,1116910,429499},
 {80,94736,95920,1068,1149282,398347},
 {81,95920,97104,1048,1132800,302911},
 {82,97104,98288,1079,1124952,440791},
 {83,98288,99473,1081,1147460,456054},
 {84,99473,100657,1079,1120122,471829},
 {85,100657,101841,1083,1117303,442685},
 {86,101841,103025,1053,1138749,372219},
 {87,103025,104209,1098,1107763,488978},
 {88,104209,105394,1074,1136375,393546},
 {89,105394,106578,1054,1133559,445660},
 {90,106578,107762,1048,1135274,383251},
 {91,107762,108946,1062,1126991,409745},
 {92,108946,110130,1132,1104461,560606},
 {93,110130,111315,1069,1130476,487722},
 {94,111315,112499,988,1129101,315498},
 {95,112499,113683,1031,1154068,309437},
 {97,114867,116051,1045,1169037,393239},
 {98,116051,117236,1031,1155703,297809},
 {99,117236,118420,1068,1149824,392307},
 {100,118420,119604,1026,1166471,310757},
 {101,119604,120788,1024,1152765,418406},
 {102,120788,121972,1092,1156278,443392},
 {103,121972,123157,1068,1141797,410175},
 {104,123157,124341,1094,1131370,432839},
 {105,124341,125525,1054,1132656,385667},
 {106,125525,126709,1030,1124723,347079},
 {107,126709,127893,1042,1098397,353191},
 {108,127893,129078,1056,1127487,380565},
 {109,129078,130262,1063,1153406,411215},
 {110,130262,131446,1109,1097348,472028},
 {111,131446,132630,1089,1124867,445864},
 {112,132630,133814,996,1157868,294558},
 {113,133814,134999,1087,1104314,455474},
 {114,134999,136183,1020,1125799,290523},
 {115,136183,137367,1026,1126114,390370},
 {116,137367,138551,1020,1138591,380083},
 {117,138551,139735,1057,1102984,372333},
 {118,139735,140920,1068,1133879,507347},
 {119,140920,142104,1054,1104292,475676},
 {120,142104,143288,1036,1147963,411954},
 {121,143288,144472,1041,1137245,420317},
 {122,144472,145656,1035,1144594,338948},
 {123,145656,146841,1058,1130548,443386},
 {124,146841,148025,1050,1120093,434626},
 {125,148025,149209,1098,1126477,473910},
 {126,149209,150393,1098,1129526,503752},
 {127,150393,151578,1102,1109358,464789}
}};
constexpr uint64_t HARD_SHARD=560606,ONE=1716;
struct Pre{uint64_t idx,ord,gid,T,q,overlap,square,post;};
vector<Pre> readPre(const string& file,const Scope&s){
 ifstream f(file);assert(f);
 vector<Pre> rows;
 uint64_t active=0,sq=0,pe=0;
 for(string line;getline(f,line);){
  string w;Pre p{};istringstream r(line);
  r>>w>>p.idx>>p.ord>>p.gid>>p.T>>p.q>>p.overlap>>p.square>>p.post;
  assert(r&&w=="row"&&p.idx<192209&&p.ord<622497&&p.gid<5646&&p.q==2&&p.overlap==0&&popcount(p.T)==2&&p.T<bit(18));
  assert(p.post<=p.square&&p.square<=ONE);
  if(!rows.empty())assert(rows.back().idx<p.idx&&rows.back().ord<p.ord&&rows.back().gid<=p.gid);
  if(rows.size()>=uint64_t(s.stop-s.start)){cerr<<"row cap; incomplete\n";exit(2);}
  for(auto z:{p.idx,p.ord,p.gid,p.T,p.q,p.overlap,p.square,p.post})fold(preDigest,z);
  rows.push_back(p);active+=p.post!=0;sq+=p.square;pe+=p.post;
 }
 assert(rows.size()==uint64_t(s.stop-s.start)&&active==uint64_t(s.active)&&sq==uint64_t(s.square)&&pe==uint64_t(s.post));
 return rows;
}
vector<vector<E>> readCores(const string& p){
 ifstream f(p);assert(f);
 vector<vector<E>> out;
 for(string line;getline(f,line);)if(line.rfind("g4 core ",0)==0){
  string w;int gid=-1;istringstream r(line);
  r>>w;assert(w=="g4");r>>w;assert(w=="core");r>>gid;assert(gid==int(out.size()));r>>w;assert(w==":");
  vector<E> es;
  for(string a;r>>a;){
   const auto k=a.find('-');assert(k!=string::npos);
   es.emplace_back(stoi(a.substr(0,k)),stoi(a.substr(k+1)));
  }
  assert(es.size()==27&&is_sorted(es.begin(),es.end()));
  out.push_back(es);
 }
 assert(out.size()==cores);
 return out;
}
int main(int argc,char** argv){
 assert(argc==4);const int j=stoi(argv[1]);
 const auto it=find_if(allowedShards.begin(),allowedShards.end(),[&](Scope s){return s.j==j;});
 assert(it!=allowedShards.end());
 const auto s=*it;
 assert(s.start==j*151578/128&&s.stop==(j+1)*151578/128&&s.post<=int(HARD_SHARD));
 init();initHex();
 const auto rows=readPre(argv[3],s);
 const auto cores=readCores(argv[2]);
 int last=-1;
 vector<Perm> perms;
 uint64_t peActive=0,directActive=0,sqTotal=0,oldTotal=0,pureTotal=0,directTotal=0,maxDirect=0,hexTypes=0,hexInc=0;
 for(const auto& r:rows){
  deadline();
  const auto& es=cores.at(r.gid);
  const Core C(es);
  if(last!=int(r.gid)){last=r.gid;perms=automorphisms(C.A);}
  const auto [u,v]=[&](){B T=r.T;const int a=take(T),b=take(T);assert(!T);return pair{a,b};}();
  assert(!(C.A[u]&bit(v)));
  for(const auto& p:perms)assert((pair{min(p[u],p[v]),max(p[u],p[v])}>=pair{u,v}));
  vector<const Cycle*> Q,P,H;
  for(const auto& q:C.q)if(!(q.vertices&r.T))Q.push_back(&q);
  assert(Q.size()==2&&!(Q[0]->vertices&Q[1]->vertices));
  for(const auto& p:C.p)if(!(p.vertices&r.T)&&!(p.duplicate&~r.T))P.push_back(&p);
  if(r.post){
   for(const auto& h:C.h)if(!(h.vertices&r.T)&&!(h.duplicate&~r.T))H.push_back(&h);
   hexTypes+=!H.empty();hexInc+=H.size();
  }
  B a=0;
  for(int k=0;k<27;k++){const auto [x,y]=es[k];if(!(r.T&(bit(x)|bit(y))))a|=bit(k);}
  assert(popcount(a)==21);
  conflict.fill(0);
  const auto add=[&](int x,int y){
   assert(x!=y);
   if((a&bit(x))&&(a&bit(y))){conflict[x]|=bit(y);conflict[y]|=bit(x);}
  };
  for(const auto q:Q){
   assert(!q->duplicate);
   for(int k:q->inside)a&=~bit(k);
   for(int k:{0,1})add(q->spokes[k],q->spokes[k+2]);
  }
  localCalls=0;cache.clear();
  const auto sq=solve(a,6);
  maxMemo=max<uint64_t>(maxMemo,cache.size());
  for(const auto p:P)for(int k=0;k<5;k++){
   for(int b=k+1;b<5;b++)add(p->inside[k],p->inside[b]);
   for(int d:{0,1,3})add(p->inside[k],p->spokes[(k+d)%5]);
  }
  cache.clear();
  const auto pe=solve(a,6);
  assert(sq==r.square&&pe==r.post);
  maxCalls=max(maxCalls,localCalls);maxMemo=max<uint64_t>(maxMemo,cache.size());
  uint64_t local=0,old=0,pure=0,direct=0,foldLocal=NONE;
  if(pe){
   if(peActive>=uint64_t(s.active)){cerr<<"active-row cap; incomplete\n";exit(2);}
   ++peActive;
   const auto visit=[&](auto&&self,B left,B chosen,int k)->void{
    if(!k){
     if(visits>=uint64_t(s.post)||visits>=HARD_SHARD||local>=r.post){
      cerr<<"post-pentagon budget; incomplete\n";exit(2);
     }
     ++visits;++local;
     if(visits%65536==1)deadline();
     const int code=verdict(chosen,H);
     old+=code==1;pure+=code==2;direct+=code==0;
     fold(foldLocal,chosen);fold(foldLocal,code);
     for(auto d:{r.idx,chosen,uint64_t(code)})fold(globalVerdict,d);
     return;
    }
    while(popcount(left)>=k){const int e=take(left);self(self,left&~conflict[e],chosen|bit(e),k-1);}
   };
   visit(visit,a,0,6);
  }
  assert(local==pe&&old+pure+direct==pe);
  sqTotal+=sq;oldTotal+=old;pureTotal+=pure;directTotal+=direct;directActive+=direct!=0;maxDirect=max(maxDirect,direct);
  for(auto n:{r.idx,r.ord,r.gid,r.T,sq,pe,old,pure,direct,foldLocal})fold(manifestDigest,n);
  cout<<"row "<<r.idx<<' '<<r.ord<<' '<<r.gid<<' '<<r.T<<' '<<sq<<' '<<pe<<' '
      <<old<<' '<<pure<<' '<<direct<<' '<<hex<<foldLocal<<dec<<'\n';
 }
 assert(peActive==uint64_t(s.active)&&sqTotal==uint64_t(s.square)&&visits==uint64_t(s.post));
 assert(oldTotal+pureTotal+directTotal==visits);
 cout<<"block "<<j<<" disjoint ordinals "<<s.start<<' '<<s.stop<<" rows "<<rows.size()<<" active "<<peActive
     <<" zero "<<rows.size()-peActive<<" geometry expansions 0 witnesses 0\n";
 cout<<"post-square "<<sqTotal<<" post-pentagon "<<visits<<" old-hex "<<oldTotal<<" pure-hex "<<pureTotal
     <<" direct obligations "<<directTotal<<" active direct "<<directActive<<" max direct "<<maxDirect<<'\n';
 cout<<"clean hex active "<<hexTypes<<" clean incidence "<<hexInc<<" symbolic calls "<<calls
     <<" max calls/type "<<maxCalls<<" pre-fold "<<hex<<preDigest<<" manifest-fold "<<manifestDigest
     <<" verdict-fold "<<globalVerdict<<dec<<'\n';
}
