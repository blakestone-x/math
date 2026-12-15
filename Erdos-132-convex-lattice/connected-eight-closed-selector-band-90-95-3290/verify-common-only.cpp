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
static_assert(65<=LO10&&LO10<HI10&&HI10<=190);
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
  Mask tri[TI][TI],quad[TI][TI][TI],good;
  Mask near,plain,far,raw,high;
  bool nearKey[N*N];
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
  // A pin has no original rank UI or DI to any site, including each anchor.
  bool pins(int need)const{
    int chosen[maxslots], c=0;
    for(int j=0;j<na;j++){
      int u=alive[j];
      const auto &v=site[u];
      if(v.i>=UI||v.j>=UI||!(v.lm&LOW)||!(v.rm&LOW))continue;
      int cnt=0;
      for(int k=0;k<na;k++)cnt+=bool(A[u][alive[k]]&LOW);
      if(cnt>=TGT-1)chosen[c++]=u;
    }
    if(c<need)return false;
    if(need==1)return true;
    // A proper coloring of the low-only candidate graph upper bounds its clique number.
    int color[maxslots];
    for(int i=0;i<c;i++){
      int used=0;
      for(int j=0;j<i;j++)if(A[chosen[i]][chosen[j]]&LOW)used|=color[j];
      int t=(used+1)&~used;
      if(t>=(1<<(need-1)))return true;
      color[i]=t;
    }
    return false;
  }
  // Branch offsets 2,3,4,5,6,-2,-3. T_i = P_{j+i}. The pivot j<=3.
  static constexpr int off[7]={2,3,4,5,6,-2,-3};
  static constexpr int sign[7]={1,-1,1,-1,1,-1,1};
  static constexpr int ord[7]={0,2,1,1,2,0,2};
  int cap[8], nslt[7], slot[7][maxslots],picked[7],row[8][8];
  // Full actual retained eight-path turn-sum necessity (3190).
  L sumAngle[N], sumGamma;
  void prepareTurnSum(const Box &b,L gamma){
    sumGamma=gamma;
    for(int j=0;j<N;j++){
      L z=min(S/2,max(L(0),dn(S*b[j].lo,2*D.hi)));
      sumAngle[j]=2*z+z*z*z/(3*S*S);
    }
  }
  bool spans(int i,int a,int b,L accumulated,int common)const{
    if(sumGamma+accumulated>up(22*S,7))return false;
    if(qi==0&&common+7-i<2)return false;
    if(i==7)return true;
    for(int m=row[i-1][i+1];m;m&=m-1){
      int c=lowbit(m);
      if(i>=2&&!(tri[b][c]&row[i-2][i+1]))continue;
      if(i>=3&&!(quad[a][b][c]&row[i-3][i+1]))continue;
      if(spans(i+1,b,c,accumulated+sumAngle[c],common+(c==xi)))return true;
    }
    return false;
  }
  bool furtherSelections(const int *path,int selected)const{
    // In the small-minimum failure subbranch at least five original distinct
    // pivots are selected, even though the radial frame uses only one Y.
    const L Lq=max(den86,D.lo-M.hi);
    const L Hq=up(1155*min(S,D.hi-M.lo),1000);
    if(Lq>Hq)return false;
    const int broad=qi>0?(masks(Iv{Lq,Hq}.sq(),UI-1)&~1):1;
    if(!broad)return false;
    int qlabels[7]{};
    for(int j=1;j<=6;j++)if(j!=selected){
      if(qi==0){if(row[j-1][j+1]&(1<<xi))qlabels[j]=1;continue;}
      for(int m=row[j-1][j+1];m;m&=m-1){
        const int c=lowbit(m);
        const Iv V=bs[c].over(4), a=DS-V, b=bs[UI]-V;
        if(a.hi<0||b.hi<0)continue;
        const Iv den=a.rt()+b.rt();
        Iv q{Lq,Hq};
        if(den.lo>0)q.clip({dn(p.lo*S,den.hi),up(p.hi*S,den.lo)});
        if(q.empty())continue;
        int mask=broad&masks(q.sq(),UI-1);
        if(c<xi)mask&=(1<<qi)-1;
        else if(c==xi)mask&=1<<qi;
        else mask&=~((2<<qi)-1);
        qlabels[j]|=mask;
      }
    }
    int opts[7][maxslots], nopts[7]{}, owner[maxslots]{};
    for(int k=0;k<na;k++){
      const int u=alive[k];
      const auto &v=site[u];
      if(v.i==DI||!(v.lm&NT)||!(v.rm&NT))continue;
      bool occupied=false;
      for(int j=0;j<8;j++)if(path[j]>=0&&picked[path[j]]==u){occupied=true;break;}
      if(occupied)continue;
      auto dist=[&](int c){
        if(c==-1)return v.lm;
        if(c==-2)return 1<<v.i;
        if(c==-3)return v.rm;
        return int(A[u][picked[c]]);
      };
      for(int j=1;j<=6;j++)if(j!=selected &&
         (dist(path[j-1])&(1<<UI)) && (dist(path[j+1])&(1<<UI)) &&
         (dist(path[j])&qlabels[j])){
        bool low=true;
        for(int t=0;t<8;t++)if(t!=j-1&&t!=j+1&&!(dist(path[t])&LOW)){low=false;break;}
        if(low)opts[j][nopts[j]++]=u;
      }
    }
    auto augment=[&](auto &&aug,int j,bool *seen)->bool{
      for(int k=0;k<nopts[j];k++){
        int u=opts[j][k];if(seen[u])continue;seen[u]=true;
        if(!owner[u]||aug(aug,owner[u],seen)){owner[u]=j;return true;}
      }
      return false;
    };
    int count=0;
    for(int j=1;j<=6;j++)if(j!=selected){
      bool seen[maxslots]{};
      if(augment(augment,j,seen)&&++count==(qi>0?4:1))return true;
    }
    return false;
  }
  bool sequence(int shape){
    static constexpr int seq[3][8]={{-1,-2,-3,0,1,2,3,4},{5,-1,-2,-3,0,1,2,3},{6,5,-1,-2,-3,0,1,2}};
    const int *path=seq[shape-1];
    for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){
      int a=path[i],h=path[j],d=j-i,m=cap[d];
      if(a<0&&h<0)m&=d==1?DM:1<<xi;
      else if(a<0||h<0){
        int z=min(a,h);const auto &t=site[picked[max(a,h)]];
        m&=z==-1?t.lm:z==-2?1<<t.i:t.rm;
      }else m&=A[picked[a]][picked[h]];
      if(!m)return false;
      row[i][j]=row[j][i]=m;
    }
    for(int it=0;it<2;it++)for(int i=0;i<8;i++)for(int dir:{-1,1})
      for(int t=i+dir;t>=0&&t<8;t+=dir){
        int u=t+2*dir;if(u<0||u>=8)break;
        int x=abs(t-i)%2?u:t, y=t+u-x;
        int l=row[i][x],g=row[i][y];
        g&=-2*(l&-l);if(!g)return false;
        l&=(1<<hibit(g))-1;if(!l)return false;
        row[i][x]=row[x][i]=l;row[i][y]=row[y][i]=g;
      }
    if(!furtherSelections(path,shape))return false;
    return spans(1,0,0,0,0);
  }
  // Cheap necessary restrictions for partial paths. A subsequent full
  // test still enforces one common six-span sequence.
  static bool gt(int m,int n){return m&&n&&m>=2*(n&-n);}
  int startMask(const Branch &p,const Branch &q)const{
    int hset=0;
    for(int m=q.rm&good;m;m&=m-1){
      int h=lowbit(m);
      if((tri[p.i][h]>>q.i&1)&&(quad[xi][p.i][h]&q.lm&NT&(-(2<<xi))))hset|=1<<h;
    }
    return hset;
  }
  int thirdMask(const Branch &p,const Branch &r,int hset,int i)const{
    if(!gt(p.lm&NT,r.lm&NT))return 0;
    int tset=0;
    for(int m=A[picked[0]][i]&good;m;m&=m-1){
      int t=lowbit(m);
      for(int n=hset;n;n&=n-1){
        int h=lowbit(n);
        if((tri[h][t]&r.rm)&&(quad[p.i][h][t]>>r.i&1)){tset|=1<<t;break;}
      }
    }
    return tset;
  }
  int fourthMask(const Branch &q,const Branch &v,int tset,int i)const{
    if(!gt(v.lm&NT,q.lm&NT&(-(2<<xi)))||!gt(v.rm&NT,q.rm&good))return 0;
    int kset=0;
    for(int m=A[picked[1]][i]&good;m;m&=m-1){
      int k=lowbit(m);
      for(int n=tset;n;n&=n-1){
        int t=lowbit(n);
        if(tri[t][k]&A[picked[0]][i]){kset|=1<<k;break;}
      }
    }
    return kset;
  }
  bool endpoint(int i,int kset)const{
    for(int m=A[picked[2]][i]&good;m;m&=m-1){
      int t=lowbit(m);
      for(int n=kset;n;n&=n-1)if(tri[lowbit(n)][t]&A[picked[1]][i])return true;
    }
    return false;
  }
  bool assign(int j,int depth,int prev=0){
    static constexpr int pattern[3][5]={{0,1,2,3,4},{0,1,2,3,5},{0,1,2,5,6}};
    const int *order=pattern[j-1];
    if(depth==5)return sequence(j);
    int t=order[depth];
    for(int n=0;n<nslt[t];n++){
      int u=slot[t][n];bool ok=true;
      for(int k=depth-1;k>=0;k--){
        int w=order[k],v=picked[w];
        if(!(A[u][v]&cap[abs(off[t]-off[w])])){ok=false;break;}
        if(sign[t]==sign[w]&&(ord[t]-ord[w])*(site[u].i-site[v].i)<=0){ok=false;break;}
      }
      if(!ok)continue;
      const auto &r=site[u];
      int next=0;
      if(t==1){next=startMask(site[picked[0]],r);if(!next)continue;}
      if(t==2){next=thirdMask(site[picked[0]],r,prev,u);if(!next)continue;}
      if(t==3){next=fourthMask(site[picked[1]],r,prev,u);if(!next)continue;}
      if(t==4&&!endpoint(u,prev))continue;
      if(t==5){
        int a=site[picked[0]].i;
        if(!(tri[r.i][xi]&r.rm)||!(quad[r.i][xi][a]&A[picked[0]][u]))continue;
      }
      if(t==6&&!startMask(site[picked[5]],Branch{0,0,r.i,r.j,r.a,r.z,r.rm,r.lm,false}))continue;
      picked[t]=u;
      if(depth==2||depth==4){
        // At least TGT-(depth+1) common neighbors outside this tuple.
        int need=(TGT-1)-depth;
        // Original actives are the eight path vertices plus u suppressed leaves.
        // At depth four, at least n-9-u further sites have NO diameter mate.
        // Always u<=6 from the original unit surplus; if qi>0, i>=5 gives u<=1.
        int isolateNeed=depth==4?(qi>0?15:10):0;
        for(int k=0;k<na&&(need>0||isolateNeed>0);k++){
          int h=alive[k];bool joint=true;
          bool iso=isolateNeed>0&&site[h].i!=DI&&(site[h].lm&NT)&&(site[h].rm&NT);
          for(int a=0;a<=depth;a++){
            const int mask=A[h][picked[order[a]]];
            if(!mask){joint=false;break;}
            if(!(mask&NT))iso=false;
          }
          if(joint){--need;if(iso)--isolateNeed;}
        }
        if(need>0||isolateNeed>0)continue;
      }
      if(assign(j,depth+1,next))return true;
    }
    return false;
  }
  bool path(){
    cap[0]=0;cap[1]=DM;cap[2]=int(good);cap[3]=C3;cap[4]=C4;
    cap[5]=C5;cap[6]=C6;cap[7]=C7;
    const int pool=raw|plain;
    for(int t=0;t<7;t++){
      nslt[t]=0;
      int m=abs(off[t]),lc=cap[abs(off[t]+1)],rc=cap[abs(off[t]-1)];
      for(int h=0;h<na;h++){
        int i=alive[h];const auto &v=site[i];int b=1<<v.i;
        if(v.sign!=sign[t]||!(cap[m]&b)||!(v.lm&lc)||!(v.rm&rc))continue;
        if(m==2){
          if(!nearKey[v.key])continue;
          if(t==0&&(!(near&b)||!(plain&high&Mask(-2*b))||!(tri[xi][v.i]&v.lm)))continue;
        }else if(v.i<=qi)continue;
        if(m==3&&(!(far&b)||!(pool&(b-1))))continue;
        if(off[t]==3&&!(v.lm&NT&(-(2<<xi))))continue;
        if(off[t]==-3&&!(v.rm&NT&(-(2<<xi))))continue;
        if(m==4&&!(high&plain&b))continue;
        slot[t][nslt[t]++]=i;
      }
    }
    if(!(nslt[0]&&nslt[1]&&nslt[2]))return false;
    // At least five of six selected in qi>0 branch; choose one of the
    // two central genuine pivots and reverse to shape 3.
    if(qi==0&&popcount(far)>=2&&nslt[3]){
      if(nslt[4]&&assign(1,0))return true;
      if(nslt[5]&&assign(2,0))return true;
    }
    return nslt[5]&&nslt[6]&&assign(3,0);
  }
  int check(Box &b){
    // 3226 and 3228 exclude the entire nonminimum-selector branch
    // of the original connected retained-eight failure at n=25/26.
    // Keep the canonical root enumeration; certify qi>0 at the root.
    if(qi>0)return 3;

    // In a connected retained-P8 failure at n=25/26, published higher bands
    // give every q>1/13; 2946 gives q=m or q>=sqrt(2)m.
    // qi>0 then forces m<sigma, hence at least five pins by 2956.
    if(qi>0){
      b[0].hi=min(b[0].hi,L(46341));
      if(b[0].empty())return 1;
    }
    if(xi<=qi||xi>SP)return 3;
    for(int pass=0;pass<4;pass++){
      b[DI].hi=min(b[DI].hi,up(1143*b[UI].hi,1000));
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
    M=b[UI];X=b[xi];D=b[DI];DS.clip(bs[DI]);assert(X.lo>=S);
    const L rho2=max(dn(den86*S,M.hi+den86),dn(p.lo*S,mulhi(D.hi,D.hi+M.hi)));
    const L sz=root(rho2),tau=sz+mullo(sz,rho2)/24,tau2=mullo(tau,tau);
    const L gamma=2828*(sz+mullo(sz,rho2)/12)/1000,th=up(22*S,7)-gamma-4*tau;
    if(th<2*tau)return 3;
    const L C=up(th+root(mulhi(th,th)-4*tau2)+1,2), cmax=min(C,up(22*S,21));
    if(cmax<=0)return 3;
    const L cmin=tau2*S/cmax;
    auto slo=[](L t){return t-up(mulhi(t,mulhi(t,t)),24);};
    auto shi=[](L t){return t-mullo(t,mullo(t,t))/24+
      up(mulhi(mulhi(t,t),mulhi(t,mulhi(t,t))),1920);};
    const L zmin=mullo(slo(cmin),D.lo),zmax=mulhi(shi(cmax),D.hi);
    if(X.lo>=zmax||X.hi<zmin)return 3;
    const L B=D.lo*p.lo/(D.hi+M.hi);
    L ztop=0;
    for(int i=0;i<=SP;i++)if(b[i].lo<zmax)ztop=max(ztop,min(zmax,b[i].hi));
    if(ztop<=0)return 3;
    const L cos1=max(L(0),S-up(mulhi(cmax,cmax),8)), cos2=max(S/2,S-up(mulhi(C,C),2));
    const L two=max(zmin,B*S/X.hi),four=2*B*cos2/ztop;
    if(two>=zmax)return 3;
    auto starts=[&](const Slot &v){
      Iv r=b[v.i];r.clip({max(two,den86),zmax});if(r.empty())return false;
      Iv sv={mullo(r.lo,r.lo)+S-up(r.lo*(r.lo+min(X.hi,D.lo)),D.lo),
             mulhi(r.hi,r.hi)+S-mullo(cos1,r.hi*(r.hi+X.lo)/D.hi)};
      if(!sv.hit(bs[v.j]))return false;
      Iv lt={DS.lo-2*mulhi(X.hi,r.hi),DS.hi-2*mullo(X.lo,mullo(cos2,r.lo))};
      return (v.l&masks(lt,UI))!=0;
    };
    Slot t[maxslots/2];int nt=0,weight[N][N]={},sum=0;
    near=plain=far=high=0;fill(begin(nearKey),end(nearKey),false);
    const int mates=min(2*(DI-e[DI]),xi+2),top=NT&(-(2<<xi));
    for(int i=1;i<=DI;i++)for(int j=e[i];j<i&&j<UI;j++){
      Iv r=b[i],s=b[j],delta=r-s,y=r+s;
      delta.clip({0,S});y.lo=max(y.lo,S);if(delta.empty()||y.empty())continue;
      Iv a=(delta*y+one).over(2);a.clip({0,r.hi});if(a.empty())continue;
      Iv z=((y.sq()-one)*(one-delta.sq())).over(4).rt();
      z.clip({0,s.hi});if(i==DI)z.clip({0,up(X.hi,2)});if(z.empty())continue;
      Iv v=DS+bs[i]-(H*a).times(2),l=v-X*z,g=v+X*z;
      if(l.hi<=0||g.lo>DS.hi)continue;
      if(i!=DI&&!(i>=qi&&a.hi>=S&&g.lo<=bs[UI].hi)&&!g.hit(DS))continue;
      int lm=masks(l,i==DI?xi:UI),gm=masks(g,i==DI?xi:DI);
      if(!lm||!gm)continue;
      bool dbl=masks(z.times(2).sq(),i==DI?xi:DI)!=0;
      Slot w={i,j,a,z,lm,gm,dbl};
      int nd=tighten(w);if(!nd)continue;
      t[nt++]=w;weight[i][j]=nd;sum+=nd;
      if(i==DI)continue;
      if(i<=SP&&(w.g&DM)&&b[i].lo<zmax&&starts(w)){
        nearKey[i*N+j]=true;near|=1u<<i;
      }
      if(i>qi&&(w.g&NT)&&(w.l&NT)){
        plain|=1u<<i;
        if(w.g&top)far|=1u<<i;
      }
    }
    if(sum<TGT||!near||!far||popcount(near|plain)<3)return 2;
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
    L a[TI],h[TI],turn[TI];good=0;
    for(int k=0;k<TI;k++){
      a[k]=max(zmin,b[k].lo);h[k]=min(zmax,b[k].hi);
      if(a[k]>h[k]||a[k]>=zmax)continue;
      turn[k]=min(cmax,up(22*S*h[k],21*D.lo));good|=1u<<k;
    }
    if(!(good>>xi&1))return 3;
    const L max3=up(22*S,7)-gamma-2*tau-min(cmin,828*tau/1000);
    if(max3<=0)return 3;
    auto cosine=[](L t){return S-up(mulhi(t,t),2);};
    for(int i=0;i<TI;i++)for(int j=0;j<TI;j++){
      tri[i][j]=0;
      if(!(good>>i&1)||!(good>>j&1))continue;
      L cross=mulhi(h[i],h[j]);if(cross<B)continue;
      L dmin=max(B,mullo(a[i],a[j])),c=max(S/2,cosine(up(turn[i]+turn[j],2)));
      tri[i][j]=masks({DS.lo-2*cross,DS.hi-2*mullo(dmin,c)},UI)&C3;
    }
    // Avoid any cache dependence of deliberately skipped triple entries.
    for(auto &slice:quad)for(auto &r:slice)fill(begin(r),end(r),0);
    raw=near;near=0;
    for(int i=0;i<TI;i++)for(int j=0;j<TI;j++)if(tri[i][j])
      for(int k=0;k<TI;k++)if(tri[j][k]){
        L m=up(min(turn[i]+turn[j]+turn[k],max3)+turn[j],2);
        L c=max(-S/2,cosine(m));
        L lo=mullo(a[i],a[i])+mullo(a[k],a[k])+
              (c>=0?2*mullo(c,mullo(a[i],a[k])):-2*mulhi(-c,mulhi(h[i],h[k])));
        L hi=mulhi(h[i]+h[k],h[i]+h[k]);
        quad[i][j][k]=masks({lo,hi},TI)&C4;
        if(i==xi&&(raw>>j&1)&&quad[i][j][k])near|=1u<<j;
      }
    for(int i=1;i<=TI;i++)if(b[i].hi>=four)high|=1u<<i;
    if(!near||!(plain&high&(-2u*(near&-near))))return 3;
    ns=0;
    for(int k=0;k<nt;k++){
      const auto &v=t[k];
      for(int sgn:{-1,1})site[ns++]={N*v.i+v.j,sgn,v.i,v.j,v.a,v.z,
                  sgn<0?v.g:v.l,sgn<0?v.l:v.g,v.dbl};
    }
    if(!graph()||!pins(qi>0?5:1))return 2;
    prepareTurnSum(b,gamma);
    if(!path())return 3;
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
