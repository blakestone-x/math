#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>
using namespace std;
using U=uint32_t;
int n;
vector<unsigned char> seen;
uint64_t nodes;
// strict=false: value >= draw; strict=true: value = win
bool guarantee(U rem,int gap,bool strict){
 if(rem==0)return !strict&&gap==0;
 size_t k=size_t(rem)*(n+1)+gap;
 unsigned pos=strict?2:0;
 if(auto x=(seen[k]>>pos)&3)return x==2;
 ++nodes;
 // Processes ascending picks, testing the exact catch first if available.
 U exact=gap>=2?(1u<<(gap-2))&rem:0;
 bool ok=false;
 for(U R=rem;R;){
  U pick=exact?exact:(R&-R);exact=0;R^=pick;
  int x=__builtin_ctz(pick)+2;
  ok=x<gap ? guarantee(rem^pick,gap-x,strict)
           : !guarantee(rem^pick,x-gap,!strict);
  if(ok)break;
 }
 seen[k]|=(ok?2:1)<<pos;
 return ok;
}
int main(){
 for(n=2;n<=24;n++){
  seen.assign(size_t(n+1)<<(n-1),0);nodes=0;
  cout<<"N="<<n<<" :";
  int limits[6]={3,7,13,16,22,25};
  for(int t=0;t<=5&&n-t>=2;t++){
   if(n>=limits[t])continue;
   U rem=((1u<<(n-1))-1)^(1u<<(n-t-2));
   bool ok=guarantee(rem,n-t-1,false);
   bool bad=(n==2&&t==0)||(n==5&&t==2)||(n==6&&(t==1||t==4))||(n==10&&t==5);
   assert(ok!=bad);
   cout<<" t"<<t<<"="<<(ok?"safe":"loss");
  }
  cout<<" nodes="<<nodes<<endl;
 }
}
