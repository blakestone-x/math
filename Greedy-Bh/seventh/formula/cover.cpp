// Cover every candidate strictly below the proposed seventh positive term.
// C++17. Run in Greedy-Bh/seventh/formula with no arguments.
// For diagnostics two optional arguments select an inclusive range of H.
// All affine pairs denote constant + slope*n with n a nonnegative integer.
#include <algorithm>
#include <array>
#include <string>
#include <iostream>
#include <fstream>
#include <vector>
#include <numeric>
#include <stdexcept>
#include <cstdlib>
using namespace std;
using Z=long long;
using Row=array<Z,7>;
using V=array<int,5>;
void check(bool b){if(!b)throw runtime_error("certificate error");}
int H,phase;
long long nodes,leaves,tests;
// Coefficients of the five lower weights are p*digits + v + n*w.
// Remaining budgets after the top weight are P+Ps*n and N+Ns*n.
struct Rule{int p,f,P,Ps,N,Ns; V v,w;};
// Every integer digit between l+s*n and u+t*n, endpoints included.
struct Box{ V l,u,s,t; };
int sumP(V a){int r=0;for(int x:a)r+=max(0,x);return r;}
int sumN(V a){int r=0;for(int x:a)r+=max(0,-x);return r;}
// A row is c.d <= a+b*n. Eliminate one variable at a time.
Z floordiv(Z a,Z b){return a/b-(a%b<0);}
// This routine needs to return true only for a proved contradiction.
// Rounding intercept down and slope up is conservative for integer n>=0.
// For a fixed normal it suffices to keep the undominated right sides.
bool contradictory(vector<Row> a){
 ++tests;
 for(int iter=0;iter<5;iter++){
  int minc=100000000,i=-1;
  for(int j=0;j<5;j++){
   int p=0,m=0;for(auto &r:a){p+=r[j]>0;m+=r[j]<0;}
   if((p||m)&&p*m<minc){minc=p*m;i=j;}
  }
  if(i<0)return false;
  vector<Row>b;
  for(auto&x:a)if(!x[i])b.push_back(x);
  else if(x[i]>0)for(auto&y:a)if(y[i]<0){
   Row z{};Z g=0;
   for(int j=0;j<7;j++){z[j]=x[i]*y[j]-y[i]*x[j];if(j<5)g=gcd(g,z[j]);}
   if(!g){if(z[5]<0&&z[6]<=0)return true;continue;}
   if(g>1){for(int j=0;j<5;j++)z[j]/=g;z[5]=floordiv(z[5],g);z[6]=-floordiv(-z[6],g);}
   b.push_back(z);
  }
  sort(b.begin(),b.end());
  a.clear();
  for(auto&r:b)if(a.empty()||!equal(r.begin(),r.begin()+5,a.back().begin())||r[6]<a.back()[6])a.push_back(r);
 }
 return false;
}
using Clause=vector<Row>;
// To escape all rules one failure inequality from EACH clause must hold.
bool incompatible(vector<Row>&a,vector<Clause>&cls,int i){
 if(contradictory(a))return true;
 if(i==int(cls.size()))return false;
 for(auto&r:cls[i]){
  a.push_back(r);bool ok=incompatible(a,cls,i+1);a.pop_back();
  if(!ok)return false;
 }
 return true;
}
// Exact integer budgets. For each sign and mask form a possible violation.
// A maximal signed subsum can omit fixed nonpositive coordinates and
// include fixed nonnegative ones. Drop inequalities impossible on this box.
bool prove(Box b,const vector<Rule>&rules) {
 ++leaves;
 vector<Row> a;
 vector<Clause> cls;
 for(int i=0;i<5;i++){
  Row r={};r[i]=1;r[5]=b.u[i];r[6]=b.t[i];a.push_back(r);
  r[i]=-1;r[5]=-b.l[i];r[6]=-b.s[i];a.push_back(r);
 }
 for(auto&r:rules){
  Clause cl;
  for(int sign:{1,-1}){
   int req=0,exc=0;
   for(int j=0;j<5;j++){
    int l=r.p*(sign==1?b.l[j]:-b.u[j])+sign*r.v[j];
    int s=r.p*(sign==1?b.s[j]:-b.t[j])+sign*r.w[j];
    int u=r.p*(sign==1?b.u[j]:-b.l[j])+sign*r.v[j];
    int t=r.p*(sign==1?b.t[j]:-b.s[j])+sign*r.w[j];
    if(l>=0&&s>=0)req|=1<<j;
    else if(u<=0&&t<=0)exc|=1<<j;
   }
   for(int mask=1;mask<32;mask++)if((mask&req)==req&&!(mask&exc)){
    // failure when sum(sign*(p*d+v)) >= cost+1
    Row x={};
    int A=(sign==1?r.P:r.N)+1,B=sign==1?r.Ps:r.Ns;
    int U=0,T=0;
    for(int j=0;j<5;j++)if(mask>>j&1){
     A-=sign*r.v[j]; B-=sign*r.w[j]; x[j]=-sign;
     U+=sign==1?b.u[j]:-b.l[j]; T+=sign==1?b.t[j]:-b.s[j];
    }
    x[5]=floordiv(-A,r.p);x[6]=-floordiv(B,r.p);
    if(U+x[5]>=0||T+x[6]>0)cl.push_back(x);
   }
  }
  if(cl.empty())return true;
  if(cl.size()==1)a.push_back(cl.front());else cls.push_back(cl);
 }
 sort(cls.begin(),cls.end(),[](auto&x,auto&y){return x.size()<y.size();});
 bool ok=incompatible(a,cls,0);
 if(!ok){
  cerr<<"H="<<H<<" phase="<<phase<<" rules="<<rules.size()<<" rows="<<a.size()<<" clauses="<<cls.size()<<"\n";
  for(int j=0;j<5;j++)cerr<<b.l[j]<<".."<<b.u[j]<<" +"<<b.s[j]<<".."<<b.t[j]<<"n\n";
 }
 return ok;
}
// A single translation covers a box if both extreme costs fit at the
// constant and slope separately. Otherwise split or call prove on the box.
// Pruning may discard any rule: a sufficient covering is all we need.
bool visit(Box b,const vector<Rule>&rules){
 ++nodes;
 vector<Rule> keep;
 for(auto&r:rules){
  V lo,hi,s,t;
  for(int j=0;j<5;j++){
   lo[j]=r.p*b.l[j]+r.v[j]; hi[j]=r.p*b.u[j]+r.v[j];
   s[j]=r.p*b.s[j]+r.w[j]; t[j]=r.p*b.t[j]+r.w[j];
  }
  if(sumP(hi)<=r.P&&sumN(lo)<=r.N&&sumP(t)<=r.Ps&&sumN(s)<=r.Ns)return true;
  int xa=0,xb=0,ya=0,yb=0;
  for(int j=0;j<5;j++){
   if(lo[j]>0){xa+=lo[j];xb+=s[j];}
   if(hi[j]<0){ya-=hi[j];yb-=t[j];}
  }
  if((xa>r.P&&xb>=r.Ps)||(ya>r.N&&yb>=r.Ns))continue;
  keep.push_back(r);
 }
 int i=0;
 for(int j=1;j<5;j++)if(b.t[j]-b.s[j]>b.t[i]-b.s[i])i=j;
 if(b.t[i]-b.s[i]<=5)return prove(b,keep);
 Box c=b;
 int cut=(b.t[i]+b.s[i])/2;
 if(b.t[i]-b.s[i]>=10)cut=(b.t[i]+b.s[i])/10*5;
 b.t[i]=c.s[i]=cut;
 int y=(b.l[i]+b.u[i])/2;
 b.u[i]=y;c.l[i]=y+1;
 return visit(b,keep)&&visit(c,keep);
}
using Six=array<int,6>;
array<array<int,10>,52> table;
// The five relation vectors from the paper, omitting their sixth
// coordinates (0,0,0,0,-1). All entries are affine on each progression.
array<V,5> params(int h){
 int b=h+1,t=b/2,z=h%2?-t:t+1;
 int m=h/6,s=h%6;
 int L=4*m+Six{0,0,1,2,3,3}[s],K=m+(s==1||s==2||s==5);
 int J=m+(s>=3),I=Six{m+1,5*m+2,m+1,5*m+3,m+2,5*m+5}[s];
 int a=22+(h-22)%30;
 auto&r=table[a]; V Y;
 for(int j=0;j<5;j++)Y[4-j]=r[j]+(h-a)/30*r[j+5];
 return {V{b,-1},V{1,h,-1},V{z,t,t,-1},V{I,J,K,L,-1},Y};
}
// Carries in a convenient finite search range. The filters on slopes
// only accelerate the proof. A missing rule could make verification fail.
vector<Rule> make(int q,int qs){
 vector<Rule> v;
 auto A=params(H),B=params(H+300);
 for(int p=1;p<=2;p++)for(int f=-4;f<=p;f++)for(int e=-4;e<=3;e++)
 for(int c=-6;c<=4;c++)for(int d=-7;d<=6;d++)for(int a=-8;a<=8;a++){
  Rule r{p,f,H-p*q+f,300-p*qs,H-p,300,{},{}};
  check(r.P>=p && r.Ps>=0 && f<=p);
  V u={a,d,c,e,f};
  for(int i=0;i<5;i++)for(int j=0;j<5;j++){
   r.v[j]+=u[i]*A[i][j];
   r.w[j]+=u[i]*(B[i][j]-A[i][j]);
  }
  if(sumP(r.w)>r.Ps+30)continue;
  V neg=r.w;
  for(int j=0;j<5;j++)neg[j]+=p*V{300,300,150,200,160}[j];
  if(sumN(neg)<=330)v.push_back(r);
 }
 return v;
}
int main(int argc,char**argv){
 string line;
 ifstream file("../../sixth/digits.txt");getline(file,line);
 for(int h=22;h<=51;h++){int v;check(bool(file>>v)&&v==h);for(int&x:table[h])check(bool(file>>x)&&x>=0&&x<=60);}
 ifstream data("digits.txt");getline(data,line);
 for(H=247;H<=546;H++){
  Six g,d;int a;
  check(bool(data>>a)&&a==H);for(int&x:g)check(bool(data>>x));for(int&x:d)check(bool(data>>x));
  if((argc>1&&H<atoi(argv[1]))||(argc>2&&H>atoi(argv[2])))continue;
  for(int x:g)check(x>=0&&x<=H);
  for(int x:d)check(x>=0&&x<=300);
  check(g[0]>=2);
  reverse(g.begin(),g.end());reverse(d.begin(),d.end());
  auto A=params(H);
  Box b{{},{H,H,(H+1)/2,A[3][3],A[4][4]},{},{300,300,150,200,160}};
  nodes=leaves=tests=0;
  auto rules=make(g[5]-1,d[5]);
  // First cover every smaller top digit by testing the largest of them.
  phase=5;
  if(!visit(b,rules))return 1;
  // For the same top digit, partition by first smaller lower digit.
  for(auto&r:rules)r.P-=r.p;
  for(phase=4;phase>=0;phase--){
   b.u[phase]=g[phase]-1;b.t[phase]=d[phase];
   if(g[phase]||d[phase])if(!visit(b,rules))return 1;
   b.l[phase]=b.u[phase]=g[phase];b.s[phase]=b.t[phase]=d[phase];
  }
  cout<<H<<" "<<rules.size()<<" "<<nodes<<" "<<leaves<<" "<<tests<<endl;
 }
}
