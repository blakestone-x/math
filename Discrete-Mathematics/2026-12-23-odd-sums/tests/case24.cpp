// Both small candidates give a symmetric set of 16 points in Z/120.
// A pair on two different negation orbits is allowed. Check the stronger
// obstruction requiring only that all targets outside class 0 occur.
#include <cstddef>
#include <bitset>

#include <cstdint>
#include <iostream>
using namespace std;
constexpr int n=120;
using Mask=bitset<n>;
int t,b,a[32];
uint64_t nodes,leaves,hits;
Mask need;
Mask pairbit[n][n];

bool check(int len, int left, int start, Mask seen){
 if(!left){
  if(seen!=need)return false;
  hits++;
  if(hits<6){cout<<"Y";for(int i=0;i<len;i++)cout<<" "<<a[i];cout<<endl;}
  return true;
 }
 if(start>=60)return false;
 bool any=false;
 for(int u=start;u<60;u+=t){
   Mask h=seen;
   for(int j=0;j<b*(t/2);j++) h|=pairbit[u][a[j]];
   if(h.count()!=seen.count()+4*b*(t/2))continue;
   a[len]=u;
   any |=check(len+1,left-1,u+t,h);
 }
 return any;
}
bool place(int i,int added,int start,int offset, Mask seen){
 if(i>t/2){
  leaves++;
  bool any=check(offset,(b+1)/2,t,seen);
  Mask f=seen;
  for(int j=0;j<offset;j++)f|=pairbit[0][a[j]]|pairbit[60][a[j]];
  if(f.count()==seen.count()+4*static_cast<size_t>(offset)){
   a[offset]=0;a[offset+1]=60;
   any|=check(offset+2,(b-1)/2,t,f);
  }
  return any;
 }
 nodes++;
 bool any=false;
 for(int u=start; u<n && u+(b-added-1)*t<n; u+=t){
  Mask h=seen;
  size_t extra=0;
  for(int j=0;j<offset;j++){
   h|=pairbit[u][a[j]];extra+=a[j]%t==i?2:4;
  }
  if(h.count()!=seen.count()+extra) continue;
  a[offset]=u;
  if(added+1==b)any|=place(i+1,0,i+1,offset+1,h);
  else any|=place(i,added+1,u+t,offset+1,h);
 }
 return any;
}
int main(){
 for(int v:{3,5}){
  t=v;b=15/t;
  need.reset();nodes=leaves=hits=0;
  for(int i=0;i<n;i++)if(i%t)need.set(i);
  for(int i=0;i<n;i++)for(int j=0;j<n;j++){
   Mask q;
   for(int a:{i,-i})for(int b:{j,-j})q.set((a+b+2*n)%n);
   pairbit[i][j]=q&need;
  }
  place(1,0,1,0,Mask{});
  cout<<"t="<<t<<" visits="<<nodes<<" leaves="<<leaves<<" hits="<<hits<<endl;
 }
}
