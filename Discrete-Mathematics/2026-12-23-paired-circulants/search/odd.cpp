// Adapted from search.cpp in the parity release. Stop at the first hit.
// Use odd moduli only, so that the labels can be lifted into either parity.
// Test symmetric supports in a cyclic group up to sign and unit scaling.
#include <algorithm>
#include <cstdlib>
#include <string>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <numeric>
using namespace std;
using Mask=bitset<128>;
int w,d,t,f;
int a[20],g[128],ratio[128][128];
Mask addPair[128][128],fixedPair[128];
uint64_t visits;
Mask bit(int x){
  x=abs(x);
  x=min(x,w-x);
  Mask b;
  if (x) b.set(x-1);
  return b;
}
bool rec(int len,int l,Mask seen){
  ++visits;
  int need=w/2-int(seen.count());
  if(!need){
    for(int j=0;j<len;++j)cout<<a[j]<<" ";
    return true;
  }
  // The t-len remaining orbits can contribute at most this many classes.
  if(need>(t-len)*(t+len-1+f))return false;
  for(int i=l;i<=(w-1)/2-(t-len-1);++i){
    if(!len ? g[i]!=i : g[i]<a[0])continue;
    // If a unit occurs, minimize the second representative among all
    // dilations putting one of the unit orbits first.
    if (len && a[0]==1) {
      const int second=(len==1?i:a[1]);
      bool canonical=true;
      for(int j=0;j<len;++j)
        if (min(ratio[i][a[j]],ratio[a[j]][i]) < second) {canonical=false;break;}
      if(!canonical)continue;
    }
    Mask s=seen|fixedPair[i];
    for(int j=0;j<len;++j)s|=addPair[i][a[j]];
    a[len]=i;
    if(rec(len+1,i+1,s))return true;
  }
  return false;
}
int main(int argc,char**argv){
  const int first=argc>1?stoi(argv[1]):2;
  const int last=argc>2?stoi(argv[2]):18;
  if(first<2||last>18||last<first)return 2;
  for(d=first;d<=last;++d){
    visits=0;int count=0;
    for(f=d%2;f<=2;f+=2){
      t=(d-f)/2;
      if (t==0) continue; // the construction needs a nontrivial orbit
      int mx=1+2*t*(t-1)+2*t*f+(f==2);
      for(w=mx;w>1 && 1000*w>366*d*d;--w){
        if (f==2 || !(w%2))continue;
        ++count;
        for(int i=1;i<=(w-1)/2;++i){
          g[i]=gcd(w,i);
          fill(ratio[i],ratio[i]+128,128);
          if (g[i]==1) for(int k=1;k<=(w-1)/2;++k){
            int v=(k*i)%w;
            ratio[i][min(v,w-v)]=k;
          }
          fixedPair[i]=f?bit(i):Mask();
          if(f==2)fixedPair[i]|=bit(w/2-i);
          for(int j=1;j<i;++j)addPair[i][j]=bit(i+j)|bit(i-j);
        }
        if(rec(0,1,f==2?bit(w/2):Mask())){
          cout<<"hit d="<<d<<" w="<<w<<" fixed="<<f<<endl;return 0;
        }
      }
    }
    cout<<"d="<<d<<" feasible parameter pairs="<<count<<" search nodes="<<visits<<", no hit"<<endl;
  }
}
