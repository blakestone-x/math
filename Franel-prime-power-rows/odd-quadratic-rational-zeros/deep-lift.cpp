#include <cassert>
#include <cstdint>
#include <iostream>
#include <tuple>
#include <vector>
using U=uint64_t;using W=__uint128_t;
U M,p;
U mul(U a,U b){return W(a)*b%M;} U add(U a,U b){U x=a+b;return x>=M?x-M:x;}
U pw(U a,U n){U b=1;while(n){if(n&1)b=mul(b,a);a=mul(a,a);n>>=1;}return b;}
U ip(U a,U n){U b=1;while(n--)b*=a;return b;}
std::pair<U,U> eval(U n,U e,U r){
 U modD=ip(p,4),ph=M-M/p;
 auto inv=[&](U a){return pw(a,ph-1);};
 std::vector<U> pref(n+1),den(n+1);
 pref[0]=1;
 for(U k=1;k<=n;k++){U d=k;while(d%p==0)d/=p;den[k]=d;pref[k]=mul(pref[k-1],d);}
 U I=inv(pref[n]);
 for(U k=n;k>0;k--){U d=den[k];den[k]=mul(I,pref[k-1]);I=mul(I,d);}
 assert(I==1);
 U h=(e+p-1-r%(p-1))%(p-1);
 std::vector<U> wt(p),ti(p);
 for(U i=1;i<p;i++){U t=pw(i,M/p);assert(t%p==i);wt[i]=pw(t,h);ti[i]=inv(t)%modD;}
 U sum=0,dsum=0,c=1;
 U d2=inv(2)%modD,d3=inv(3)%modD;
 for(U k=0;k<=n;k++){
   if(k){U x=n+1-k,y=k;while(y%p==0){assert(x%p==0);x/=p;y/=p;}assert(x%p);c=mul(mul(c,x),den[k]);}
   U b=mul(pw(c,r),wt[c%p]);sum=add(sum,b);
   U v=(W(c%modD)*ti[c%p]+modD-1)%modD;
   U v2=W(v)*v%modD,v3=W(v2)*v%modD;
   U L=(v+modD-W(v2)*d2%modD+W(v3)*d3%modD)%modD;
   dsum=(dsum+W(b%modD)*L)%modD;
 }
 return {sum,dsum};
}
int main(){
 for(auto [prime,a,e,r]:std::vector<std::tuple<U,U,U,U>>{{43,32,21,89158611},{79,8,39,1625992479}}){
 p=prime;M=ip(p,9);U n=a*ip(p,3)-1;
 auto [s,d]=eval(n,e,r);
 assert(s%ip(p,7)==0&&d%(p*p)==0&&(d/(p*p))%p!=0);
 U m=p*p,k=0;
 for(;k<m;++k)if((s/ip(p,7)+(d/m)*k)%m==0)break;
 assert(k<m);
 U lifted=r+k*ip(p,5);
 auto [s2,dcheck]=eval(n,e,lifted);
 assert(s2==0&&dcheck==d);
 std::cout<<p<<" n "<<n<<" value "<<s<<" derivative "<<d<<" liftmodp7 "<<lifted<<"\n";
 for(U q=4;q<=6;++q){U N=a*ip(p,q)-1;std::cout<<"q "<<q<<" n "<<N<<" bound "<<(N+3)/4<<" excluded "<<(lifted>(N+3)/4)<<"\n";}
 }
}
