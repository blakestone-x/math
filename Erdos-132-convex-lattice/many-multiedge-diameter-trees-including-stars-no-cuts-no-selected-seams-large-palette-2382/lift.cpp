// Diagnostic only; analytic argument does not require a bound on word length.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
#include <algorithm>
using namespace std;
#ifdef NDEBUG
#error keep assertions
#endif
constexpr int M=128;
struct Edge {int a,b;};
long long forks=0,traps=0,samples,masked,suppressed,switch_moves,witnesses,slots,cnt_pairs,candidates;
bool D[M][M],mark[M][M],ordinary[M][M];
bool hide[M];int deg[M],owned[M],outA[M][2];
void test(const vector<string>& blocks){
 int k=blocks.size(),nx=k,n=2*k;
 for(auto& w:blocks){nx+=count(w.begin(),w.end(),'x');n+=w.size();}
 assert(n<M);
 vector<Edge> edges;
 for(int i=0;i<n;i++){
    hide[i]=false;deg[i]=owned[i]=0;
    for(int j=0;j<n;j++)D[i][j]=mark[i][j]=ordinary[i][j]=false;
 }
 auto put=[&](int a,int b){
    assert(a<b&&b<n);D[a][b]=D[b][a]=true;
    deg[a]++;deg[b]++;edges.push_back({a,b});
 };
 int a=0,b=nx,sw=0;
 auto slot=[&](int a,int b){
    assert(!mark[a][b]&&!D[a][b]);mark[a][b]=mark[b][a]=true;
 };
 for(int j=0;j<k;j++){
    auto& w=blocks[j]; put(a,b);
    for(int r=0;r<(int)w.size();r++){
       if(r&&w[r]==w[r-1]){
          hide[w[r]=='x'?a:b]=true;
       }else if(r){
          sw++; if(w[r]=='x')slot(a+1,b-1);else slot(a-1,b+1);
       }
       if(w[r]=='x')a++;else b++;
       put(a,b);
    }
    int c=j+1==k?nx:a+1,d=j+1==k?0:b+1;
    slot(a,d);slot(b,c);
    ordinary[a][c]=ordinary[c][a]=ordinary[b][d]=ordinary[d][b]=true;
    a++;b++;
 }
 assert(a==nx&&b==n);
 int u=0,term=0,piv=0;int ordpartner[M]{};int a0=0; for(auto&w:blocks)if(w.find_first_not_of(w[0])==string::npos)a0++;
 for(int i=0;i<n;i++){
    int remain=0,nord=0,mo=0;
    for(int j=0;j<n;j++){
       if(!hide[j]&&D[i][j])remain++;
       if(ordinary[i][j]){ordpartner[i]=j;nord++;}
       if(mark[i][j]){
          mo++;
          assert(!D[i][j]);
          if(hide[i]||hide[j])switch_moves++;
       }
    }
    assert(mo<=2&&nord<=2);if(nord==2){forks++;assert(deg[i]>=2&&remain==2&&!hide[i]);}
    if(hide[i]){assert(deg[i]==1&&!nord);u++;}
    else{
       assert(1<=remain&&remain<=2);assert((deg[i]>=2)==(remain==2));
       if(nord){term++;if(remain==2)piv++;}
    }
 }
 assert(term==4*k-a0&&piv==2*k-a0&&sw==n-u-3*k);suppressed+=u;
 vector<int> reduced;for(int i=0;i<n;i++)if(!hide[i])reduced.push_back(i);
 for(int r=0;r<(int)reduced.size();r++)for(int t=1;t<=2;t++){
    int x=reduced[r],y=reduced[(r+t)%reduced.size()];assert((t==2||!mark[x][y])&&!D[x][y]);
 }
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
    if(D[i][j])assert(j-i>2&&n-(j-i)>2);
    if(mark[i][j])assert(j-i>1&&n-(j-i)>1);
    if(D[i][j])continue;
    int amount=2;
    for(auto [s,t]:edges){
       if(i==s||i==t||j==s||j==t)continue;
       if((i<s&&s<j)!=(i<t&&t<j))continue;
       int order[4]={i,j,s,t};sort(order,order+4);
       int need=D[order[0]][order[2]]+D[order[1]][order[3]];
       amount=min(amount,need);
       if(!amount)break;
    }
    assert(mark[i][j]==(amount==2));
    if(amount==2){slots++;continue;}
    if(!amount)continue;
    cnt_pairs++;
    int start[2]={i,j};
    bool viable[2]{}, direct[2]{};
    for(int t=0;t<2;t++)for(int dir:{1,-1}){
       int x=start[t],v=(start[1-t]+dir+n)%n;
       if(mark[x][v]||D[x][v])viable[t]=true;
       if(D[x][v])direct[t]=true;
    }
    if(!viable[0]||!viable[1])continue;
    candidates++;
    assert(!direct[0]||!direct[1]);
    int ways=0;
    for(int t=0;t<2;t++)if(!direct[t])for(int dir:{1,-1}){
       int x=start[t],y=start[1-t],v=(y+dir+n)%n;
       if(!mark[x][v])continue;
       ways++;assert(owned[v]<2);outA[v][owned[v]++]=x;witnesses++;
       assert(deg[v]==1);
       bool both=false;for(int z=0;z<n;z++)if(D[v][z]&&D[y][z])both=true;
       assert(both);
       int z=(v+dir+n)%n;
       assert(D[x][z]);
       if(!hide[v])assert(ordinary[v][z]&&ordpartner[v]==z);
    }
    assert(ways);
 }
 for(int i=0;i<n;i++)assert(owned[i]<=1+int(hide[i]));
 for(int m=0;m<n;m++)if(owned[m]==2){
    int x=(m+n-1)%n,y=(m+1)%n,w=outA[m][0],r=outA[m][1];
    if(!D[x][w])swap(w,r);
    assert(hide[m] && !hide[x] && !hide[y] && deg[x]>=2 && deg[y]>=2);
    assert(D[x][w] && D[y][r] && !D[x][r] && !D[y][w] && !D[w][r]);
    assert(w!=r && mark[m][w] && mark[m][r]);
    for(int b=0;b<n;b++)if(D[m][b])assert(D[x][b]&&D[y][b]&&b!=w&&b!=r);
    traps++;
 }
 samples++;if(u)masked++;
}
int main(){
 vector<string> mix;
 for(int j=1;j<=5;j++)for(int z=0;z<(1<<j);z++){
    string w;for(int q=0;q<j;q++)w+=(z>>q&1?'x':'y');mix.push_back(w);
 }
 for(auto& a:mix)for(auto& b:mix)for(auto& c:mix)if(a.find_first_not_of(a[0])==string::npos||b.find_first_not_of(b[0])==string::npos||c.find_first_not_of(c[0])==string::npos)test({a,b,c});
 for(int k=4;k<=8;k++)for(int r=0;r<512;r++){
    vector<string> v;
    for(int i=0;i<k;i++){
       string w=((r>>i)&1)?"xy":"yx";
       w=string(1+(i+3*r)%6,w.front())+string(1+(i+r)%4,w.back())+((r+3*i)%2?"":"xxyy");
       if(!i||((r+i)%3==1))w=string(1+(i+r)%6,w[0]);
       v.push_back(w);
    }
    test(v);
 }
 cout<<"forks "<<forks<<" double-owner trapezoid candidates "<<traps<<'\n';
 cout<<"raw "<<samples<<" nontrivial fans "<<masked<<" hidden "<<suppressed<<" switches touching hidden (directed) "<<switch_moves<<'\n';
 cout<<"slots "<<slots<<" geometric fallback pool "<<cnt_pairs<<" candidate pairs "<<candidates<<" owner witnesses "<<witnesses<<'\n';
}
