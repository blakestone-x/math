#include <array>
#include <iostream>
#include <string>
#include <vector>
#include <cstdint>
#include <cstdlib>
using U=std::uint64_t;
template<U p> U inv(U x){U n=p-2,r=1;for(;n;n>>=1,x=x*x%p)if(n&1)r=r*x%p;return r;}
template<U p> U wall(const std::vector<U>& w,int R){
 std::vector<U> a(w.size()+2,1),b=w,c(w.size()),prod(w.size()+1);
 U count=w.size();
 for(int n=2;n<=R;++n){
  const int L=b.size()-2;prod[0]=1;c.resize(L);
  for(int s=0;s<L;++s)prod[s+1]=prod[s]*a[s+2]%p;
  auto r=inv<p>(prod[L]);
  for(int s=L-1;s>=0;--s){
   const U x=b[s]*b[s+2]%p,y=b[s+1]*b[s+1]%p;
   c[s]=((x+p-y)%p)*(r*prod[s]%p)%p;
   if(!c[s]){std::cerr<<"zero "<<n<<" "<<s<<"\n";return 0;}
   r=r*a[s+2]%p;
  }
  count+=L;a.swap(b);b.swap(c);
 }
 return count;
}
int main(int argc,char**argv){
 int R=argc>1?std::atoi(argv[1]):8192;
 const std::array<std::string,4> sub={"13","23","14","24"};
 std::array<std::vector<U>,4> blocks={{{2,3},{3,1},{2,1},{3,2}}};
 for(int L=2;L<2*R-1;L*=2){
  auto temp=blocks;
  for(int c=0;c<4;c++){
   auto &x=blocks[c];x=temp[sub[c][0]-'1'];
   const auto &y=temp[sub[c][1]-'1'];x.insert(x.end(),y.begin(),y.end());
  }
 }
 U total=0;
 for(const std::string ab:{"13","14","23","24","31","32","41","42"}){
  auto w=blocks[ab[0]-'1'];const auto& z=blocks[ab[1]-'1'];w.insert(w.end(),z.begin(),z.end());
  U x=0,pp=0;
  using Fun=U(*)(const std::vector<U>&,int);
  const std::array<std::pair<U,Fun>,8> probes={{{94906249,wall<94906249>},{94906247,wall<94906247>},{94906219,wall<94906219>},{94906213,wall<94906213>},{94906171,wall<94906171>},{94906169,wall<94906169>},{94906153,wall<94906153>},{94906151,wall<94906151>}}};
  for(auto [p,f]:probes)if((x=f(w,R))){pp=p;break;}
  if(!x)return 1;
  std::cout<<ab<<" "<<pp<<" "<<x<<std::endl;total+=x;
 }
 std::cout<<"total "<<total<<"\n";
}
