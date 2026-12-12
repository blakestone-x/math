#include <cstdint>
#include <iostream>
#include <array>
int n;
uint64_t c(int i,uint32_t used,uint64_t diagonals){
 if(i>n)return 1;
 uint64_t total=0;
 for(int v=1;v<=n;++v){uint32_t b=1u<<v;uint64_t d=1ULL<<(n-2+2*v-i);
 if(!(used&b)&&!(diagonals&d)) total+=c(i+1,used|b,diagonals|d);}
 return total;
}
int main(){
 std::array<int64_t,13>a{};
 for(n=1;n<=12;++n){a[n]=c(1,0,0);std::cout<<a[n]<<' ';}
 const std::array<int,12> p{{12,5,2,8,4,11,3,7,10,9,1,6}};
 int64_t y=0;
 for(auto it=p.rbegin();it!=p.rend();++it)y=-2*y+a[*it];
 std::cout<<"\nP(-2)="<<y<<'\n';
 return y==0?0:1;
}
