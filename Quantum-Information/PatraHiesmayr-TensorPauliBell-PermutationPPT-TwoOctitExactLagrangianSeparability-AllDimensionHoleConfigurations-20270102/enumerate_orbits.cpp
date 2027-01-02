#include <bits/stdc++.h>
using namespace std;
int D=8,N=64;
int sp(int a,int b){return (__builtin_popcount((a&7)&(b>>3))+__builtin_popcount((b&7)&(a>>3)))&1;}
string canon(vector<int> f){
 int m=f.size(),q=1<<m;
 vector<int> x(q),ker;
 for(int a=1;a<q;a++){int i=__builtin_ctz(a);x[a]=x[a^(1<<i)]^f[i];if(!x[a])ker.push_back(a);}
 vector<int> deg(m),col(m),adj(m);
 for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(sp(f[i],f[j])){adj[i]|=1<<j;++deg[i];}
 vector<vector<int>> sig(m);
 for(int i=0;i<m;i++){sig[i].push_back(deg[i]);for(int k=2;k<=m;k++){int z=0;for(int u:ker)if((u>>i&1)&&__builtin_popcount(u)==k)z++;sig[i].push_back(z);}}
 auto refine=[&](){auto vals=sig;sort(vals.begin(),vals.end());vals.erase(unique(vals.begin(),vals.end()),vals.end());for(int i=0;i<m;i++)col[i]=lower_bound(vals.begin(),vals.end(),sig[i])-vals.begin();return (int)vals.size();};
 int n=refine(),nold=0;while(nold<n){nold=n;for(int i=0;i<m;i++){sig[i]={col[i]};for(int c=0;c<n;c++){int z=0;for(int j=0;j<m;j++)if(col[j]==c&&(adj[i]>>j&1))z++;sig[i].push_back(z);}}n=refine();}
 vector<vector<int>> groups(n);for(int i=0;i<m;i++)groups[col[i]].push_back(i);
 string best;vector<int> p;
 function<void(int)> rec=[&](int g){
 if(g==n){string s;int b=0,k=0;for(int i=0;i<m;i++)for(int j=0;j<i;j++){b|=((adj[p[i]]>>p[j])&1)<<k;if(++k==7){s+=char(b+1);b=k=0;}}if(k)s+=char(b+1);vector<int> v;for(int u:ker){int z=0;for(int i=0;i<m;i++)if(u>>p[i]&1)z|=1<<i;v.push_back(z);}sort(v.begin(),v.end());for(int z:v)s+=char(z);if(best.empty()||s<best)best=s;return;}
 auto a=groups[g];do{for(int i:a)p.push_back(i);rec(g+1);for(int i:a)p.pop_back();}while(next_permutation(a.begin(),a.end()));
 };
 rec(0);return best;
}
int main(int argc,char **argv){
 if(argc!=2){cerr<<"usage: enumerate_orbits OUTPUT_DIRECTORY\n";return 1;}
 string prefix=argv[1];vector<vector<int>> reps={{}};for(int t=1;t<=8;t++){
 unordered_map<string,vector<int>> next;
 for(auto f:reps)for(int x=1;x<N;x++)if(find(f.begin(),f.end(),x)==f.end()){
 auto g=f;g.push_back(x);sort(g.begin(),g.end());auto s=canon(g);next.try_emplace(s,g);}
 reps.clear();for(auto &[s,g]:next)reps.push_back(g);
 sort(reps.begin(),reps.end());cerr<<t<<" "<<reps.size()<<"\n";
 ofstream o(prefix+"/orbits-"+to_string(t)+".txt");for(auto f:reps){for(int x:f)o<<x<<" ";o<<"\n";}
 }}
