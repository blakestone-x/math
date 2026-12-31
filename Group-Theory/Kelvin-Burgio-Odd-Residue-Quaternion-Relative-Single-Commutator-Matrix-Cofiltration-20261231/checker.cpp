// Exhaustive small finite projective quaternion unit models.
// Pure basis i^2=eps, j^2=p, k=ij; scalar normalized to 1.
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
struct E { int x,y,z; };
struct Model {
 int p,J,Q,eps; std::vector<int> inverses;
 int mod(int64_t x) const { int t=x%Q; return t<0?t+Q:t; }
 Model(int p_,int J_,int eps_):p(p_),J(J_),Q(1),eps(eps_) {
  for(int i=0;i<J;i++)Q*=p;
  inverses.resize(Q);
  for(int a=1;a<Q;a++)if(a%p)for(int b=1;b<Q;b++)if((int64_t)a*b%Q==1){inverses[a]=b;break;}
 }
 E mul(E a,E b) const {
  int scalar=mod(1+(int64_t)eps*a.x*b.x+(int64_t)p*a.y*b.y-(int64_t)eps*p*a.z*b.z);
  int s=inverses[scalar];if(!s)std::abort();
  return {mod((int64_t)s*(a.x+b.x+(int64_t)p*(a.z*b.y-a.y*b.z))),
          mod((int64_t)s*(a.y+b.y+(int64_t)eps*(a.x*b.z-a.z*b.x))),
          mod((int64_t)s*(a.z+b.z+(int64_t)a.x*b.y-(int64_t)a.y*b.x))};
 }
 E inv(E a)const{return {mod(-a.x),mod(-a.y),mod(-a.z)};}
 int code(E a)const{return (a.x*Q+a.y)*Q+a.z;}
 int power(int i)const{int r=1;while(i--)r*=p;return r;}
 std::vector<E> C(int m)const{
  if(m>=2*J)return {{0,0,0}};
  int sx=power((m+1)/2),sy=power(m/2);
  std::vector<E> out;
  for(int x=0;x<Q;x+=sx)for(int y=0;y<Q;y+=sy)for(int z=0;z<Q;z+=sy)out.push_back({x,y,z}); 
  return out;
 }
 void run()const{
  std::vector<std::vector<E>> groups(2*J+1);
  for(int m=1;m<=2*J;m++)groups[m]=C(m);
  uint64_t total=0, cases=0;
  for(int m=1;m<2*J;m++)for(int n=m;n<2*J;n++){
   int depth=m+n+(!(m%2)&&!(n%2));
   if(depth>2*J)depth=2*J;
   std::set<int> want,got;
   for(E a:groups[depth])want.insert(code(a));
   for(E a:groups[m]){ E ai=inv(a);
    for(E b:groups[n]) {
     E z=mul(mul(mul(a,b),ai),inv(b));int k=code(z);
     if(!want.count(k)){std::cerr<<"unexpected commutator\n";std::abort();}
     got.insert(k);total++;
    }
   }
   if(got!=want){std::cerr<<"missing commutator\n";std::abort();}
   ++cases;
   std::cout<<"p="<<p<<" j="<<J<<" m="<<m<<" n="<<n<<" depth="<<depth<<" image="<<got.size()<<" PASS\n";
  }
  std::cout<<"p="<<p<<" j="<<J<<" cases="<<cases<<" pairs="<<total<<" TOTAL PASS\n";
 }
};
int main(){Model(3,2,2).run();Model(3,3,2).run();Model(5,2,2).run();}
