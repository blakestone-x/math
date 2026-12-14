// C++17, GCC or Clang with unsigned 128-bit integers. No libraries apart from STL.
// g++ -std=c++17 -O3 verify.cpp -o verify && ./verify
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using B=uint8_t;
using U=__uint128_t;
using Triple=array<int,3>;
using Map=array<int,9>;
void check(bool b){if(!b)throw runtime_error("verification failed");}

struct Ring {
 int q;
 B add[9][9]{},mul[9][9]{},neg[9]{},inv[9]{},fma[9][9][9]{};
 explicit Ring(int n):q(n){}
 void finish(){
  int one=0;
  for(int i=1;i<q;i++){
   bool ok=true;for(int j=0;j<q;j++)if(mul[i][j]!=j)ok=false;
   if(ok)one=i;
  }
  check(one!=0);
  for(int i=0;i<q;i++){
   for(int j=0;j<q;j++){
    if(!add[i][j])neg[i]=j;
    if(mul[i][j]==one)inv[i]=j;
    for(int k=0;k<q;k++){
     check(add[i][add[j][k]]==add[add[i][j]][k]);
     check(mul[i][mul[j][k]]==mul[mul[i][j]][k]);
     check(mul[i][add[j][k]]==add[mul[i][j]][mul[i][k]]);
     fma[i][j][k]=add[mul[i][j]][k];
    }
    check(add[i][j]==add[j][i] && mul[i][j]==mul[j][i]);
   }
   check(add[i][0]==i&&!add[i][neg[i]]);
  }
 }
 void local_check() const {
  for(int i=0;i<q;i++)for(int j=0;j<q;j++)for(int k=0;k<q;k++)
   if(!inv[i]&&!inv[j]&&!inv[k])check(!mul[mul[i][j]][k]);
 }
 vector<Map> actions() const {
  Map p{};iota(p.begin(),p.end(),0);vector<Map> act;
  do{
   bool ok=true;
   for(int i=0;i<q&&ok;i++)for(int j=0;j<q;j++){
    if(p[add[i][j]]!=add[p[i]][p[j]] || p[mul[i][j]]!=mul[p[i]][p[j]]){ok=false;break;}
   }
   if(ok)for(int u=1;u<q;u++)if(inv[u]){
    Map a{};for(int i=0;i<q;i++)a[i]=mul[p[i]][u];act.push_back(a);
   }
  }while(next_permutation(p.begin()+1,p.begin()+q));
  check(!act.empty());return act;
 }
 // Row operations in a local factor. inv[a]=0 iff a is a nonunit.
 bool nz(const B *word,int n) const {
  B a[40][40];
  for(int i=0;i<n;i++)memcpy(a[i],word+i,n);
  for(int k=0;k<n;k++){
   int i=k,j=k;
   for(;j<n;j++){
    for(i=k;i<n&&!inv[a[i][j]];i++){}
    if(i<n)break;
   }
   if(j==n){
    if(n-k==1)return a[k][k];
    if(n-k==2)return mul[a[k][k]][a[k+1][k+1]]!=mul[a[k][k+1]][a[k+1][k]];
    return false;
   }
   if(i!=k)for(int h=k;h<n;h++)swap(a[i][h],a[k][h]);
   if(j!=k)for(int h=k;h<n;h++)swap(a[h][j],a[h][k]);
   int t=neg[inv[a[k][k]]];
   for(i=k+1;i<n;i++)if(a[i][k]){
    const auto &table=fma[mul[t][a[i][k]]];
    for(j=k+1;j<n;j++)a[i][j]=table[a[k][j]][a[i][j]];
   }
  }
  return true;
 }
};
Ring local(string name){
 int q=name.back()-'0'; Ring r(q);
 for(int x=0;x<q;x++)for(int y=0;y<q;y++){
  B &a=r.add[x][y],&m=r.mul[x][y];
  if(name[0]=='Z'){a=(x+y)%q;m=x*y%q;}
  else if(name=="F8"){
   a=x^y;int v=0;
   for(int i=0;i<3;i++)if((x>>i)&1)v^=y<<i;
   for(int i=4;i>=3;i--)if((v>>i)&1)v^=11<<(i-3);
   m=v;
  }else if(q==4||q==9){
   int p=q==4?2:3,b=x%p,c=x/p,d=y%p,e=y/p;
   int t=name=="F4",u=t+2*(name=="F9");
   a=(b+d)%p+p*((c+e)%p);
   m=(b*d+c*e*u)%p+p*((b*e+c*d+t*c*e)%p);
  }else{
   check(name.size()==3&&q==8);
   int C=name[0]=='R',S=name[1]=='1';
   int b=x&1,c=(x>>1)&1,d=x>>2,e=y&1,f=(y>>1)&1,g=y>>2;
   a=x^y^(4*C*b*e);
   m=b*e+2*((b*f)^(c*e))+4*((b*g)^(d*e)^(S*c*f));
  }
 }
 r.finish();r.local_check();return r;
}
Ring product(const vector<Ring>& factors){
 int q=1; for(const Ring&r:factors)q*=r.q;
 Ring a(q);
 for(int x=0;x<q;x++)for(int y=0;y<q;y++){
  int k=1;
  for(const Ring&r:factors){
   int i=(x/k)%r.q,j=(y/k)%r.q;
   a.add[x][y]+=k*r.add[i][j];a.mul[x][y]+=k*r.mul[i][j];k*=r.q;
  }
 }
 a.finish();return a;
}
struct Table {
 const vector<Ring>& factors;
 B letter[3][3]{};
 Table(const vector<Ring>& f,Triple t):factors(f){
  for(int i=0;i<3;i++)for(int j=0;j<(int)f.size();j++){
   letter[j][i]=t[i]%f[j].q;t[i]/=f[j].q;
  }
 }
 bool good(U c,int n)const{
  B d[80],v[80];
  // Least-significant ternary digit first reverses both axes of H.
  for(int i=0;i<2*n-1;i++){d[i]=c%3;c/=3;}
  check(c==0);
  for(int j=0;j<(int)factors.size();j++){
   for(int i=0;i<2*n-1;i++)v[i]=letter[j][d[i]];
   if(factors[j].nz(v,n))return true;
  }
  return false;
 }
};
string decode(U c,Triple t,int n){
 string s;for(;n;n--){s.push_back('0'+t[c%3]);c/=3;}
 reverse(s.begin(),s.end());return s;
}
void exhaust(const Table &t,Triple abc){
 // A lists valid length-n words in lexicographic order. For each possible
 // first letter the suffixes are sorted, so a merge gives all continuations.
 vector<U> A={0,1,2},B;U base=1;
 uint64_t total=1;
 for(int n=1;;n++,base*=3){
  check(n<79 && A.size()<10000000);
  check(is_sorted(A.begin(),A.end()) && adjacent_find(A.begin(),A.end())==A.end());
  check(A.back()<3*base);
  total+=A.size();
  B.clear();size_t i=0;
  for(int b=0;b<3;b++){
   size_t j=0;
   while(i<A.size()&&A[i]<(b+1)*base){
    U suffix=A[i]-b*base;
    while(j<A.size()&&A[j]<3*suffix)j++;
    while(j<A.size()&&A[j]<3*suffix+3){
     U word=3*A[i]+(A[j++]-3*suffix);
     if(n%2||t.good(word,n/2+1))B.push_back(word);
    }
    i++;
   }
  }
  if(B.empty()){
   cout<<n<<" "<<A.size()<<" "<<total<<" "<<decode(A[0],abc,n)<<endl;return;
  }
  A.swap(B);
 }
}
void run(string title,initializer_list<string> names){
 vector<Ring> f;for(auto&s:names)f.push_back(local(s));
 Ring r=product(f);auto act=r.actions();map<Triple,int> reps;
 for(int x=1;x<r.q;x++)for(int y=x+1;y<r.q;y++)for(int z=y+1;z<r.q;z++){
  Triple t={x,y,z};
  for(const auto&p:act){Triple u={p[x],p[y],p[z]};sort(u.begin(),u.end());t=min(t,u);}
  reps[t]++;
 }
 for(auto &kv:reps){
  Triple t=kv.first;int x=t[0],y=t[1],z=t[2];
  cout<<title<<" "<<x<<y<<z<<" "<<kv.second<<" "<<flush;
  if(r.q==9 && title!="Z9" && !r.add[r.add[x][y]][z] && r.inv[r.add[x][r.neg[y]]]){
   cout<<"infinite"<<endl; continue;
  }
  exhaust(Table(f,t),t);
 }
}
int main(int argc,char**argv){
 string s=argc>1?argv[1]:"all";
 check(s=="all"||s=="small"||s=="eight"||s=="products"||s=="z9"||s=="split"||s=="dual"||s=="field");
 if(s=="all"||s=="small"){
  run("Z4",{"Z4"});run("Z5",{"Z5"});run("Z6",{"Z2","Z3"});run("Z7",{"Z7"});
  run("F4",{"F4"});run("D4",{"D4"});run("F2^2",{"Z2","Z2"});
 }
 if(s=="all"||s=="eight"){
  run("Z8",{"Z8"});run("F8",{"F8"});run("N08",{"N08"});run("N18",{"N18"});
  run("R08",{"R08"});run("R18",{"R18"});
 }
 if(s=="all"||s=="products"){
  run("F2^3",{"Z2","Z2","Z2"});run("F4x2",{"F4","Z2"});
  run("D4x2",{"Z2","D4"});run("Z4x2",{"Z2","Z4"});
 }
 if(s=="all"||s=="z9")run("Z9",{"Z9"});
 if(s=="all"||s=="split")run("F3^2",{"Z3","Z3"});
 if(s=="all"||s=="dual")run("D9",{"D9"});
 if(s=="all"||s=="field")run("F9",{"F9"});
}
