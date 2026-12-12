// Exact tree transmission extremizers. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <limits>
using namespace std;
constexpr int M=51, L=M/2;
constexpr int NEG=-100000000;
struct State { int a,b,leaves,value; };
struct Table {
 int hit[L+1][L+1][4];
 vector<State> items;
 Table(){for(auto &x:hit)for(auto &y:x)for(int &z:y)z=-1;}
 void add(int a,int b,int leaves,int value) {
   if (a>L || b>L) return;
   int &idx=hit[a][b][leaves];
   if(idx==-1){idx=items.size();items.push_back({a,b,leaves,value});}
   else items[idx].value=max(items[idx].value,value);
 }
};
int square(int k){return k*k/4;}
int main(){
 for(int n=4;n<=M;++n){
   int m=n/2;
   vector<Table> branch(m+1),forest(n);
   forest[0].add(0,0,0,0);
   for(int s=1;s<n;s++){
     if(s<=m){
       for(auto x:forest[s-1].items){
         for(int w=-1;w<=1;w++){
           int a=x.a+(w>0),b=x.b+(w<0);
           branch[s].add(a,b,max(x.leaves,1),x.value+(n-2*s)*(a-b));
         }
       }
     }
     for(int j=1;j<=min(m,s);j++){
       for(auto x:branch[j].items)for(auto y:forest[s-j].items){
         if(x.a+y.a<=m && x.b+y.b<=m)
           forest[s].add(x.a+y.a,x.b+y.b,min(3,x.leaves+y.leaves),x.value+y.value);
       }
     }
   }
   int best[L+1][4];
   for(auto &row:best)for(int &z:row)z=NEG;
   for(auto x:forest[n-1].items)for(int w=-1;w<=1;w++){
     int a=x.a+(w>0),b=x.b+(w<0);
     if(a==b&&a<=m)best[a][x.leaves]=max(best[a][x.leaves],x.value);
   }
   cout<<"n="<<n<<" deficits";
   for(int k=1;k<=m;++k){
     int D=(n-k)*square(k)+k*square(n-k);
     int gap=D-best[k][3];
     int want=k==1 ? 0 : min(n-6,square(k)+((k+n)%2==0 ? k/2 : 0));
     if(n<=6 && k==2)want=n%2 ? 1 : 2;
     if(best[k][2]!=D || gap!=want){cerr << "Mismatch "<<n<<" "<<k<<" "<<D<<" "<<best[k][2]<<" "<<gap<<" "<<want<<endl;return 1;}
     cout<<" "<<gap;
   }
   cout<<"\n";
 }
}
