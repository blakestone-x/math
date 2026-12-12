#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <array>
#include <vector>
#include <cstring>
using namespace std;
const int N=4096;
int sig[4],W[N][6],F[N][12],code[N],M[N][4],A[N][N/32],H[N][N/32],CT[6][4]={},P[9],limit=4096,startAt=0;
long long cnt[10]={},tests=0,extra=0,solutions=0;
vector<array<int,4>> grp;
int ed(const int*x,const int*y,int n){int p[13],q[13];for(int j=0;j<=n;j++)p[j]=j;for(int i=0;i<n;i++){q[0]=i+1;for(int j=0;j<n;j++)q[j+1]=min({p[j+1]+1,q[j]+1,p[j]+(x[i]!=y[j])});copy(q,q+n+1,p);}return p[n];}
int fast(int x,int y){unsigned vp=~0u,vm=0;int s=12;for(int j=0;j<12;j++){unsigned eq=M[x][F[y][j]],xv=eq|vm,xh=(((eq&vp)+vp)^vp)|eq,ph=vm|~(xh|vp),mh=vp&xh;s+=(int)(ph>>11&1)-(int)(mh>>11&1);ph=ph*2+1;mh*=2;vp=mh|~(xv|ph);vm=ph&xv;}return s;}
unsigned char geo[N][N]; long long accepted=0,by[10]={};
void check(int pos,int xx,int yy,int matches,int* d){
 if(matches>2)return;
 if(pos==6){if(xx>=yy)return;int zero=(matches==0),two=(matches==2);for(int i=0;i<14;i++){zero+=d[i]==0;two+=d[i]==2;}if(zero!=two)abort(); extra++;
 if(ed(W[xx],W[yy],6)!=6-matches)return;
 for(int i=0;i<7;i++)if(ed(W[xx],W[P[i]],6)!=6-d[i]||ed(W[yy],W[P[i]],6)!=6-d[i+7])return;
 by[two]++;accepted++;printf("HALF:");for(int i=0;i<7;i++)printf(" %d",P[i]);printf(" %d %d\n",xx,yy);return;}
 for(int a=0;a<4;a++)for(int b=0;b<4;b++){bool ok=1;for(int z=0;z<4;z++){int s=CT[pos][z]+(a==z)+(b==z);if(s<2||s>3)ok=0;}if(!ok)continue;
 int cost=(matches+(a==b)==2);for(int i=0;i<7;i++){d[i]+=(a==W[P[i]][pos]);d[i+7]+=(b==W[P[i]][pos]);cost+=(d[i]==2)+(d[i+7]==2);if(d[i]>2||d[i+7]>2)ok=0;}int X=4*xx+a,Y=4*yy+b;if(ok&&!geo[X][Y])ok=false;for(int i=0;ok&&i<7;i++){int Z=P[i]>>(2*(5-pos));if(!geo[X][Z]||!geo[Y][Z])ok=false;}if(ok)check(pos+1,X,Y,matches+(a==b),d);for(int i=0;i<7;i++){d[i]-=(a==W[P[i]][pos]);d[i+7]-=(b==W[P[i]][pos]);}}}
void dfs(int depth,unsigned* C){cnt[depth]++;if(depth==7){tests++;int d[14]={};check(0,0,0,0,d);return;}for(int s=0;s<N/32;s++){unsigned v=C[s];while(v){int bit=__builtin_ctz(v);v&=v-1;int x=32*s+bit;if(depth==0){if(x<startAt||x>=limit)continue;bool ok=1;for(auto& p:grp){int y=0;for(int j=0;j<6;j++)y=4*y+p[W[x][j]];if(y<x){ok=0;break;}}if(!ok)continue;}
bool ok=1;for(int j=0;j<6;j++)if(CT[j][W[x][j]]>=3){ok=0;break;}if(!ok)continue;
unsigned T[N/32];memset(T,0,4*s);T[s]=v&A[x][s];int pop=__builtin_popcount(T[s]);for(int j=s+1;j<N/32;j++){T[j]=C[j]&A[x][j];pop+=__builtin_popcount(T[j]);}if(pop+1+depth<7)continue;for(int j=0;j<6;j++)CT[j][W[x][j]]++;P[depth]=x;dfs(depth+1,T);for(int j=0;j<6;j++)CT[j][W[x][j]]--;
}}}
int main(int ac,char**av){int k=atoi(av[1]);for(int i=0;i<4;i++)sig[i]=i;if(k>0)swap(sig[0],sig[1]);if(k>1)swap(sig[2],sig[3]);if(ac>2)limit=atoi(av[2]);if(ac>3)startAt=atoi(av[3]);array<int,4>s={0,1,2,3};do{bool ok=1;for(int i=0;i<4;i++)if(s[sig[i]]!=sig[s[i]])ok=0;if(ok)grp.push_back(s);}while(next_permutation(s.begin(),s.end()));
for(int i=0;i<N;i++){int x=i;for(int j=5;j>=0;j--){F[i][j]=W[i][j]=x%4;F[i][11-j]=sig[x%4];x/=4;}for(int j=0;j<12;j++)M[i][F[i][j]]|=1u<<j;}
for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){int h=0;for(int z=0;z<6;z++)h+=W[i][z]==W[j][z];bool ge=(ed(W[i],W[j],6)==6-h);geo[i][j]=geo[j][i]=ge;if(h==1&&ge)A[i][j/32]|=1u<<(j%32);}
for(int i=0;i<N;i++)geo[i][i]=1;unsigned T[N/32];fill(T,T+N/32,~0u);dfs(0,T);for(int t=0;t<=7;t++)fprintf(stderr," %lld",by[t]);printf("accepted %lld ",accepted);printf("k %d range [%d,%d) ",k,startAt,limit);for(int z=0;z<=7;z++)printf("%lld ",cnt[z]);printf(" extensions %lld wins %lld\n",extra,solutions);
}
