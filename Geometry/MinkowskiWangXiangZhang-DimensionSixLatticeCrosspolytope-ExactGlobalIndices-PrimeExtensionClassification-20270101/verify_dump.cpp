// Independently reconstruct every dumped non-Case-I lattice by residue generation.
// No dependence on checker.cpp code or hashes. Also checks exact lattice determinant.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <sstream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std; using I=__int128;
using V=array<int,6>;using W=array<long long,6>;using M=array<W,6>;
uint64_t key(const V&v){uint64_t x=0;for(int i=0;i<6;i++){assert(v[i]>=0&&v[i]<1024);x=x*1024+v[i];}return x;}
int mod(long long x,int n){int r=x%n;return r<0?r+n:r;}
V add(V a,const V&b,int n){for(int j=0;j<6;j++)a[j]=(a[j]+b[j])%n;return a;}
int weight(const V&a,int n){int x=0;for(int z:a)x+=min(z,n-z);return x;}
int orderGcd(const V&a,int n){for(int x:a)n=gcd(n,x);return n;}
I det(M q){I a[6][6];for(int i=0;i<6;i++)for(int j=0;j<6;j++)a[i][j]=q[i][j];int sign=1;I prev=1;for(int k=0;k<5;k++){int r=k;while(r<6&&a[r][k]==0)r++;if(r==6)return 0;if(r!=k){for(int j=0;j<6;j++)swap(a[r][j],a[k][j]);sign=-sign;}I pivot=a[k][k];for(int i=k+1;i<6;i++)for(int j=k+1;j<6;j++){I u,v,m;assert(!__builtin_mul_overflow(a[i][j],pivot,&u));assert(!__builtin_mul_overflow(a[i][k],a[k][j],&v));assert(!__builtin_sub_overflow(u,v,&m));assert(m%prev==0);a[i][j]=m/prev;}for(int i=k+1;i<6;i++)a[i][k]=0;prev=pivot;}return sign*a[5][5];}
struct R{int n;M q;vector<uint64_t> E;};
int main(int argc,char**argv){assert(argc==2);ifstream f(argv[1]);assert(f.good());string line;long long total=0,free=0,cy=0;int maxOrd=0,maxFree=0;array<int,688> hist{},fhist{};vector<R> top;
 while(getline(f,line))if(line.rfind("CLASS ",0)==0){
   istringstream s(line);string word;int n,m,c;s>>word>>n>>m>>c;assert(n>=2&&n<=687);M q{};for(auto&r:q)for(auto&x:r)assert(bool(s>>x));
   I D=det(q);if(D<0)D=-D;I expect=1;for(int j=0;j<5;j++)expect*=n;assert(D==expect);
   vector<V>E(1);unordered_set<uint64_t> seen{0};seen.reserve(n*2);
   for(int j=0;j<6;j++){V g{};for(int i=0;i<6;i++)g[i]=mod(q[i][j],n);if(seen.count(key(g)))continue;
      size_t old=E.size();V t=g;while(!seen.count(key(t))){for(size_t k=0;k<old;k++){V v=add(E[k],t,n);assert(seen.insert(key(v)).second);E.push_back(v);}assert(E.size()<=size_t(n));t=add(t,g,n);}
   }
   assert(E.size()==size_t(n));int minimum=3*n;bool cyclic=false;array<int,6> d{};d.fill(n);
   for(size_t k=1;k<E.size();k++){assert(key(E[k])!=0);minimum=min(minimum,weight(E[k],n));if(orderGcd(E[k],n)==1)cyclic=true;for(int j=0;j<6;j++)d[j]=gcd(d[j],E[k][j]);}
   assert(minimum==m&&m>=n&&cyclic==bool(c));for(int x:d)assert(x>1);
   total++;hist[n]++;if(cyclic)cy++;if(m>n){free++;fhist[n]++;maxFree=max(maxFree,n);}maxOrd=max(maxOrd,n);
   if(n==256){R r;r.n=n;r.q=q;for(const auto&v:E)r.E.push_back(key(v));sort(r.E.begin(),r.E.end());top.push_back(move(r));}
 }
 assert(total==135658&&free==4204&&cy==8798&&maxOrd==256&&maxFree==160&&top.size()==7);
 // Independent exhaustive equivalence test of all seven extremal classes.
 int pairs=0;
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++){pairs++;array<int,6> perm{0,1,2,3,4,5};bool found=false;
   do{for(int signs=0;signs<32;signs++){bool ok=true;for(int col=0;col<6;col++){V v{};for(int row=0;row<6;row++){long long x=top[i].q[row][col];if(row>0&&(signs&(1<<(row-1))))x=-x;v[perm[row]]=mod(x,256);}if(!binary_search(top[j].E.begin(),top[j].E.end(),key(v))){ok=false;break;}}if(ok){found=true;break;}}if(found)break;}while(next_permutation(perm.begin(),perm.end()));assert(!found);
 }
 for(int n=2;n<=687;n++)if(hist[n])cout<<n<<" "<<hist[n]<<" "<<fhist[n]<<"\n";
 cout<<"PASS determinant+residue generation "<<total<<" ordinary, "<<free<<" free, "<<cy<<" cyclic; max noncase ordinary "<<maxOrd<<", free "<<maxFree<<"; "<<pairs<<" extremal pair inequivalences by all signed permutations\n";
}

