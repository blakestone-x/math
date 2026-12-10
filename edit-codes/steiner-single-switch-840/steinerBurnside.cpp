#include <bits/stdc++.h>
using namespace std;using U=uint64_t;struct P{int line;U m;};struct Pack{int ls;U m;};vector<int>L;vector<P>V;map<pair<int,U>,int>ID;vector<Pack>Q[12];int e[9][9];long long dfs(int u,U z){if(u==4095)return 1;int i=__builtin_ctz(4095^u);long long n=0;for(auto q:Q[i])if(!(q.ls&u)&&!(q.m&z))n+=dfs(u|q.ls,z|q.m);return n;}
int main(){for(int x=0,t=0;x<9;x++)for(int y=x+1;y<9;y++)e[x][y]=e[y][x]=t++;for(int i=0;i<3;i++){int t=0;for(int y=0;y<3;y++)t|=1<<(3*i+y);L.push_back(t);for(int m=0;m<3;m++){t=0;for(int x=0;x<3;x++)t|=1<<(3*x+(m*x+i)%3);L.push_back(t);}}sort(L.begin(),L.end());
for(int l=0;l<12;l++){vector<int>v;for(int i=0;i<9;i++)if(!(L[l]>>i&1))v.push_back(i);set<U>s;do{U t=0;for(int k=0;k<6;k+=2)t|=1ull<<e[v[k]][v[k+1]];s.insert(t);}while(next_permutation(v.begin(),v.end()));assert(s.size()==15);for(auto t:s){ID[{l,t}]=V.size();V.push_back({l,t});}}
long long sum=0,group=0,id=0;map<long long,int>hist;
for(int s=0;s<9;s++)for(int a=0;a<9;a++)for(int b=0;b<9;b++)if((a/3*(b%3)+9-a%3*(b/3))%3){int map9[9],ml[12],rows[180];for(int i=0;i<9;i++){int x=i/3,y=i%3;map9[i]=3*((s/3+x*(a/3)+y*(b/3))%3)+(s%3+x*(a%3)+y*(b%3))%3;}
for(int i=0;i<12;i++){int m=0;for(int j=0;j<9;j++)if(L[i]>>j&1)m|=1<<map9[j];ml[i]=find(L.begin(),L.end(),m)-L.begin();}
for(int i=0;i<180;i++){U m=0;for(int j=0;j<9;j++)for(int k=j+1;k<9;k++)if(V[i].m>>e[j][k]&1)m|=1ull<<e[map9[j]][map9[k]];rows[i]=ID.at({ml[V[i].line],m});}
for(auto&v:Q)v.clear();bitset<180>seen;for(int i=0;i<180;i++)if(!seen[i]){int k=i,m=0;U z=0;bool ok=1;do{seen[k]=1;int l=1<<V[k].line;if((l&m)||(V[k].m&z))ok=0;m|=l;z|=V[k].m;k=rows[k];}while(k!=i);if(ok)for(int j=0;j<12;j++)if(m>>j&1)Q[j].push_back({m,z});}
long long n=dfs(0,0);sum+=n;group++;hist[n]++;bool isid=1;for(int i=0;i<9;i++)isid&=(map9[i]==i);if(isid)id=n;}
cout<<"group "<<group<<" identity fixed "<<id<<" sum fixed "<<sum<<" Burnside orbits "<<sum/group<<"\n";for(auto [v,n]:hist)cout<<"fixed "<<v<<" maps "<<n<<"\n";}
