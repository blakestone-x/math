#include <algorithm>
#include <array>
#include <bit>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using P=array<int,2>;
vector<P> edges(int n) {vector<P> E;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)E.push_back({i,j});return E;}
int endpoints(P e){return (1<<e[0])|(1<<e[1]);}
bool cross(P e,P f){return (e[0]<f[0]&&f[0]<e[1]&&e[1]<f[1])||(f[0]<e[0]&&e[0]<f[1]&&f[1]<e[1]);}
int main(){
 for(auto [n,k] : vector<P>{{7,4},{6,3},{5,2}}){
  auto E=edges(n); unsigned u=1u<<E.size();vector<unsigned> bad(E.size()),contained(1<<n);
  for(unsigned i=0;i<E.size();i++){
   for(unsigned j=0;j<i;j++)if(!(endpoints(E[i])&endpoints(E[j]))&&!cross(E[i],E[j]))bad[i]|=1u<<j;
   for(unsigned s=0;s<contained.size();s++)if((s&endpoints(E[i]))==endpoints(E[i]))contained[s]|=1u<<i;
  }
  map<int,int> out;
  for(unsigned g=0;g<u;g++){
   bool good=true;for(unsigned i=0;i<E.size();i++)if((g>>i&1)&&(g&bad[i])){good=false;break;}
   if(!good)continue;
   unsigned s=0;for(unsigned x=0;x<contained.size();x++)if(popcount(x)==k&&!(contained[x]&g))s|=x;
   if(!s)for(unsigned i=0;i<E.size();i++)if((g>>i&1)!=(unsigned)(E[i][1]-E[i][0]==3||E[i][1]-E[i][0]==4))return 4;
   out[popcount(s)]++;
  }
  cout<<n<<"/"<<k;for(auto [a,b]:out)cout<<" "<<a<<":"<<b;cout<<"\n";
 }
 auto E=edges(7);
 array<array<int,7>,7> id;
 for(unsigned i=0;i<E.size();i++)id[E[i][0]][E[i][1]]=id[E[i][1]][E[i][0]]=i;
 unsigned labeled=0, pass=0;
 for(unsigned d=0;d<(1u<<21);d++){
  if(popcount(d)<4||popcount(d)>7)continue;
  array<int,7> deg{};bool ok=true;
  for(int i=0;i<21&&ok;i++)if(d>>i&1){
   for(int p:E[i])++deg[p];
   for(int j=0;j<i;j++)if((d>>j&1)&&!(endpoints(E[i])&endpoints(E[j]))&&!cross(E[i],E[j])){ok=false;break;}
  }
  if(!ok||*min_element(deg.begin(),deg.end())<1||*max_element(deg.begin(),deg.end())>3)continue;
  for(int z=1;z<=3;z++){
   int t=id[0][z];if(d>>t&1)continue;
   vector<unsigned> sides[2];int s=0;
   for(int p:{0,z}){
    for(int x=0;x<7;x++)for(int y=x+1;y<7;y++){
     if(x==0||x==z||y==0||y==z)continue;
     unsigned a=(1u<<id[p][x])|(1u<<id[p][y]);
     if(!(a&d))sides[s].push_back(a);
    }
    s++;
   }
   for(auto a:sides[0])for(auto b:sides[1]){
    labeled++;
    unsigned m=a|b|(1u<<t);bool good=true;
    for(int i=0;i<21&&good;i++)if(m>>i&1)for(int j=0;j<21;j++)if((d|m)>>j&1){
     if((endpoints(E[i])&endpoints(E[j]))||cross(E[i],E[j]))continue;
     array<int,4>x{E[i][0],E[i][1],E[j][0],E[j][1]};
     sort(x.begin(),x.end());
     int diag=(d>>id[x[0]][x[2]]&1)+(d>>id[x[1]][x[3]]&1);
     if(diag<(int)(1+(d>>j&1))){good=false;break;}
    }
    pass+=good;
   }
  }
 }
 cout<<"outer "<<labeled<<" "<<pass<<"\n";
 if(labeled!=5960||pass)return 5;

}
