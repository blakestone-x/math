#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;

// Exact check of both translations/reflections on a periodic color word.
bool valid(const vector<int>& C,int a,int b,int c){
 int m=C.size();a%=m;b%=m;c%=m;
 for(int x=0;x<m;x++){
  if(((1<<C[x])|(1<<C[(x+a)%m])|(1<<C[(x+b)%m])|(1<<C[(x+c)%m]))!=7)return false;
  if(((1<<C[x])|(1<<C[(x+m-a)%m])|(1<<C[(x+m-b)%m])|(1<<C[(x+m-c)%m]))!=7)return false;
 }return true;
}
// floor(n/k) mod 3. For each x modulo k only the four listed cuts
// can change the relative colors. Reflection permutes colors via n -> -1-n.
bool block(int a,int b,int c,int k){
 int A=a/k,B=b/k,C=c/k, ar=a%k,br=b%k,cr=c%k;
 for(int x:{0,k-ar,k-br,k-cr}){
  if(x>=k)continue;
  int mask=1|(1<<((A+(x+ar>=k))%3))|(1<<((B+(x+br>=k))%3))|(1<<((C+(x+cr>=k))%3));
  if(mask!=7)return false;
 }return true;
}
bool gen(vector<int>&v,int i,int a,int b,int c){
 if(i==(int)v.size())return valid(v,a,b,c);
 for(int k=0;k<3;k++){v[i]=k;if(gen(v,i+1,a,b,c))return true;}return false;
}
// A canonical residue set under shifts and multiplication by units.
// If size 3 repeat last entry; duplicates are harmless in valid().
array<int,4> key_for(int a,int b,int c,int p){
 vector<int>s={0,a%p,b%p,c%p};sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());
 if(s.size()<3)return {p,100,100,100};
 array<int,4>key={p,100,100,100};
 for(int u=1;u<p;u++)if(gcd(u,p)==1)for(int x:s){
  vector<int>t;for(int z:s)t.push_back(((z-x+p)*u)%p);
  sort(t.begin(),t.end());if(t.size()==3)t.push_back(t.back());
  key=min(key,array<int,4>{p,t[1],t[2],t[3]});
 }return key;
}
int main(){
 vector<vector<int>> runs;
 for(int m=3;m<=30;m++)for(int i=1;i<m-1;i++)for(int j=1;j<m-i;j++){
  vector<int>C;C.insert(C.end(),i,0);C.insert(C.end(),j,1);C.insert(C.end(),m-i-j,2);runs.push_back(C);
 }
 map<array<int,4>,bool>cache;array<int64_t,7>count{};int64_t total=0,fail=0;
 for(int c=3;c<=288;c++)for(int a=1;a<c-1;a++)for(int b=a+1;b<c;b++){
  if(gcd(gcd(a,b),c)!=1||a+b>c)continue;
  total++;
  bool ok=false;
  for(int k=1;k<=c;k++)if(block(a,b,c,k)){
   // Independently verify directly on the whole period, not only the cuts.
   vector<int>C(3*k);for(int i=0;i<3*k;i++)C[i]=i/k;
   if(!valid(C,a,b,c))return 2;
   ok=true;break;
  }
  if(ok){count[0]++;continue;}
  // Large symmetric cyclic lemma handles every m>=289 even if c<=288.
  int m=c-a+b,A=b-a,B=b;
  if(m>=289){count[1]++;continue;}
  for(auto&C:runs)if(valid(C,a,b,c)){ok=true;break;}
  if(ok){count[2]++;continue;}
  for(int p=3;p<=100&&!ok;p++)for(int u=1;u<p&&!ok;u++)if(gcd(u,p)==1)for(int k=1;3*k<=p&&!ok;k++){
   vector<int>v(p);for(int i=0;i<p;i++)v[i]=(i/k)%3;
   if(valid(v,a*u%p,b*u%p,c*u%p))ok=true;
  }
  if(ok){count[3]++;continue;}
  for(int p=3;p<=12&&!ok;p++){
   auto key=key_for(a,b,c,p);if(key[1]==100)continue;
   auto it=cache.find(key);
   if(it==cache.end()){vector<int>v(p);v[0]=0;ok=gen(v,1,key[1],key[2],key[3]);cache[key]=ok;}
   else ok=it->second;
  }
  if(ok){count[4]++;continue;}
  vector<int>C(m);
  for(int step:{A,B}){
   int other=A+B-step,d=gcd(m,step),e=m/d;
   if(e%2==0&&d>1&&gcd(d,other)==1){
    for(int i=0;i<d;i++){
     int p=(i==d-1&&d%2)?2:i%2;
     for(int j=0;j<e;j++)C[(i*other+j*step)%m]=p==0?j%2:p==1?2*(j%2):1+j%2;
    }
    if(valid(C,a,b,c)){ok=true;break;}
   }
   if(d==1)for(int s=3;s<=m&&!ok;s+=3){
    for(int i=0;i<m;i++){int k=(i*s)/m,begin=(k*m+s-1)/s;C[(i*step)%m]=(k%3+(i-begin)%2)%3;}
    if(valid(C,a,b,c)){ok=true;break;}
   }
   if(ok)break;
  }
  if(ok){count[5]++;continue;}
  const vector<int>last={0,0,0,1,0,0,1,1,1,2,2,1,2,2,2};
  if(valid(last,a,b,c)){count[6]++;continue;}
  cerr<<"Unverified "<<a<<" "<<b<<" "<<c<<"\n";fail++;
 }
 cout<<"Primitive normalized cases: "<<total<<"\n";
 for(int i=0;i<7;i++)cout<<"Stage "<<i+1<<": "<<count[i]<<"\n";
 cout<<"Unverified: "<<fail<<"\n";
 if(total!=1650177||accumulate(count.begin(),count.end(),int64_t(0))+fail!=total||fail)return 1;
 return 0;
}
