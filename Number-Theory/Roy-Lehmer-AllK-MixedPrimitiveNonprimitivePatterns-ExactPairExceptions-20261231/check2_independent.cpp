#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
using namespace std;
using U=uint64_t;
const U cut=50000000;
U power(U x,U n,U p){U r=1;while(n){if(n&1)r=r*x%p;x=x*x%p;n>>=1;}return r;}
bool L(U x,U p){return (x+power(x,p-2,p))%2==1;}
bool S(U x,U p){return power(x,(p-1)/2,p)==1;}
int main(){
 vector<uint8_t> odd(cut/2,1); odd[0]=0;
 for(U p=3;p*p<cut;p+=2)if(odd[p/2])for(U x=p*p;x<cut;x+=2*p)odd[x/2]=0;
 size_t n=0;U digest=14695981039346656037ULL;vector<U> sqfail,fail;
 for(U p=3;p<cut;p+=2)if(odd[p/2]){
   n++;U a=0;bool last=false;
   for(U x=1;x<p;x++){bool ok=S(x,p)&&L(x,p);if(ok&&last){a=x-1;break;}last=ok;}
   if(!a){
    sqfail.push_back(p);vector<bool> prim(p,false);
    // Only reached very small exceptions: test order directly (no factoring).
    if(p>100000){cerr<<"Unexpected large square failure "<<p<<"\n";return 2;}
    for(U x=1;x<p;x++){U y=x,ord=1;while(y!=1&&ord<p){y=y*x%p;ord++;}prim[x]=(ord==p-1);}
    last=false;for(U x=1;x<p;x++){bool ok=!prim[x]&&L(x,p);if(ok&&last){a=x-1;break;}last=ok;}
    if(!a)fail.push_back(p);
   }
   digest ^=p;digest*=1099511628211ULL;
   digest ^=a;digest*=1099511628211ULL;
 }
 cout<<"Odd primes "<<n<<"\nSquare failures:";for(U p:sqfail)cout<<" "<<p;cout<<"\nLNPR failures:";for(U p:fail)cout<<" "<<p;cout<<"\nChecksum "<<digest<<"\n";
}
