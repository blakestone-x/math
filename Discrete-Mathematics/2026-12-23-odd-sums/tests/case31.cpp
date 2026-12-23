// Order 400. Place odd labels in 5+10X and even labels in
// 10A, ±(2+10B), ±(4+10C). All coordinates are in Z/40.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask = uint64_t;
constexpr int w = 40;
constexpr Mask all = (Mask(1)<<w)-1;
Mask bit(int i) {return Mask(1)<<((i+3*w)%w);}
Mask rotate40(Mask a,int i){
 i=(i+2*w)%w;
 return ((a<<i)|(a>>(w-i)))&all;
}
template<size_t n> Mask setmask(const array<int,n>& a){
 Mask r=0;for(int x:a)r|=bit(x);return r;
}
template<size_t n> Mask negmask(const array<int,n>& a){
 Mask r=0;for(int x:a)r|=bit(-x);return r;
}
template<size_t n> Mask sum(const array<int,n>& a,Mask b){
 Mask r=0;for(int i:a)r|=rotate40(b,i);return r;
}
template<size_t n> Mask rest(const array<int,n>& a) {
 Mask r=0;for(size_t i=0;i<n;i++)for(size_t j=0;j<i;j++)r|=bit(a[i]+a[j]);
 return r;
}
using Four=array<int,4>;
using Five=array<int,5>;
using Ten=array<int,10>;
struct Item {Four a;Mask s,neg,rr,op;};
vector<Five> rows;
vector<Four> cols;
uint64_t tried,tilings,kept,pairs,hits;
void test(const Ten& X) {
 tried++;
 Mask mx=setmask(X);
 Mask dx=sum(X,negmask(X));
 vector<Item> choices;
 for(const Four& B:cols){
  if(sum(B,mx)!=all)continue;
  tilings++;
  Mask rr=rest(B);
  if(__builtin_popcountll(rr)<4)continue;
  Four z={-B[0],-B[1],-B[2],-B[3]};
  for(int u=0;u<40-B[3];u++){
    Four v={u,B[1]+u,B[2]+u,B[3]+u};
    choices.push_back({v,setmask(v),negmask(v),rotate40(rr,2*u),rotate40(rest(z),-2*u-1)});
  }
 }
 if(choices.empty())return;
 kept++;
 vector<Five> good;
 for(auto A:rows)if(sum(A,mx)==all)good.push_back(A);
 for(auto &B:choices)for(auto &C:choices){
  // Class 1 from A+B, C-B, -C-C. Class 2 from A+C, B+B, -B-C.
  Mask m1=sum(C.a,B.neg)|C.op;
  if(__builtin_popcountll(m1)<20)continue;
  Four y={-C.a[0],-C.a[1],-C.a[2],-C.a[3]};
  Mask m2=rotate40(sum(y,B.neg),-1)|B.rr;
  if(__builtin_popcountll(m2)<20)continue;
  pairs++;
  for(auto A:good){
   if((m1|sum(A,B.s))!=all||(m2|sum(A,C.s))!=all)continue;
   // Relax the condition at zero by even allowing repeated summands.
   if((dx|sum(B.a,B.neg)|sum(C.a,C.neg)|sum(A,setmask(A)))!=all)continue;
   hits++;
   if(hits<4){for(int x:X)cout<<x<<" ";cout<<" | ";
      for(int x:A)cout<<x<<" ";
      cout<<" | ";
      for(int x:B.a)cout<<x<<" ";
      cout<<" | ";
      for(int x:C.a)cout<<x<<" ";
      cout<<endl;}
  }
 }
}
void extend(Ten &a,int l,int start){
 if(l==5){test(a);return;}
 for(int i=start;i<=15+l;i++){
  a[l]=i;a[l+5]=39-i;
  extend(a,l+1,i+1);
 }
}
int main(){
 for(int f:{0,20})for(int i=1;i<20;i++)for(int j=i+1;j<20;j++)
    rows.push_back({f,i,40-i,j,40-j});
 // Since shifts preserve tiling, first test the translates containing zero.
 for(int i=1;i<40;i++)for(int j=i+1;j<40;j++)for(int k=j+1;k<40;k++)
    cols.push_back({0,i,j,k});
 Ten X{};
 extend(X,0,0);
 cout<<"X="<<tried<<" normalized tilings="<<tilings<<" X kept="<<kept
     <<" pairs="<<pairs<<" hits="<<hits<<endl;
}
