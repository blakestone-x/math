#include <algorithm>
#include <bit>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int main(){
 const int INF=100000000;
 for(int h=1;h<=7;h++){
  const int V=1<<h;
  vector<int> c(V),pop(V);
  for(int s=1;s<V;s++){
   pop[s]=popcount((unsigned)s);
   int empties=0;
   for(int k=0;k<h&&!(s>>k&1);k++)empties++;
   for(int k=h-1;k>=0&&!(s>>k&1);k--)empties++;
   c[s]=4*pop[s]+empties;
  }
  c[0]=2*h;
  // A = prefix union ending just before this column.
  // B = suffix union starting at this column; initial B can be any mask.
  vector<int> old(V*V,INF),next(V*V);
  for(int b=0;b<V;b++)old[b]=0;
  for(int w=1;w<=9;w++){
   fill(next.begin(),next.end(),INF);
   for(int a=0;a<V;a++)for(int s=0;s<V;s++){
    int an=a|s;
    const int d=c[s]+(h-pop[an])+h;
    for(int bn=0;bn<V;bn++){
     int b=s|bn;
     int q=old[a*V+b]+d-pop[b];
     int t=an*V+bn;
     next[t]=min(next[t],q);
    }
   }
   swap(old,next);
   int v=INF;
   for(int a=0;a<V;a++)v=min(v,old[a*V]);
   assert(v<INF);
   if(w>=h)cout<<h<<" "<<w<<" "<<4*h*w-v<<" "<<v<<"\n";
  }
 }
}
