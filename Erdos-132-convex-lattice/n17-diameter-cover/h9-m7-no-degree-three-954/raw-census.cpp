#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using E=pair<int,int>;
int main(){
const vector<vector<E>> types={{{0, 3}, {0, 4}, {0, 5}, {1, 5}, {1, 6}, {2, 7}, {3, 8}}, {{0, 3}, {0, 4}, {0, 5}, {1, 5}, {2, 6}, {2, 7}, {3, 8}}, {{0, 3}, {0, 4}, {0, 5}, {1, 5}, {2, 6}, {3, 7}, {3, 8}}, {{0, 3}, {0, 4}, {0, 5}, {1, 6}, {1, 7}, {2, 7}, {3, 8}}, {{0, 3}, {0, 4}, {0, 5}, {1, 6}, {2, 6}, {2, 7}, {3, 8}}, {{0, 3}, {0, 4}, {0, 5}, {1, 6}, {2, 7}, {2, 8}, {3, 8}}, {{0, 3}, {0, 4}, {1, 4}, {1, 5}, {2, 6}, {2, 7}, {3, 8}}, {{0, 3}, {0, 4}, {1, 5}, {1, 6}, {2, 6}, {2, 7}, {3, 8}}, {{0, 4}, {0, 5}, {1, 5}, {1, 6}, {2, 6}, {2, 7}, {3, 8}}, {{0, 4}, {0, 5}, {1, 5}, {1, 6}, {2, 6}, {3, 7}, {3, 8}}, {{0, 4}, {0, 5}, {1, 5}, {1, 6}, {2, 7}, {3, 7}, {3, 8}}};
auto pc=[](int s){return __builtin_popcount(s);};
auto diagonal=[](E e,E f){array<int,4> p={e.first,e.second,f.first,f.second};sort(p.begin(),p.end());return array<E,2>{E{p[0],p[2]},E{p[1],p[3]}};};
auto meet=[&](E e,E f){auto [a,b]=e;auto [u,v]=f;if(a==u||a==v||b==u||b==v)return true;auto d=diagonal(e,f);return e==d[0]||e==d[1];};
for(int typ=0;typ<(int)types.size();typ++){const auto&U=types[typ];set<E> S(U.begin(),U.end());vector<E> Q;
for(int a=0;a<9;a++)for(int b=a+1;b<9;b++){E e={a,b};if(S.count(e))continue;bool ok=true;for(E f:U)if(!meet(e,f)){auto d=diagonal(e,f);if(!S.count(d[0])||!S.count(d[1]))ok=false;}if(ok)Q.push_back(e);}
for(int k=0;k<=4;k++){
vector<array<unsigned short,8>> forms;
for(int d=0;d<512;d++){if(pc(d)!=k)continue;array<unsigned short,8> P{};int j=0,c=0;for(int i=0;i<9;i++)if(d>>i&1){P[j++]=(1<<i)|(1<<((i+1)%9));c|=P[j-1];}for(int i=0;i<9;i++)if(j<8&&!(c>>i&1)){P[j++]=1<<i;c|=1<<i;}if(c!=511)continue;
auto fill=[&](auto&& self,int j,int step)->void{if(j==8){forms.push_back(P);return;}for(int h=step;h<9;h++){P[j]=1<<h;self(self,j+1,h);}};fill(fill,j,0);}
int marks=0,dmasks=0;
for(int dm=0;dm<(1<<(int)Q.size());dm++){int w=pc(dm);if(w+8+k<18||w+8+k+(int)U.size()>28)continue;
vector<E>D;for(int h=0;h<(int)Q.size();h++)if(dm>>h&1)D.push_back(Q[h]);bool ok=true;for(E a:D)for(E b:D)if(!meet(a,b)){auto ds=diagonal(a,b);if(!S.count(ds[0])&&!S.count(ds[1]))ok=false;}if(!ok)continue;
vector<int> mask;for(auto [a,b]:U)mask.push_back(1<<a|1<<b);for(auto [a,b]:D)mask.push_back(1<<a|1<<b);
vector<int> independent;for(int s=1;s<512;s++)if(all_of(mask.begin(),mask.end(),[&](int m){return (s&m)!=m;}))independent.push_back(s);
int count=0;for(auto&P:forms){bool ok=true;for(int s:independent){int total=pc(s);for(int p:P)if(!(s&p))total++;if(total>=9){ok=false;break;}}if(ok)count++;}
if(count)dmasks++;marks+=count;}
cout<<typ<<" "<<k<<" "<<forms.size()<<" "<<dmasks<<" "<<marks<<'\n';
}}}
