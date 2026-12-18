#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>

// Direct grid check, without the cube ledger or any generating functions.
bool grid(const std::vector<int>& p) {
 int n=static_cast<int>(p.size());
 for(int x=0;x<=n;++x) for(int w=x;w<=n;++w) for(int y=0;y<=n;++y){
  std::array<int,6> previous{};
  bool ok=true;
  for(int i=0;i<n;++i){
   int column=(i<x?0:(i<w?1:2)), top=(p[i]>y), cell=3*top+column;
   if(top && column==2){ok=false;break;}
   bool increasing=!top && column!=2;
   if(previous[cell] && (increasing ? previous[cell]>p[i] : previous[cell]<p[i])){
    ok=false;break;
   }
   previous[cell]=p[i];
  }
  if(ok)return true;
 }
 return false;
}
int main(){
 const std::array<int,10> expect{1,1,2,6,24,113,563,2814,13854,66954};
 for(int n=0;n<10;++n){
  std::vector<int> p(n);std::iota(p.begin(),p.end(),1);
  int good=0;do{good+=grid(p);}while(std::next_permutation(p.begin(),p.end()));
  std::cout<<n<<' '<<good<<std::endl;assert(good==expect[n]);
 }
}
