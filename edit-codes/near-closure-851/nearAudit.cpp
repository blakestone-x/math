#include <bits/stdc++.h>
using namespace std;using U=unsigned long long;const int N=(1<<24);using W=array<int,12>;
int K=4;array<W,9>A;vector<unsigned short> flags(N);long long nn=0,tot=0,src=0,inc=0,nodes[10],edg=0;
int ed(const W&a,const W&b){int p[13],q[13];iota(p,p+13,0);int hd=0;for(int i=1;i<=12;i++){q[0]=i;for(int j=1;j<=12;j++)q[j]=min({p[j]+1,q[j-1]+1,p[j-1]+(a[i-1]!=b[j-1])});hd+=a[i-1]!=b[i-1];if(q[i]<hd)return -1;copy(q,q+13,p);}return p[12];}
W decode(int x){W w;for(int j=0;j<12;j++)w[j]=x>>(22-2*j)&3;return w;}
void trie(int d,int k,int h,int x,const array<int,13>&p){if(d==12){if(h==2)flags[x]|=1u<<k;return;}for(int l=0;l<4;l++){int h2=h+(A[k][d]==l);if(h2>2||h2+11-d<2)continue;array<int,13>q{};q[0]=1+d;for(int i=1;i<=12;i++)q[i]=min({p[i]+1,q[i-1]+1,p[i-1]+(A[k][i-1]!=l)});if(q[d+1]!=d+1-h2)continue;trie(d+1,k,h2,x*4+l,q);}}
int ham(int a,int b){int z=a^b;return __builtin_popcount((z|z>>1)&0x555555);}
vector<vector<int>> E;
void dfs(int d,const vector<int>&s){nodes[d]++;if(d==9){tot++;return;}for(int j=0;j+9-d<=(int)s.size();j++){if(d==8){tot+=s.size()-j;nodes[9]+=s.size()-j;break;}vector<int>z;auto&v=E[s[j]];set_intersection(s.begin()+j+1,s.end(),v.begin(),v.end(),back_inserter(z));if((int)z.size()>=8-d)dfs(d+1,z);}}
int main(){string w;while(cin>>w){src++;for(int i=0;i<9;i++){if(i)cin>>w;for(int j=0;j<12;j++)A[i][j]=w[j]-'0';}fill(flags.begin(),flags.end(),0);array<int,13>p;iota(p.begin(),p.end(),0);for(int k=0;k<9;k++)trie(0,k,0,0,p);
for(int mask=0;mask<512;mask++)if(__builtin_popcount(mask)==K){bool ok=1;for(int i=0;i<9;i++)if(mask>>i&1)for(int j=0;j<i;j++)if((mask>>j&1)&&ed(A[i],A[j])!=10)ok=0;if(!ok)continue;nn++;vector<int>C;for(int x=0;x<N;x++)if((flags[x]&mask)==mask)C.push_back(x);vector<W>v;for(int z:C)v.push_back(decode(z));inc+=v.size();int n=C.size();E.assign(n,{});for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(ham(C[i],C[j])==10&&ed(v[i],v[j])==10){E[i].push_back(j);edg++;}vector<int>s(n);iota(s.begin(),s.end(),0);dfs(K,s);}}
printf("templates %lld eligible literal four-cores %lld neighbor incidences %lld geodesic edges %lld DFS",src,nn,inc,edg);for(int i=K;i<=9;i++)printf(" %lld",nodes[i]);printf(" full nine-cliques %lld\n",tot);}
