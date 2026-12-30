#include<bits/stdc++.h>
using namespace std;int a,z,M,target;vector<pair<int,int>> edgesEnd[300];int f[300];uint64_t nodes;
bool rec(int k,int r){
 nodes++; if(k>M)return r>=target;
 if(k>M || r+M-k+1<target)return false;
 int c1=-1,c2=-1;bool constrained=false;
 for(auto [i,j]:edgesEnd[k])if(f[i]!=f[j]){
  if(!constrained){c1=f[i];c2=f[j];constrained=true;}
  else{ if(c1!=f[i]&&c1!=f[j])c1=-1; if(c2!=f[i]&&c2!=f[j])c2=-1; if(c1<0&&c2<0)return false; }
 }
 if(constrained){if(c1>=0){f[k]=c1;if(rec(k+1,r))return true;}if(c2>=0){f[k]=c2;if(rec(k+1,r))return true;}}
 else{ for(int c=r;c>=0;c--){f[k]=c;if(rec(k+1,r+(c==r)))return true;} }
 return false;
}
int main(int argc,char**argv){a=atoi(argv[1]);target=a+1;int top=(1<<(a+1))-1;if(argc>2)top=atoi(argv[2]);for(z=4*a;z<=top;z++){M=z/2;for(auto &v:edgesEnd)v.clear();set<array<int,3>> E;for(int x=a;x<=z-a;x++)for(int y=x+1;x+y<=z-a;y++){array<int,3>v={min(x,z-x),min(y,z-y),min(x+y,z-x-y)};sort(v.begin(),v.end());if(v[0]<v[1]&&v[1]<v[2])E.insert(v);}for(auto v:E)edgesEnd[v[2]].push_back({v[0],v[1]});nodes=0;bool found=rec(a,0);cout<<a<<" "<<z<<" "<<E.size()<<" "<<nodes<<" "<<found<<endl;if(found){for(int k=a;k<=M;k++)cout<<f[k]<<" ";cout<<endl;}}
}
