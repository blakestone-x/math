#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
int main(){
 constexpr int X=468991632, L=X+300;
 std::vector<bool> c(L/2+1,false);
 for(int p=3;p*p<=L;p+=2)if(!c[p/2])
   for(int j=p*p;j<=L;j+=2*p)c[j/2]=true;
 int last=2,maxgap=0,lo=0,hi=0; std::uint64_t found=1;
 for(int p=3;p<=L;p+=2)if(!c[p/2]){
  ++found;
  if(last<=X && p-last>maxgap){maxgap=p-last;lo=last;hi=p;}
  last=p;
 }
 assert(last>X && maxgap<300);
 std::cout<<"last prime "<<last<<", prime count "<<found
          <<", maximum gap crossing starts <= "<<X<<": "<<maxgap
          <<" ("<<lo<<", "<<hi<<")\n";
}
