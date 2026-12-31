#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
struct Stats { long long rings=0,elements=0,products=0,prime=0,orbits=0,required=0,generated=0; };
void run(int t,int mask, Stats &st){
 vector<pair<int,int>> edges;for(int i=0;i<t;++i)for(int j=0;j<t;++j)if(mask>>(i*t+j)&1)edges.push_back({i,j});
 int e=edges.size(),full=(1<<t)-1,N=1<<(t+e);
 vector<int> left(1<<t),right(1<<t);for(int x=0;x<=full;++x)for(int l=0;l<e;++l){auto[i,j]=edges[l];left[x]|=((x>>i)&1)<<l;right[x]|=((x>>j)&1)<<l;}
 auto mul=[&](int a,int b){int x=a&full,y=b&full;return (x&y)|((((b>>t)&left[x])^((a>>t)&right[y]))<<t);};
 vector<int> non,units;for(int a=0;a<N;++a)((a&full)==full?units:non).push_back(a);
 vector<uint8_t> fact(N),seen(N);for(int a:non)for(int b:non){fact[mul(a,b)]=1;++st.products;}
 vector<int> gens;
 auto expected=[&](int a){int def=full^(a&full),rad=a>>t;assert(def);for(int K=def;K;K=(K-1)&def){int U=0;for(int l=0;l<e;++l)if(rad>>l&1){auto[i,j]=edges[l];if((def>>i&1)&&(K>>j&1))U|=1<<i;}if((U&~K)==0&&U!=def)return false;}return true;};
 for(int a:non){bool prime=!fact[a];assert(prime==expected(a));if(prime){++st.prime;if(!seen[a]){++st.orbits;gens.push_back(a);for(int u:units)for(int v:units)seen[mul(mul(u,a),v)]=1;}}}
 for(int i=0;i<t;++i)if(!(mask>>(i*t+i)&1)){gens.push_back(full^(1<<i));++st.required;}
 // all unit and selected generators, direct reachability by multiplication
 vector<uint8_t> reached(N);vector<int> queue;queue.push_back(full);reached[full]=1;
 gens.insert(gens.end(),units.begin(),units.end());
 for(size_t i=0;i<queue.size();++i)for(int b:gens){int y=mul(queue[i],b);if(!reached[y]){reached[y]=1;queue.push_back(y);}}
 assert(queue.size()==size_t(N));st.generated+=queue.size();st.elements+=N;++st.rings;
}
int main(){for(int t=1;t<=3;++t){Stats s;for(int mask=0;mask<(1<<(t*t));++mask)run(t,mask,s);cout<<"vertices="<<t<<" rings="<<s.rings<<" elements="<<s.elements<<" nonunit_products="<<s.products<<" prime_elements="<<s.prime<<" prime_orbits="<<s.orbits<<" mandatory_projections="<<s.required<<" generated="<<s.generated<<" PASS\n";}}
