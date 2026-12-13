// Four exterior directions, exactly eleven distances. All lengths scaled by q.
// Integer intervals in units 2^(-16); floating sqrt is only a starting guess.
// g++ -std=c++20 -O3 verify.cpp -o verify && ./verify
#include <cstdio>
#include <cassert>
#include <array>
#include <algorithm>
#include <cmath>
#include <cstdint>
using namespace std;
#ifdef NDEBUG
#error enable assertions
#endif
using L=int64_t;
constexpr L S=L(1)<<16;
struct I{L l,r;};
I operator+(I a,I b){return I{a.l+b.l,a.r+b.r};}
I operator-(I a,I b){return I{a.l-b.r,a.r-b.l};}
I operator*(I a,I b){
 assert(a.l>=0&&b.l>=0&&a.r<3000*S&&b.r<3000*S);
 return {a.l*b.l/S,(a.r*b.r+S-1)/S};}
I mul(L x,I a){return {x*a.l,x*a.r};}
I divi(I a,L x){assert(a.l>=0);return {a.l/x,(a.r+x-1)/x};}
I rat(I a,I b){assert(a.l>=0&&b.l>0);return {a.l*S/b.r,(a.r*S+b.l-1)/b.l};}
I sq(I a){if(a.r<=0) a={-a.r,-a.l}; if(a.l<0)a={0,max(a.r,-a.l)};return a*a;}
L isr(L v){
 if(v<=0)return 0;
 assert(v<30000*S);
 v*=S; L x=L(1)<<((64-__builtin_clzll(v)+1)/2);
 while(true){L y=(x+v/x)/2;if(y>=x)break;x=y;}
 assert(x*x<=v&&(x+1)*(x+1)>v);return x;
}
I rt(I a){assert(a.r>=0);return {isr(a.l),isr(a.r)+1};}
bool hit(I a,I b){return a.r>=b.l&&b.r>=a.l;}
constexpr I one{S,S};
I clip(I a,I b){return {max(a.l,b.l),min(a.r,b.r)};}
using Box=array<I,11>;
int e[11]{},qi,xi;
L rescues=0; L ct[5]{},sur=0,vis=0,retained=0,depth=0;
struct T{int i,j;I a,b; bool dbl,ext;I l,g;};
bool avail(Box &b,I y,int k=10){
 for(int i=k;i>=0;i--){if(hit(b[i],y))return true;}return false;}
struct Scene{
 I M,D,H,f,X,p,DS;
 bool bound(Box &b){
  // Intersect the rank order, ratio and e-word constraints, then the metric enclosure.
  for(int pass=0;pass<4;pass++){
   for(int i=1;i<=10;i++){
    b[i].l=max(b[i].l,b[i-1].l);b[i].r=min(b[i].r,i==1?(1932*b[i-1].r+999)/1000:2*b[i-1].r);
    if(e[i]<i)b[i].r=min(b[i].r,b[e[i]].r+S);
    if(e[i]>0)b[i].l=max(b[i].l,b[e[i]-1].l+S);
   }
   for(int i=10;i>=1;i--){
    if(b[i].l>b[i].r)return false;
    b[i-1].l=max(b[i-1].l,b[i].l/2);b[i-1].r=min(b[i-1].r,b[i].r);
    if(e[i]<i)b[e[i]].l=max(b[e[i]].l,b[i].l-S);
    if(e[i]>0)b[e[i]-1].r=min(b[e[i]-1].r,b[i].r-S);
   }
   if(b[0].l>b[0].r)return false;
   M=b[9]; X=b[xi];X.r=min(M.r,X.r);
   if(X.l>X.r)return false;
   f=rt(sq(M)-divi(sq(X),4));H=f+one;p=mul(2,f)+one;DS=sq(M)+p;D=rt(DS);
   b[10]=clip(b[10],D);b[8].l=max(b[8].l,isr(sq(M).l-p.r));
   b[9]=clip(M,{b[10].l-S,b[10].r-S*86/100});
   for(I v:b)if(v.l>v.r)return false;
   I u=rat(rt(p),M),u2=sq(u);
   I angle=mul(8,u*(one-divi(u2,3)+divi(sq(u2),5)-divi(u2*sq(u2),7)))+rat(X,D);
   if(angle.l*7>22*S)return false;
  }
  return true;
 }
 int check(Box &b){
  if(!bound(b))return 1;
  // Number of diameter mates. Then T has r=b[i], s=b[j], |ordinate|=z.
  // l,g are the smaller and larger squared contacts with the two supports.
  int mates=min(2*(10-e[10]),xi+2);
  int cap=mates,ext=0;T t[55];int n=0;
  for(int i=1;i<=9;i++)for(int j=e[i];j<i;j++){
   I r=b[i],s=b[j],x=r-s,y=r+s;x=clip(x,{0,S});
   if(x.r<x.l||y.r<S)continue;
   y.l=max(y.l,S); I a=divi(x*y+one,2),b2=divi((sq(y)-one)*(one-sq(x)),4),z=rt(b2);
   I v=DS+sq(r)-mul(2,H*a),l=v-X*z,g=v+X*z;
   if(l.r<=0||g.l>DS.r)continue;
   if(!avail(b,rt(l),9)||!avail(b,rt(g),i==9?9:10))continue;
   bool outer=(i>=qi&&a.r>=S&&g.l<=sq(M).r);
   if(!outer&&!hit(g,DS))continue;
   I l0=rt(l),g1=rt(g);bool dbl=avail(b,mul(2,z));cap+=1+dbl;ext+=outer*(1+dbl);
   // Additional restrictions only for the six external representatives.
   if(outer){
     int lm=0,gm=9;
     while(lm<9&&!hit(l0,b[lm]))lm++;
     while(gm>=0&&!hit(g1,b[gm]))gm--;
     if(lm>=gm)outer=false;else{
      l0=clip(l0,{b[lm].l,b[gm-1].r});
      g1=clip(g1,{b[lm+1].l,b[gm].r});
      assert(r.l>=S);
      a.l=max(a.l,S+rat(sq(r)-one+X*z,mul(2,H)).l);
      if(a.l>min(a.r,r.r))outer=false;
      else {
       // Outward upper ordinate: never use the bare integer floor.
       L floor_z=isr(sq(r).r-sq(a).l); if(z.r>floor_z)rescues++; z.r=min(z.r,1+floor_z);
       if(z.r<z.l||l0.r<l0.l||g1.r<g1.l)outer=false;
      }
     }
   }
   t[n++]={i,j,a,z,dbl,outer,l0,g1};
  }
  if(cap<21||ext<6)return 2;
  // Bound the total population using angular and rank capacities
  int caps[12]{}, weight[11][11]{};
  for(int l=0;l<n;l++)weight[t[l].i][t[l].j]=1+t[l].dbl;
  for(int i=0;i<=10;i++){
   int w=0;for(int j=e[i];j<i;j++)w+=weight[i][j];
   int v=caps[i]+(i==10?mates:w);
   if(i<10&&b[i].r<H.l){
     int k=0;
     for(int j=0;j<=10;j++)if(b[j].r+b[i].r>=D.l)k++;
     if(X.r*b[i].r/S<p.l/2){k--;v=min(v,k*k-(b[i].r>=S));}
     else v=min(v,k*k-1-(b[i].r>=S));
   }
   for(int j=i-1;j>=0&&5*b[j].l>=4*D.r;j--){
    int z=0;
    for(int k=j;k<=i;k++)for(int r=e[k];r<j;r++)z+=k==10?2:weight[k][r];
    v=min(v,caps[j]+z+(i+1-j)*(i+1-j)/2);
   }
   caps[i+1]=v;
  }
  if(caps[11]<21)return 4;
  // On either flank, longest chains before (lo) and after (hi) each rank pair.
  int lo[55],hi[55];
  for(int r=0;r<n;r++){
   lo[r]=hi[r]=0;
   if(!t[r].ext)continue;
   int i=t[r].i,j=t[r].j;
   for(int u=0;u<r;u++)if(t[u].ext&&t[u].i<i&&t[u].j<j&&b[i].r>b[t[u].i].l+86*S/100){
    if((t[r].a.r<=t[u].a.l+86*S/100))continue;
    if(t[r].l.l>=t[u].l.r-86*S/100||t[r].g.l>=t[u].g.r-86*S/100)continue;
    if(!avail(b,rt(sq(t[r].a-t[u].a)+sq(t[r].b-t[u].b)),9))continue;
    lo[r]=max(lo[r],lo[u]+1);
   }
  }
  for(int r=n-1;r>=0;r--){
   if(!t[r].ext)continue;
   int i=t[r].i,j=t[r].j;
   for(int u=n-1;u>r;u--)if(t[u].ext&&t[u].i>i&&t[u].j>j&&b[t[u].i].r>b[i].l+86*S/100){
    if(t[u].a.r<=t[r].a.l+86*S/100)continue;
    if(t[u].l.l>=t[r].l.r-86*S/100||t[u].g.l>=t[r].g.r-86*S/100)continue;
    if(!avail(b,rt(sq(t[r].a-t[u].a)+sq(t[r].b-t[u].b)),9))continue;
    hi[r]=max(hi[r],hi[u]+1);
   }
  }
  // Opposite signs: an extreme-to-extreme and a middle-to-middle across the two flanks.
  bool can0=false,can1=false;
  for(int l=0;l<n;l++)if(t[l].ext) for(int k=0;k<=l;k++)if(t[k].ext&&(l!=k||t[l].dbl)){
    I x=t[l].a-t[k].a, y=t[l].b+t[k].b;
    if(!hit(sq(x)+sq(y),DS))continue;
    if(lo[l]&&hi[l]&&lo[k]&&hi[k])can1=true;
    if((lo[l]>=2&&hi[k]>=2)||(hi[l]>=2&&lo[k]>=2))can0=true;
  }
  if(!can0||!can1)return 3;
  return 0;
 }
};
void search(Box b,int dep){
 depth=max(depth,L(dep));Scene w;int ans=w.check(b);ct[ans]++;if(ans)return;
 L d=0;int j=-1;
 for(int i=0;i<=9;i++)if(b[i].r-b[i].l>d)d=b[i].r-b[i].l,j=i;
 
 if(d<=1||dep>125){sur++;if(sur<=3){for(auto u:b)printf(" [%ld,%ld]",u.l,u.r);puts("");}return;}
 L m=(b[j].r+b[j].l)/2;Box a=b;a[j].r=m;b[j].l=m;search(a,dep+1);search(b,dep+1);
}
void words(int i,int tot=0){
 if(i<11){for(int j=e[i-1];j<=min(i,9);j++){e[i]=j;words(i+1,tot+i-j);}return;}
 vis++;if(tot<11)return;retained++;
 Box b{};b[0]={0,S};b[9]={11*S,26*S};b[10]={11*S,27*S};
 for(int j=1;j<9;j++)b[j]={0,26*S};
 for(qi=0;qi<9;qi++)for(xi=0;xi<9;xi++){
  Box v=b;v[qi]=one;
  search(v,0);
 }
}
int main(){
 words(1);
 assert(vis==41990 && 81*retained+ct[0]==sur+ct[1]+ct[2]+ct[3]+ct[4]);
 printf("words %ld retained %ld maxdepth %ld open %ld\n",vis,retained,depth,sur);
 printf("splits %ld bound %ld count %ld flanks %ld prefixes %ld\n",ct[0],ct[1],ct[2],ct[3],ct[4]);
 fprintf(stderr,"outward ordinate clips considered %ld\n",rescues);assert(!sur);
}
