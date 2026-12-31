#include<bits/stdc++.h>
using namespace std;
struct S{
 int e,r,m,N,s; vector<int> deg,cur; bool inc[1<<16]={},proc[16]={}; vector<int> edges; long long nodes=0,leaves=0; bool found=false;
 int pc(int x){return __builtin_popcount((unsigned)x);} vector<int> vs(int x){vector<int>a;for(int i=0;i<N;i++)if(x>>i&1)a.push_back(i);return a;}
 int mask(vector<int>a){int x=0;for(int y:a)x|=1<<y;return x;}
 vector<vector<int>> choose(vector<int>a,int k){vector<vector<int>>out;vector<int>b;function<void(int)>f=[&](int i){if((int)b.size()==k){out.push_back(b);return;}for(int j=i;j<(int)a.size();j++){b.push_back(a[j]);f(j+1);b.pop_back();}};f(0);return out;}
 vector<int> star(int v,vector<int>A,vector<int>B,vector<int>P){vector<int>C;for(int i=0;i<4;i++){vector<int>Q;for(int b:B)if(b!=P[i])Q.push_back(b);for(int j=0;j<3;j++)for(int k=j+1;k<3;k++)C.push_back((1<<v)|(1<<A[i])|(1<<Q[j])|(1<<Q[k]));}return C;}
 vector<int> apex(int v,vector<int>B){int bm=mask(B);vector<int>C;for(int b:B)C.push_back((1<<v)|(bm^(1<<b)));return C;}
 bool add(int v,vector<int>C,int np){set<int>cs(C.begin(),C.end());for(int x:edges)if((x>>v&1)&&!cs.count(x))return false;int pm=0;for(int i=0;i<N;i++)if(proc[i])pm|=1<<i;for(int x:C)if((x&pm)&&!inc[x])return false;vector<int>added,dd(N);for(int x:C)if(!inc[x]){added.push_back(x);for(int i:vs(x))dd[i]++;}
 if(edges.size()+added.size()>e)return false;for(int i=0;i<N;i++)if(cur[i]+dd[i]>deg[i])return false;
 for(int x:added){inc[x]=true;edges.push_back(x);}bool ok=true;for(int x:added)for(int z=0;z<N;z++)if(!(x>>z&1)){int q=x|(1<<z);bool yes=true;for(int a:vs(q))if(!inc[q^(1<<a)]){yes=false;break;}if(yes)ok=false;}
 if(ok){for(int i=0;i<N;i++)cur[i]+=dd[i];proc[v]=true;dfs(np+1);proc[v]=false;for(int i=0;i<N;i++)cur[i]-=dd[i];}
 for(int x:added){inc[x]=false;edges.pop_back();}return found;}
 bool finish(){
  vector<int>X;for(int i=s;i<r;i++)X.push_back(i);
  vector<int> exE,exT;map<int,int>I;
  for(auto a:choose(X,4)){int q=mask(a);I[q]=exE.size();exE.push_back(q);}
  for(auto a:choose(X,3))exT.push_back(mask(a));
  vector<unsigned long long> bd(exT.size());vector<int> odd(exT.size());
  for(int i=0;i<(int)exT.size();i++){for(int q:edges)if((q&exT[i])==exT[i])odd[i]^=1;for(int j=0;j<(int)exE.size();j++)if((exE[j]&exT[i])==exT[i])bd[i]|=1ULL<<j;}
  unsigned long long base=0;int apex=X.empty()?-1:X.back();
  if(apex>=0)for(int i=0;i<(int)exT.size();i++)if(odd[i]&&!(exT[i]>>apex&1))base^=1ULL<<I.at(exT[i]|1<<apex);
  for(int i=0;i<(int)exT.size();i++)if((__builtin_popcountll(base&bd[i])&1)!=odd[i])return false;
  vector<unsigned long long>C{0};
  if(X.size()>=5){X.pop_back();for(auto a:choose(X,4)){int q=mask(a)|(1<<apex);unsigned long long c=0;for(int i:vs(q))c|=1ULL<<I.at(q^(1<<i));int n=C.size();for(int i=0;i<n;i++)C.push_back(C[i]^c);}}
  for(auto c:C){auto b=base^c;if(edges.size()+__builtin_popcountll(b)!=e)continue;auto dd=cur;int pd[16][16]={};for(int q:edges){auto a=vs(q);for(int i:a)for(int j:a)if(i<j)pd[i][j]++;}
    while(b){int i=__builtin_ctzll(b);b&=b-1;auto a=vs(exE[i]);for(int j:a){dd[j]++;for(int k:a)if(j<k)pd[j][k]++;}}
    bool ok=dd==deg;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(pd[i][j]%3)ok=false;if(ok)return true;
  }return false;
 }
 void dfs(int np){if(found)return;nodes++;if(np==s+m){leaves++;found=finish();return;}
 vector<int> reg;for(int i=0;i<N;i++)if((i<s||i>=r)&&!proc[i])reg.push_back(i);
 int v=-1,w=-1,best=INT_MAX;vector<int> bestE;for(int i:reg)for(int j=0;j<N;j++)if(proc[j]){vector<int> a;for(int x:edges)if((x>>i&1)&&(x>>j&1))a.push_back(x);if(a.empty())continue;int score=(i>=r?0:a.size()==6?1:2)*10000+i*100+j;if(score<best){best=score;v=i;w=j;bestE=a;}}
 if(v<0){v=reg[0];vector<int>avail,H;for(int i=0;i<N;i++)if(i!=v&&!proc[i]){avail.push_back(i);if(i<r)H.push_back(i);}
 if(v>=r){set<vector<int>> seen;for(auto B:choose(H,4)){if(np==0){vector<int>key;for(int b:B)key.push_back(deg[b]);sort(key.begin(),key.end());if(!seen.insert(key).second)continue;}if(add(v,apex(v,B),np))return;}}
 else{set<vector<int>> seen;for(auto B:choose(H,4)){vector<int>Aopts;int bm=mask(B);for(int a:avail)if(!(bm>>a&1))Aopts.push_back(a);for(auto A:choose(Aopts,4)){if(np==0){vector<int>key,aa,bb;for(int a:A)aa.push_back(deg[a]);for(int b:B)bb.push_back(deg[b]);sort(aa.begin(),aa.end());sort(bb.begin(),bb.end());key=aa;key.insert(key.end(),bb.begin(),bb.end());if(!seen.insert(key).second)continue;}auto P=B;sort(P.begin(),P.end());do{if(add(v,star(v,A,B,P),np))return;}while(next_permutation(P.begin(),P.end()));}}}return;}
 int d=bestE.size();if(v>=r){if(d!=3)return;int bm=0;for(int x:bestE)bm|=x;bm^=1<<v;if(pc(bm)!=4||(bm>>r))return;add(v,apex(v,vs(bm)),np);return;}
 int nb[16]={},nm=0;for(int x:bestE){int y=x^(1<<v)^(1<<w);auto a=vs(y);nb[a[0]]|=1<<a[1];nb[a[1]]|=1<<a[0];nm|=y;}
 if(d==3){if(pc(nm)!=3||(nm>>r))return;auto T=vs(nm);for(int x:T)if(pc(nb[x])!=2)return;for(int x=0;x<r;x++)if(x!=v&&x!=w&&!(nm>>x&1)){auto B=T;B.push_back(x);vector<int>opt;for(int a=0;a<N;a++)if(a!=v&&a!=w&&a!=x&&!(nm>>a&1))opt.push_back(a);for(auto A:choose(opt,3)){A.insert(A.begin(),w);auto P=T;do{auto Q=P;Q.insert(Q.begin(),x);if(add(v,star(v,A,B,Q),np))return;}while(next_permutation(P.begin(),P.end()));}}}
 else if(d==6){if(w>=r||pc(nm)!=6)return;auto W=vs(nm);for(int x:W)if(pc(nb[x])!=2)return;map<int,int> col;col[W[0]]=0;vector<int>q{W[0]};for(int j=0;j<(int)q.size();j++)for(int y:vs(nb[q[j]])){if(col.count(y)){if(col[y]==col[q[j]])return;}else{col[y]=1-col[q[j]];q.push_back(y);}}if(q.size()!=6)return;for(int bc=0;bc<2;bc++){vector<int>A,B3;for(auto [x,c]:col)(c==bc?B3:A).push_back(x);if(A.size()!=3||B3.size()!=3||(mask(B3)>>r))continue;vector<int>P;int bm=mask(B3);bool ok=true;for(int a:A){int z=bm&~nb[a];if(pc(z)!=1){ok=false;break;}P.push_back(__builtin_ctz(z));}if(!ok||pc(mask(P))!=3)continue;auto B=B3;B.push_back(w);for(int x=0;x<N;x++)if(x!=v&&x!=w&&!(nm>>x&1)){auto AA=A;AA.push_back(x);auto PP=P;PP.push_back(w);if(add(v,star(v,AA,B,PP),np))return;}}}
 }
};
void parts(int n,int k,int lo,vector<int>&a,vector<vector<int>>&R){if(k==0){if(n==0)R.push_back(a);return;}for(int i=lo;i<=n/k;i++){a.push_back(i);parts(n-i,k-1,i,a,R);a.pop_back();}}
int main(){for(int e:{26,31})for(int r=8;r<=e/3;r++){long long systems=0,nodes=0,leaves=0;for(int m=0;m<=min(e-3*r,e/4);m++){vector<vector<int>>R;vector<int>a;parts(e-3*r-m,r,0,a,R);for(auto x:R){S s;s.e=e;s.r=r;s.m=m;s.N=r+m;s.s=count(x.begin(),x.end(),0);for(int z:x)s.deg.push_back(12+4*z);for(int j=0;j<m;j++)s.deg.push_back(4);s.cur.resize(s.N);s.dfs(0);systems++;nodes+=s.nodes;leaves+=s.leaves;if(s.found){cout<<"REG ASSIGNMENT "<<e<<" "<<r<<" "<<m<<"\n";return 1;}}}cout<<e<<" "<<r<<" systems="<<systems<<" nodes="<<nodes<<" leaves="<<leaves<<endl;}}

