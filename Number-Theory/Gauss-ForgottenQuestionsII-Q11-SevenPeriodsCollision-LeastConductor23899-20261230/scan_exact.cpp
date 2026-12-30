#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using U=uint64_t; using W=__uint128_t;using I=__int128_t;
U mul(U a,U b,U m){return W(a)*b%m;}
U powm(U a,U b,U m){U c=1;while(b){if(b&1)c=mul(c,a,m);a=mul(a,a,m);b>>=1;}return c;}
bool prime(U n){if(n<2)return false;for(U p:{2,3,5,7,11,13,17,19,23,29,31,37}){if(n==p)return true;if(n%p==0)return false;}U d=n-1,s=0;while(!(d&1)){d>>=1;++s;}for(U a:{2ULL,325ULL,9375ULL,28178ULL,450775ULL,9780504ULL,1795265022ULL}){if(a%n==0)continue;U x=powm(a%n,d,n);if(x==1||x==n-1)continue;bool ok=false;for(U i=1;i<s;++i){x=mul(x,x,n);if(x==n-1){ok=true;break;}}if(!ok)return false;}return true;}
mt19937_64 rng(1234567);
U rho(U n){if(n%2==0)return 2;if(n%3==0)return 3;for(;;){U c=rng()%(n-1)+1,x=rng()%n,y=x,d=1;auto f=[&](U a){return U((W(mul(a,a,n))+c)%n);};while(d==1){x=f(x);y=f(f(y));d=gcd(x>y?x-y:y-x,n);}if(d!=n)return d;}}
void factor(U n,vector<U>&f){if(n==1)return;if(prime(n)){for(U q=2;q<=n/q;++q)assert(n%q);f.push_back(n);return;}U d=rho(n);factor(d,f);factor(n/d,f);}
I determinant(vector<vector<I>> a){int e=a.size(),sign=1;I prev=1;for(int i=0;i<e-1;++i){int k=i;while(k<e&&a[k][i]==0)++k;if(k==e)return 0;if(k!=i){swap(a[k],a[i]);sign=-sign;}I p=a[i][i];for(int r=i+1;r<e;++r)for(int c=i+1;c<e;++c){I x,y,z;assert(!__builtin_mul_overflow(a[r][c],p,&x));assert(!__builtin_mul_overflow(a[r][i],a[i][c],&y));assert(!__builtin_sub_overflow(x,y,&z));assert(z%prev==0);a[r][c]=z/prev;}for(int r=i+1;r<e;++r)a[r][i]=0;prev=p;}return sign*a[e-1][e-1];}
int root(int n,const vector<int>&pr){int t=n-1;vector<int> f;for(int p:pr){if(p*(int64_t)p>t)break;if(t%p==0){f.push_back(p);while(t%p==0)t/=p;}}if(t>1)f.push_back(t);for(int g=2;g<n;++g){bool ok=true;for(int p:f)if(powm(g,(n-1)/p,n)==1){ok=false;break;}if(ok)return g;}abort();}
void scan(int n,int e,const vector<int>&pr,int&norms,int&hits){
 int g=root(n,pr),m=(n-1)/e;vector<int> cls(n,-1),C0,rep(e);
 U x=1;for(int i=0;i<n-1;++i){cls[x]=i%e;if(i%e==0)C0.push_back(x);if(i<e)rep[i]=x;x=x*g%n;}assert(x==1);
 vector<vector<I>> M(e,vector<I>(e));
 for(int r=0;r<e;++r){for(int y:C0){int z=rep[r]-y;if(z<0)z+=n;if(z)++M[r][cls[z]];}M[r][cls[n-1]]-=m;}
 for(int j=1;j<=e/2;++j){vector<vector<I>> A=M;for(int r=0;r<e;++r)for(int s=0;s<e;++s)A[r][s]-=M[(r-j+e)%e][(s-j+e)%e];I d=determinant(A);if(d<0)d=-d;assert(d>0 && d%n==0);d/=n;assert(d<=UINT64_MAX);++norms;vector<U> f;factor(U(d),f);W chk=1;for(U x:f)chk*=x;assert(chk==U(d));sort(f.begin(),f.end());f.erase(unique(f.begin(),f.end()),f.end());for(U p:f)if(p%n==1){
  // Direct modular period check, find primitive n-th root.
  U r=0;for(U a=2;a<p;++a){r=powm(a,(p-1)/n,p);if(r!=1)break;}assert(r>1&&powm(r,n,p)==1);
  vector<U> P(e);U y=1;for(int k=0;k<n;++k){if(k)P[cls[k]]=(P[cls[k]]+W(y))%p;y=mul(y,r,p);}
  assert(P[0]==P[j] || [&](){for(int i=0;i<e;++i)if(P[i]==P[(i+j)%e])return true;return false;}());
  ++hits;cout<<"HIT n="<<n<<" e="<<e<<" p="<<p<<" g="<<g<<" r="<<r<<" norm/n="<<U(d)<<" gap="<<j<<" P=";for(U v:P)cout<<v<<",";cout<<endl;
 }}
}
int main(int argc,char**argv){assert(argc==4);int L=atoi(argv[1]),R=atoi(argv[2]),e=atoi(argv[3]);assert(2<=L&&L<=R&&R<=500000&&5<=e&&e<=7);vector<bool>is(R+1,true);is[0]=is[1]=false;vector<int>pr;for(int i=2;i<=R;++i)if(is[i]){pr.push_back(i);if(i*(int64_t)i<=R)for(int j=i*i;j<=R;j+=i)is[j]=false;}
int count=0,norms=0,hits=0;for(int n:pr)if(n>=L&&(n-1)%e==0&&e<(n-1)/2){scan(n,e,pr,norms,hits);++count;}cout<<"DONE "<<L<<" "<<R<<" "<<e<<" n="<<count<<" norms="<<norms<<" hits="<<hits<<endl;}
