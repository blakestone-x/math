// Exact grid membership via prefix/suffix values, and unique max-insertion search.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using Perm=std::array<int,20>;
enum Kind {C0,C1,C2,C9};
int target=14;
Kind kind=C9;
std::array<uint64_t,20> good{}, tests{}, minimal{};
std::vector<std::string> basis;
bool grid(const Perm &p,int n){
 if(n<=3) return true; // all 2x2 occupied signings admit every size <=3
 std::array<int,21> leftLo,leftHi;
 int lo=-1,hi=20,mn=20,mx=-1;
 unsigned seen=0;
 leftLo[0]=lo;leftHi[0]=hi;
 for(int j=0;j<n;j++){
   const unsigned z=p[j];
   if(kind==C9){if(mn<(int)z)hi=std::min(hi,(int)z-1);if(mx>(int)z)lo=std::max(lo,(int)z);}
   else {
     const unsigned smaller=seen&((1u<<z)-1);
     if(smaller){
       lo=std::max(lo,31-__builtin_clz(smaller));
       if(kind!=C2)hi=std::min(hi,(int)z-1);
     }
     if(kind==C2){
       const unsigned larger=seen&~((1u<<(z+1))-1);
       if(larger)hi=std::min(hi,__builtin_ctz(larger)-1);
     }
   }
   seen|=1u<<z;mn=std::min(mn,(int)z);mx=std::max(mx,(int)z);
   leftLo[j+1]=lo;leftHi[j+1]=hi;
 }
 lo=-1;hi=20;mn=20;mx=-1;seen=0;
 for(int j=n;j>=0;j--){
   if(std::max(leftLo[j],lo)<=std::min(leftHi[j],hi))return true;
   if(j==0)break;
   const unsigned z=p[j-1];
   if(kind==C1||kind==C9){if(mx>(int)z)lo=std::max(lo,(int)z);if(mn<(int)z)hi=std::min(hi,(int)z-1);}
   else {
     const unsigned larger=seen&~((1u<<(z+1))-1);
     if(larger){lo=std::max(lo,(int)z);hi=std::min(hi,__builtin_ctz(larger)-1);}
   }
   seen|=1u<<z;mn=std::min(mn,(int)z);mx=std::max(mx,(int)z);
 }
 return false;
}
void visit(const Perm &p,int n){
 good[n]++; if(n==target)return;
 for(int j=0;j<=n;j++){
  Perm q{};for(int i=0;i<j;i++)q[i]=p[i];q[j]=n;for(int i=j;i<n;i++)q[i+1]=p[i];
  tests[n+1]++;
  if(grid(q,n+1)){visit(q,n+1);continue;}
  bool ok=true;
  for(int k=0;k<=n&&ok;k++){
   if(k==j)continue; // deleting inserted maximum gives known-good parent, up to standardization
   Perm alt{};int t=0;for(int i=0;i<=n;i++)if(i!=k)alt[t++]=q[i];
   if(!grid(alt,n))ok=false;
  }
  if(ok){
   minimal[n+1]++;
   std::string s;for(int i=0;i<=n;i++){if(i)s+=",";s+=std::to_string(q[i]+1);}
   basis.push_back(s);std::cout<<"basis "<<s<<std::endl;
  }
 }
}
int main(int argc,char **argv){
 if(argc>=2)target=std::stoi(argv[1]);
 if(argc>=3){std::string s=argv[2];if(s=="C0")kind=C0;else if(s=="C1")kind=C1;else if(s=="C2")kind=C2;else if(s!="C9")throw std::runtime_error("unknown kind");}
 if(target<0||target>17)throw std::runtime_error("invalid target");
 visit(Perm{},0);
 for(int n=0;n<=target;n++)std::cout<<n<<' '<<good[n]<<' '<<tests[n]<<' '<<minimal[n]<<'\n';
}

