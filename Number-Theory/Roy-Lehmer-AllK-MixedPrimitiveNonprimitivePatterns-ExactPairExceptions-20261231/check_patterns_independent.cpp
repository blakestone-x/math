#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
const U cut=50000000;
U power(U x,U n,U p){U r=1;while(n){if(n&1)r=r*x%p;x=x*x%p;n>>=1;}return r;}
int main(){
 vector<uint8_t> odd(cut/2,1); odd[0]=0;
 for(U p=3;p*p<cut;p+=2)if(odd[p/2])for(U x=p*p;x<cut;x+=2*p)odd[x/2]=0;
 size_t n=0;vector<vector<U>> miss(16);vector<U> inv;
 for(U p=3;p<cut;p+=2)if(odd[p/2]){
   n++; inv.clear();inv.push_back(0); inv.push_back(1);
   unsigned found=0; int prev=-1;
   for(U x=1;x<p;x++){
      if(x>1)inv.push_back(p-(p/x)*inv[p%x]%p);
      bool sq=power(x,(p-1)/2,p)==1;
      bool L=((x+inv[x])&1)!=0;
      int cur=2*sq+L;
      if(prev>=0)found|=1u<<(4*prev+cur);
      if(found==65535u)break;
      prev=cur;
   }
   for(int j=0;j<16;j++)if(!(found&(1u<<j)))miss[j].push_back(p);
 }
 cout<<"Odd primes "<<n<<"\n";
 for(int j=0;j<16;j++){cout<<"Missing pattern "<<j/4<<"->"<<j%4<<":";for(U p:miss[j])cout<<" "<<p;cout<<"\n";}
}
