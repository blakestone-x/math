// Private high-M interval replay only: 3103 blob 8038f06f6e4e878d4964765bc7b2115c54cae4f7.
// Twelve labels, at least 25 sites. Requires independent review.
// Compile C++20, assertions enabled. No floating-point decision except corrected sqrt.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <bit>
using namespace std;
#ifdef NDEBUG
#error "Enable assertions"
#endif
static_assert(sizeof(long)==8&&sizeof(unsigned)==4);
using L=int64_t;
#ifndef LABELS
#define LABELS 12
#endif
constexpr int N=LABELS;
static_assert(N==12);
#ifndef LO10
#define LO10 140
#endif
#ifndef HI10
#define HI10 150
#endif
static_assert(65<=LO10&&LO10<HI10&&HI10<=335);
constexpr int POP=2*N+1, TGT=POP-4, RAD=POP-2;
constexpr int DI=N-1, UI=N-2, TI=N-3, SP=N-4;
constexpr L S=65536, MLO=LO10*S/10, MEND=(HI10*S+9)/10, MHI2=67, MHI=MHI2*S/2;

constexpr int DM=1<<DI, NT=DM-1, LOW=(1<<UI)-1;
constexpr int C3=NT&~1,C4=LOW&~1,C5=LOW,C6=NT&~3,C7=(1<<TI)-1;
constexpr L den86=86*S/100;
L dn(L a,L b){assert(b>0); return a>=0?a/b:-((-a+b-1)/b);}
L up(L a,L b){return -dn(-a,b);}
L root(L a){
  if(a<=0)return 0;
  const L v=a*S; L k=L(sqrt(double(v)));
  while(k*k>v)--k;
  while((k+1)*(k+1)<=v)++k;
  return k;
}
L mullo(L u,L v){assert(u>=0&&v>=0);return (u*v)/S;}
L mulhi(L u,L v){assert(u>=0&&v>=0);return (u*v+S-1)/S;}
struct Iv{
  L lo,hi;
  bool empty()const{return lo>hi;}
  bool hit(Iv o)const{return lo<=o.hi&&hi>=o.lo;}
  void clip(Iv o){lo=max(lo,o.lo); hi=min(hi,o.hi);}
  Iv operator+(Iv o)const{return {lo+o.lo,hi+o.hi};}
  Iv operator-(Iv o)const{return {lo-o.hi,hi-o.lo};}
  Iv operator*(Iv o)const{return {mullo(lo,o.lo),mulhi(hi,o.hi)};}
  Iv times(L k)const{assert(k>=0);return {k*lo,k*hi};}
  Iv over(L k)const{return {dn(lo,k),up(hi,k)};}
  Iv sq()const{
    if(hi<=0)return {mullo(-hi,-hi),mulhi(-lo,-lo)};
    if(lo>=0)return {mullo(lo,lo),mulhi(hi,hi)};
    L z=max(hi,-lo);return {0,mulhi(z,z)};
  }
  Iv rt()const{assert(hi>=0);return {root(lo),root(hi)+1};}
};
constexpr Iv one{S,S};
using Box=array<Iv,N>;
array<int,N> e;
int qi,xi;
struct Slot{int i,j;Iv a,z;int l,g;bool dbl;};
struct Branch{
 int key,sign,i,j;Iv a,z;int lm,rm;bool dbl;
 bool attached()const{return i==DI||lm==DM||rm==DM;}
};
using Mask=unsigned;
constexpr int maxslots=N*(N-1);
int lowbit(int m){assert(m>0);return countr_zero(unsigned(m));}
int hibit(int m){assert(m>0);return 31-countl_zero(unsigned(m));}
struct Chart{
  Box bs;
  Iv M,D,X,H,p,DS;
  Branch site[maxslots];
  int ns;
  uint16_t A[maxslots][maxslots];
  int alive[maxslots],na;
  int masks(Iv sq,int cap=DI) const{
     int m=0;for(int i=0;i<=cap;i++)if(sq.hit(bs[i]))m|=1<<i;return m;
  }
  int tighten(Slot &t)const{
    Iv w=bs[t.i]+DS;
    for(int outer=0;outer<2;outer++){
      int lm=0,gm=0;Iv aa{(MHI+S),0},zz{(MHI+S),0};
      for(int cx=t.l;cx;cx&=cx-1){
        int x=lowbit(cx);
        for(int cy=t.g&(-(1<<x));cy;cy&=cy-1){
          int y=lowbit(cy);
          Iv v=w-(bs[x]+bs[y]).over(2), d=x==y?Iv{0,0}:bs[y]-bs[x];
          Iv a=t.a,z=t.z;
          a.clip({dn(v.lo*S,2*H.hi),up(v.hi*S,2*H.lo)});
          if(a.empty())continue;
          z.clip({dn(d.lo*S,2*X.hi),up(d.hi*S,2*X.lo)});
          if(z.empty())continue;
          Iv a2=a.sq(),z2=z.sq();
          if(!(a2+z2).hit(bs[t.i])||!((a-one).sq()+z2).hit(bs[t.j]))continue;
          a.clip((bs[t.i]-z2).rt());
          z.clip((bs[t.i]-a2).rt());
          if(a.empty()||z.empty())continue;
          lm|=1<<x;gm|=1<<y;
          aa.lo=min(aa.lo,a.lo);aa.hi=max(aa.hi,a.hi);
          zz.lo=min(zz.lo,z.lo);zz.hi=max(zz.hi,z.hi);
        }
      }
      if(!lm||!gm)return 0;
      t.a=aa;t.z=zz;t.l=lm;t.g=gm;
    }
    if(t.dbl&&!masks(t.z.times(2).sq(),t.i==DI?xi:DI))t.dbl=false;
    return 1+int(t.dbl);
  }
  // True clique necessities, no assumption of mirror-symmetric geometry.
  bool graph(){
    for(int i=0;i<ns;i++){
      alive[i]=i;A[i][i]=0;
      for(int j=0;j<i;j++){
        const auto &r=site[i],&s=site[j];
        Iv dz=r.sign==s.sign?r.z-s.z:r.z+s.z;
        int cap=r.i==DI&&s.i==DI?xi:(r.attached()&&s.attached()?UI:DI);
        A[i][j]=A[j][i]=(r.key==s.key&&(!r.dbl||!s.dbl))?0:masks((r.a-s.a).sq()+dz.sq(),cap);
      }
    }
    na=ns;
    while(true){
      int n=0,tmp[maxslots];
      for(int k=0;k<na;k++){
        int i=alive[k],cnt=0;
        for(int j=0;j<na;j++)cnt+=(A[i][alive[j]]!=0);
        if(cnt>=(TGT-1))tmp[n++]=i;
      }
      if(n<TGT)return false;
      if(n==na)break;
      na=n;copy(tmp,tmp+n,alive);
    }
    int color[maxslots];
    for(int k=0;k<na;k++){
      int i=alive[k],b=0;
      for(int j=0;j<k;j++)if(A[i][alive[j]])b|=color[j];
      const int t=(b+1)&~b;
      if(t>=1<<(TGT-1))return true;
      color[k]=t;
    }
    return false;
  }
  // Necessary path witness in a *different* component than the selected fan.
  // A cut-out path vertex sees the three diameter-fan vertices non-diametrally.
  L pScale()const{return p.lo;}
  bool externalPath(){
    int pool[maxslots], n=0;
    for(int k=0;k<na;k++){
      int v=alive[k];const auto &Q=site[v];
      if(Q.i==DI || !(Q.lm&NT) || !(Q.rm&NT))continue;
      if((H*Q.z).hi*2<(Q.a*X).lo)continue;
      pool[n++]=v;
    }
    if(n<8)return false;
    bool B[maxslots][maxslots]{};
    for(int i=0;i<n;i++)for(int j=0;j<i;j++){
      const int u=pool[i], v=pool[j];
      const auto &Q=site[u], &R=site[v];
      if(Q.sign==R.sign || !(A[u][v]&DM))continue;
      Iv Z=Q.z+R.z;
      Iv ab=Q.a-R.a;
      L abslo=ab.lo>0?ab.lo:ab.hi<0?-ab.hi:0;
      if((Q.a*R.z+R.a*Q.z).lo>(H*Z).hi-(X*Iv{abslo,abslo}).over(2).lo)continue;
      B[i][j]=B[j][i]=true;
    }
    int p[8]={},fuel=2500;
    static constexpr unsigned sep[8]={0,DM,511,2046,1022,1023,2044,511};
    const L base=D.lo*pScale()/(D.hi+M.hi);
    auto cmp=[](int lo,int hi){return lo&&hi&&lowbit(lo)<hibit(hi);};
    auto dfs=[&](auto &&self,int k)->bool{
      if(k==8){
        int avail=0;
        for(int m=0;m<na;m++){
          int v=alive[m];bool ok=true;
          for(int j=0;j<8;j++)if(!A[v][pool[p[j]]]){ok=false;break;}
          if(ok && ++avail>=TGT-8)return true;
        }
        return false;
      }
      for(int i=0;i<n;i++){
        if(k && !B[p[k-1]][i])continue;
        bool ok=true;
        int subset[8]={};
        for(int j=0;j<k;j++){
          subset[j]=A[pool[p[j]]][pool[i]]&sep[k-j];
          if(!subset[j]){ok=false;break;}
        }
        if(!ok)continue;
        for(int j=0;j+2<k&&ok;j++){
          const int earlier=A[pool[p[j]]][pool[p[k-2]]]&sep[k-j-2];
          const bool even=((k-j)%2==0);
          if(even?!cmp(earlier,subset[j]):!cmp(subset[j],earlier))ok=false;
          if(even?!cmp(subset[j+2],subset[j]):!cmp(subset[j],subset[j+2]))ok=false;
        }
        if(!ok)continue;
        if(k>=3){
          const int a=A[pool[p[k-3]]][pool[p[k-1]]]&sep[2], b=subset[k-2];
          if(!a||mulhi(bs[hibit(a)].hi,bs[hibit(b)].hi)<mullo(base,base))continue;
        }
        if(--fuel<0)return true; // inconclusive never rejects
        p[k]=i;
        if(self(self,k+1))return true;
      }
      return false;
    };
    return dfs(dfs,0);
  }
  int check(Box &b){
    if(xi>=UI)return 3;
    for(int pass=0;pass<4;pass++){
      for(int i=1;i<=DI;i++){
        auto &l=b[i-1],&u=b[i];
        u.lo=max(u.lo,l.lo);
        u.hi=min(u.hi,i==1?up(1932*l.hi,1000):2*l.hi);
        if(e[i]<i)u.hi=min(u.hi,b[e[i]].hi+S);
        if(e[i])u.lo=max(u.lo,b[e[i]-1].lo+S);
      }
      for(int i=DI;i>0;i--){
        auto &l=b[i-1],&u=b[i];
        if(u.empty())return 1;
        l.lo=max(l.lo,u.lo/2);l.hi=min(l.hi,u.hi);
        if(e[i]<i)b[e[i]].lo=max(b[e[i]].lo,u.lo-S);
        if(e[i])b[e[i]-1].hi=min(b[e[i]-1].hi,u.hi-S);
      }
      if(b[0].empty())return 1;
      M=b[UI];X=b[xi];X.hi=min(X.hi,M.hi);
      if(X.empty())return 1;
      Iv f=(M.sq()-X.sq().over(4)).rt();
      f.lo=max(f.lo,dn(866*M.lo,1000));
      H=f+one;p=f.times(2)+one;
      DS=M.sq()+p;D=DS.rt();
      b[DI].clip(D);b[TI].lo=max(b[TI].lo,root(M.sq().lo-p.hi));
      b[UI].clip({b[DI].lo-S,b[DI].hi-den86});
      if(b[TI].empty()||b[UI].empty()||b[DI].empty())return 1;
      for(int i=1;i<=DI;i++){
        Iv v=b[i-1].sq(),m=b[0].sq(),g=b[i].sq();
        L uv=max(up(37321*v.hi,10000),4*v.hi-m.lo);
        b[i].hi=min(b[i].hi,1+root(uv));
        L lv=min(dn(10000*g.lo,37321),dn(g.lo+m.lo,4));
        b[i-1].lo=max(b[i-1].lo,root(lv));
        if(b[i].empty()||b[i-1].empty())return 1;
      }
    }
    for(int i=1;i<=DI;i++)b[i].lo=max(b[i].lo,b[i-1].lo);
    for(int i=UI;i>=0;i--)b[i].hi=min(b[i].hi,b[i+1].hi);
    for(int i=0;i<=DI;i++){
      if(b[i].empty()||(i&&b[i-1].lo>=b[i].hi))return 1;
      bs[i]=b[i].sq();
    }

    M=b[UI];X=b[xi];D=b[DI];DS.clip(bs[DI]);
    if(X.lo+D.lo>=2*M.hi)return 3;
    if(500*D.lo>=539*M.hi)return 3;
    const L rho2=max(dn(den86*S,M.hi+den86),dn(p.lo*S,mulhi(D.hi,D.hi+M.hi)));
    const L r=root(rho2), cubic=mullo(r,rho2);
    const L tau=r+cubic/24, jump=2828*(r+cubic/12)/1000;
    if(6*tau+2*jump+dn(X.lo*S,D.hi)>up(22*S,7))return 3;
    if(X.lo<=0)return 0; // refine instead of division by zero
    Slot t[maxslots/2];int nt=0,weight[N][N]={},sum=0;
    
    const int mates=min(2*(DI-e[DI]),xi+2);
    for(int i=1;i<=DI;i++)for(int j=e[i];j<i&&j<=UI;j++){
      if(i==DI&&j==UI)continue;
      Iv r=b[i],s=b[j],delta=r-s,y=r+s;
      delta.clip({0,S});y.lo=max(y.lo,S);if(delta.empty()||y.empty())continue;
      Iv a=(delta*y+one).over(2);a.clip({0,r.hi});if(a.empty())continue;
      Iv z=((y.sq()-one)*(one-delta.sq())).over(4).rt();
      z.clip({0,s.hi});if(i==DI)z.clip({0,up(X.hi,2)});if(z.empty())continue;
      Iv v=DS+bs[i]-(H*a).times(2),l=v-X*z,g=v+X*z;
      if(l.hi<=0||g.lo>DS.hi)continue;
      
      int lm=masks(l,i==DI?xi:DI),gm=masks(g,i==DI?xi:DI);
      if(!lm||!gm)continue;
      bool dbl=masks(z.times(2).sq(),i==DI?xi:DI)!=0;
      Slot w={i,j,a,z,lm,gm,dbl};
      int nd=tighten(w);if(!nd)continue;
      t[nt++]=w;weight[i][j]=nd;sum+=nd;
    }
    if(sum<TGT)return 2;
    int caps[N+1]={};
    weight[DI][UI]=2;
    for(int i=0;i<=DI;i++){
      int v=0;for(int j=e[i];j<i;j++)v+=weight[i][j];
      if(i==DI)v=min(v,mates);
      v+=caps[i];
      if(i<DI&&b[i].hi<H.lo){
        int k=0;for(auto &u:b)k+=u.hi+b[i].hi>=D.lo;
        bool nod=2*X.hi*b[i].hi<p.lo*S;
        if(nod)--k;
        v=min(v,k*k-int(!nod)-int(b[i].hi>=S));
      }
      for(int j=i-1;j>=0&&5*b[j].lo>=4*D.hi;j--){
        int c=0;for(int k=j;k<=i;k++)for(int h=e[k];h<j;h++)c+=weight[k][h];
        v=min(v,caps[j]+c+(i+1-j)*(i+1-j)/2);
      }
      caps[i+1]=v;
    }
    if(caps[N]<RAD)return 4;
    ns=0;
    for(int k=0;k<nt;k++){
      const auto &v=t[k];
      for(int sgn:{-1,1})site[ns++]={N*v.i+v.j,sgn,v.i,v.j,v.a,v.z,
                  sgn<0?v.g:v.l,sgn<0?v.l:v.g,v.dbl};
    }
    if(!graph())return 2;
    if(!externalPath())return 3;
    return 0;
  }
};
Chart chart;
L stat[5]={},maxdepth=0,words=0,kept=0,roots=0,ran=0,open=0,first=0,last=2000000;
void search(Box b,L dep){
  maxdepth=max(dep,maxdepth);int c=chart.check(b);stat[c]++;
  if(c)return;
  int idx=-1;L best=-1;
  for(int i=0;i<DI;i++){
    L width=b[i].hi-b[i].lo,score=width*(i==UI?3:i==xi?2:1);
    if(width>1&&score>best){idx=i;best=score;}
  }
  if(idx<0||dep>=100){
    if(!open){
      fprintf(stderr,"Open root %ld, displacement rank %d, span %d\n",roots-1,qi,xi);
      for(int i=0;i<=DI;i++)fprintf(stderr,"%d %d %ld %ld\n",i,e[i],b[i].lo,b[i].hi);
    }
    open++;return;
  }
  L z=(b[idx].lo+b[idx].hi)/2;Box child=b;
  child[idx].hi=z;search(child,dep+1);b[idx].lo=z;search(b,dep+1);
}
bool pre(L R,Box &out){
  const L K=1024000;
  L a[N]={K},c[N]={};
  c[TI]=R-119*(K/100);c[UI]=R;c[DI]=R+86*(K/100);
  for(int i=1;i<=DI;i++){
    a[i]=i==1?1932*a[0]/1000:2*a[i-1];
    if(e[i]<i)a[i]=min(a[i],a[e[i]]+K);
  }
  for(int i=DI;i>0;i--){
    c[i-1]=max(c[i-1],c[i]/2);
    if(e[i]<i)c[e[i]]=max(c[e[i]],c[i]-K);
  }
  for(int i=1;i<=DI;i++)c[i]=max(c[i],c[i-1]);
  int caps[N+1]={},t=e[DI];
  for(int i=0;i<=DI;i++){
    if(c[i]>a[i])return false;
    int v=caps[i]+2*((t<=i&&i<DI?t:i)-e[i]);
    for(int j=0;j<i;j++)if(5*c[j]>=4*(R+K)){
      int crossing=0;
      for(int k=j;k<=i;k++)crossing+=max(0,(t<=k&&k<DI?min(t,j):j)-e[k]);
      v=min(v,caps[j]+2*crossing+(i+1-j)*(i+1-j)/2);
    }
    if(20*a[i]<17*R){
      int h=0;for(L w:a)h+=w+a[i]>=R+86*(K/100);
      v=min(v,h*h-2);
    }
    caps[i+1]=v;
    out[i]={dn(S*c[i],K),min((MHI+S),up(S*a[i],K))};
  }
  return caps[N]>=RAD;
}
void enumerate(int i,int sum){
  if(i<=DI){
    for(int v=e[i-1];v<=min(i,UI);v++){
      e[i]=v;enumerate(i+1,sum+i-v);
    }
    return;
  }
  ++words;if(sum<N)return;
  Box b;
  assert(!pre(MHI2*512000,b));if(!pre(LO10*102400L,b))return;++kept;
  b[0].hi=min(S,b[0].hi);
  b[UI].clip({MLO,MEND}); b[DI].clip({MLO,MEND+S});
  printf("w %ld %ld %ld",kept,words,roots);
  for(int x:e)printf(" %d",x);
  puts("");
  for(qi=0;qi<=TI;qi++)if(b[qi].lo<=S&&b[qi].hi>=S)
    for(xi=0;xi<=UI;xi++){
      L k=roots++;
      if(k<first||k>=last)continue;
      L before[5], prevOpen=open;
      copy(stat,stat+5,before);
      ++ran;Box v=b;v[qi]=one;search(v,0);
      printf("r %ld %d %d %ld",k,qi,xi,open-prevOpen);
      for(int t=0;t<5;t++)printf(" %ld",stat[t]-before[t]);
      puts("");
    }
}
int main(int argc,char**argv){
  if(argc!=1&&argc!=3)return 2;
  if(argc==3){first=atol(argv[1]);last=atol(argv[2]);}
  if(first<0||last<=first||last>2000000)return 2;
  enumerate(1,0);
  printf("tenth-band %d %d range %ld %ld words %ld kept %ld roots %ld examined %ld depth %ld open %ld splits %ld algebra %ld population %ld path %ld prefix %ld\n",
    LO10,HI10,first,last,words,kept,roots,ran,maxdepth,open,stat[0]-open,stat[1],stat[2],stat[3],stat[4]);
  fflush(stdout);
  assert(words==149226);
  assert(first<roots&&ran==min(roots,last)-first&&ran>0);
  assert(ran+stat[0]==stat[1]+stat[2]+stat[3]+stat[4]+2*open);
  assert(!open);
}
