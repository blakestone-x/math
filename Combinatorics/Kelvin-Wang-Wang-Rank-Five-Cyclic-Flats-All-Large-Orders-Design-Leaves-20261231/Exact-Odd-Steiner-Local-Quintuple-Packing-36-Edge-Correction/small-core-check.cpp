#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
vector<int> subsets(int r,int k){vector<int>a;for(int x=0;x<(1<<r);x++)if(__builtin_popcount((unsigned)x)==k)a.push_back(x);return a;}
vector<U> cycles(int r,int k,const vector<int>& E){map<int,int>idx;for(int i=0;i<(int)E.size();i++)idx[E[i]]=i;vector<U>c{0};for(int a:subsets(r-1,k)){int b=a|(1<<(r-1));U g=0;for(int j=0;j<r;j++)if(b>>j&1)g|=U(1)<<idx[b^(1<<j)];size_t n=c.size();for(size_t j=0;j<n;j++)c.push_back(c[j]^g);}return c;}
long long choose[100][15];
size_t rank_multi(const vector<int>&B){size_t x=0;for(int i=0;i<(int)B.size();i++)x+=choose[B[i]+i][i+1];return x;}
int main(int argc,char**argv){int e=argc>1?atoi(argv[1]):31;for(int n=0;n<100;n++){choose[n][0]=1;for(int k=1;k<15&&k<=n;k++)choose[n][k]=k==n?1:choose[n-1][k-1]+choose[n-1][k];}
for(int r=4;r<=min(7,e/3);r++){auto E=subsets(r,4),pairs=subsets(r,2);int N=E.size();map<int,int>idx;for(int i=0;i<N;i++)idx[E[i]]=i;
auto C=cycles(r,4,E);vector<U>pm,vm;for(int p:pairs){U x=0;for(int i=0;i<N;i++)if((p&E[i])==p)x|=U(1)<<i;pm.push_back(x);}for(int v=0;v<r;v++){U x=0;for(int i=0;i<N;i++)if(E[i]>>v&1)x|=U(1)<<i;vm.push_back(x);}
vector<vector<int>>P;vector<int>p(r);iota(p.begin(),p.end(),0);do{vector<int>map(N);for(int i=0;i<N;i++){int x=0;for(int v=0;v<r;v++)if(E[i]>>v&1)x|=1<<p[v];map[i]=idx[x];}P.push_back(map);}while(next_permutation(p.begin(),p.end()));
for(int m=0;m<=e-3*r;m++){int hs=e-4*m;if(hs<0||hs>N)continue;size_t total=choose[N+m-1][m];vector<bool>done(total);vector<int>B(m);bool stop=false;long long reps=0,weight=0,vertex=0;function<bool(int,int)>rec=[&](int j,int lo){if(j<m){for(int i=lo;i<N;i++){B[j]=i;if(rec(j+1,i))return true;}return false;}
size_t bidx=rank_multi(B);if(done[bidx])return false;reps++;vector<int>bp(pairs.size()),bv(r);U parity=0,bmask=0;for(int i:B){parity^=U(1)<<i;bmask|=U(1)<<i;for(int z=0;z<(int)pairs.size();z++)bp[z]+=(E[i]&pairs[z])==pairs[z];for(int v=0;v<r;v++)bv[v]+=(E[i]>>v)&1;}
for(auto&mp:P){vector<int>BB;for(int i:B)BB.push_back(mp[i]);sort(BB.begin(),BB.end());done[rank_multi(BB)]=true;}
for(U c:C){U H=c^parity;if(__builtin_popcountll(H)!=hs||H&bmask)continue;weight++;bool ok=true;for(int v=0;v<r;v++){int d=__builtin_popcountll(H&vm[v])+3*bv[v];if(d<12||d%4){ok=false;break;}}if(!ok)continue;vertex++;for(int z=0;z<(int)pairs.size();z++)if((__builtin_popcountll(H&pm[z])+2*bp[z])%3){ok=false;break;}if(ok){cout<<"FOUND e="<<e<<" r="<<r<<" m="<<m<<" H";for(int i=0;i<N;i++)if(H>>i&1)cout<<" "<<E[i];cout<<" B";for(int i:B)cout<<" "<<E[i];cout<<endl;return true;}}
return false;};
if(rec(0,0))return 0;cout<<"e "<<e<<" r "<<r<<" m "<<m<<" reps "<<reps<<" weight "<<weight<<" vertex "<<vertex<<endl;
}
}
cout<<"NONE"<<endl;}
