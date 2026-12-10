#include <algorithm>
#include <bit>
#include <iostream>
#include <vector>
using namespace std;
int main(int argc,char** argv){
 const int INF=10000;
 const int H=argc>1?stoi(argv[1]):7;
 for(int h=2;h<=H;h++){
  int V=1<<h, K=2*h, Q=K+1;
  vector<int> c(V),pop(V);
  for(int s=1;s<V;s++){
   pop[s]=popcount((unsigned)s);
   int blanks=0;
   for(int k=0;k<h&&!(s>>k&1);k++)blanks++;
   for(int k=h-1;k>=0&&!(s>>k&1);k--)blanks++;
   c[s]=4*pop[s]+blanks;
  }
  c[0]=2*h;
  vector<short> prev(V*V*Q,INF),next(V*V*Q);
  for(int b=0;b<V;b++)prev[b*Q]=0;
  for(int w=1;w<=h;w++){
   fill(next.begin(),next.end(),INF);
   for(int a=0;a<V;a++)for(int s=0;s<V;s++){
    const int an=a|s,r=pop[s], d=c[s]+2*h-pop[an];
    const int lo=pop[an], hi=min(K,(w-1)*h+r);
    if(lo>hi)continue;
    for(int bn=0;bn<V;bn++){
     int b=s|bn; const int cost=d-pop[b];
     auto u=prev.data()+(a*V+b)*Q;
     auto v=next.data()+(an*V+bn)*Q;
     for(int k=lo;k<=hi;k++){
      int q=u[k-r]+cost;
      if(q<v[k])v[k]=q;
     }
    }
   }
   swap(prev,next);
  }
  for(int k=0;k<=K;k++){
   short d=INF;
   for(int a=0;a<V;a++)d=min(d,prev[a*V*Q+k]);
   int x=4*h*h-d;
   cout<<h<<" "<<k<<" "<<x;
   if(k>=h){
    int t=k-h,S=0;
    for(int j=1;j<h;j++)S+=min({t,2*j,2*(h-j)});
    int y=2*h*(h+1)-4*k+2*S;
    cout<<" "<<y<<" "<<x-y;
   }
   cout<<"\n";
  }
 }
}
