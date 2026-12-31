#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
using namespace std;
struct RingTest{
 string name;int n,bits,base,mask,N,id;bool tri,poly;vector<pair<int,int>> pos;int idx[5][5];
 RingTest(string nm,int n_,int bits_,bool tri_,bool poly_):name(nm),n(n_),bits(bits_),base(1<<bits),mask(base-1),tri(tri_),poly(poly_){
 for(int i=0;i<5;++i)for(int j=0;j<5;++j)idx[i][j]=-1;
 for(int i=0;i<n;++i)for(int j=0;j<n;++j)if(!tri||i<=j){idx[i][j]=pos.size();pos.push_back({i,j});}
 N=1<<(bits*pos.size());id=0;for(int i=0;i<n;++i)id|=1<<(bits*idx[i][i]);
 }
 int add(int a,int b){return poly?(a^b):((a+b)&mask);}
 int mul(int a,int b){if(!poly)return a*b&mask;int x=0;for(int j=0;j<bits;++j)if(b>>j&1)x^=a<<j;return x&mask;}
 int get(int x,int i,int j){int k=idx[i][j];return k<0?0:(x>>(bits*k)&mask);}
 int prod(int a,int b){int out=0;for(int l=0;l<(int)pos.size();++l){auto[i,j]=pos[l];int x=0;for(int k=0;k<n;++k)x=add(x,mul(get(a,i,k),get(b,k,j)));out|=x<<(bits*l);}return out;}
 bool unit(int a){if(tri){for(int i=0;i<n;++i)if(!(get(a,i,i)&1))return false;return true;}assert(n==2);return (((get(a,0,0)&1)*(get(a,1,1)&1))^((get(a,0,1)&1)*(get(a,1,0)&1)))!=0;}
 void run(){
 vector<int> units,non;for(int a=0;a<N;++a)(unit(a)?units:non).push_back(a);
 vector<uint8_t> fact(N),seen(N),reach(N);long long products=0;for(int a:non)for(int b:non){fact[prod(a,b)]=1;++products;}
 vector<int> gens;int pcount=0,orbits=0,extra=0;for(int a:non)if(!fact[a]){++pcount;if(!seen[a]){++orbits;gens.push_back(a);for(int u:units)for(int v:units)seen[prod(prod(u,a),v)]=1;}}
 for(int a:non)assert(bool(seen[a])==!fact[a]);
 if(bits==1){ // diagonal primitive corners are fields
  if(tri){for(int i=0;i<n;++i){gens.push_back(id^(1<<(bits*idx[i][i])));++extra;}}
  else{gens.push_back(id^1);++extra;}
 }
 int req=gens.size();assert(req==orbits+extra);
 gens.insert(gens.end(),units.begin(),units.end());vector<int> queue;queue.push_back(id);reach[id]=1;
 for(size_t i=0;i<queue.size();++i)for(int b:gens){int y=prod(queue[i],b);if(!reach[y]){reach[y]=1;queue.push_back(y);}}
 assert((int)queue.size()==N);
 cout<<name<<" elements="<<N<<" nonunit_products="<<products<<" prime_elements="<<pcount<<" prime_orbits="<<orbits<<" mandatory_projections="<<extra<<" generated="<<queue.size()<<" PASS\n";
 }};
int main(){RingTest("F2[t]/t^3",1,3,true,true).run();RingTest("F2[t]/t^4",1,4,true,true).run();RingTest("Z/16",1,4,true,false).run();RingTest("UT3(F2)",3,1,true,false).run();RingTest("UT4(F2)",4,1,true,false).run();RingTest("UT2(Z4)",2,2,true,false).run();RingTest("M2(F2)",2,1,false,false).run();RingTest("M2(Z8)",2,3,false,false).run();RingTest("M2(F2[t]/t^3)",2,3,false,true).run();}
