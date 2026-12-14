// Certified P8 selected-seam search, exploratory private source, not a theorem.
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
using L=int64_t;
constexpr L S=65536, N=11, MLO=13*S/2, MHI=26*S;
constexpr int DM=1<<10, NT=DM-1, LOW=(1<<9)-1;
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
using Box=array<Iv,11>;
array<int,11> e;
int qi,xi;
struct Slot{int i,j;Iv a,z;int l,g;bool dbl;};
struct Branch{
 int key,sign,i,j;Iv a,z;int lm,rm;bool dbl;
 bool attached()const{return i==10||lm==DM||rm==DM;}
};
using Mask=unsigned;
constexpr int maxslots=110;
int lowbit(int m){assert(m>0);return countr_zero(unsigned(m));}
int hibit(int m){assert(m>0);return 31-countl_zero(unsigned(m));}
struct Chart{
  Box bs;
  Iv M,D,X,H,p,DS;
  Mask tri[8][8],quad[8][8][8],good;
  Mask near,plain,far,raw,high;
  bool nearKey[121];
  Branch site[maxslots];
  int ns;
  uint16_t A[maxslots][maxslots];
  int alive[maxslots],na;
  int masks(Iv sq,int cap=10) const{
     int m=0;for(int i=0;i<=cap;i++)if(sq.hit(bs[i]))m|=1<<i;return m;
  }
  int tighten(Slot &t)const{
    Iv w=bs[t.i]+DS;
    for(int outer=0;outer<2;outer++){
      int lm=0,gm=0;Iv aa{27*S,0},zz{27*S,0};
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
    if(t.dbl&&!masks(t.z.times(2).sq(),t.i==10?xi:10))t.dbl=false;
    return 1+int(t.dbl);
  }
  // True clique necessities, no assumption of mirror-symmetric geometry.
  bool graph(){
    for(int i=0;i<ns;i++){
      alive[i]=i;A[i][i]=0;
      for(int j=0;j<i;j++){
        const auto &r=site[i],&s=site[j];
        Iv dz=r.sign==s.sign?r.z-s.z:r.z+s.z;
        int cap=r.i==10&&s.i==10?xi:(r.attached()&&s.attached()?9:10);
        A[i][j]=A[j][i]=(r.key==s.key&&(!r.dbl||!s.dbl))?0:masks((r.a-s.a).sq()+dz.sq(),cap);
      }
    }
    na=ns;
    while(true){
      int n=0,tmp[maxslots];
      for(int k=0;k<na;k++){
        int i=alive[k],cnt=0;
        for(int j=0;j<na;j++)cnt+=(A[i][alive[j]]!=0);
        if(cnt>=18)tmp[n++]=i;
      }
      if(n<19)return false;
      if(n==na)break;
      na=n;copy(tmp,tmp+n,alive);
    }
    int color[maxslots];
    for(int k=0;k<na;k++){
      int i=alive[k],b=0;
      for(int j=0;j<k;j++)if(A[i][alive[j]])b|=color[j];
      const int t=(b+1)&~b;
      if(t>=1<<18)return true;
      color[k]=t;
    }
    return false;
  }
  // Branch offsets 2,3,4,5,6,-2,-3. T_i = P_{j+i}. The pivot j<=3.
  static constexpr int off[7]={2,3,4,5,6,-2,-3};
  static constexpr int sign[7]={1,-1,1,-1,1,-1,1};
  static constexpr int ord[7]={0,2,1,1,2,0,2};
  int cap[8], nslt[7], slot[7][maxslots],picked[7],row[8][8];
  bool spans(int i,int a,int b)const{
    if(i==7)return true;
    for(int m=row[i-1][i+1];m;m&=m-1){
      int c=lowbit(m);
      if(i>=2&&!(tri[b][c]&row[i-2][i+1]))continue;
      if(i>=3&&!(quad[a][b][c]&row[i-3][i+1]))continue;
      if(spans(i+1,b,c))return true;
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
    return spans(1,0,0);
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
        // At least 19-(depth+1) common neighbors outside this tuple.
        int need=18-depth;
        for(int k=0;k<na&&need>0;k++){
          int h=alive[k];bool joint=true;
          for(int a=0;a<=depth;a++)if(!A[h][picked[order[a]]]){joint=false;break;}
          if(joint)--need;
        }
        if(need>0)continue;
      }
      if(assign(j,depth+1,next))return true;
    }
    return false;
  }
  bool path(){
    cap[0]=0;cap[1]=DM;cap[2]=int(good);cap[3]=1022;cap[4]=510;
    cap[5]=511;cap[6]=1020;cap[7]=255;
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
    if(popcount(far)>=2&&nslt[3]){
      if(nslt[4]&&assign(1,0))return true;
      if(nslt[5]&&assign(2,0))return true;
    }
    return nslt[5]&&nslt[6]&&assign(3,0);
  }
  int check(Box &b){
    if(xi<=qi||xi>7)return 3;
    for(int pass=0;pass<4;pass++){
      for(int i=1;i<=10;i++){
        auto &l=b[i-1],&u=b[i];
        u.lo=max(u.lo,l.lo);
        u.hi=min(u.hi,i==1?up(1932*l.hi,1000):2*l.hi);
        if(e[i]<i)u.hi=min(u.hi,b[e[i]].hi+S);
        if(e[i])u.lo=max(u.lo,b[e[i]-1].lo+S);
      }
      for(int i=10;i>0;i--){
        auto &l=b[i-1],&u=b[i];
        if(u.empty())return 1;
        l.lo=max(l.lo,u.lo/2);l.hi=min(l.hi,u.hi);
        if(e[i]<i)b[e[i]].lo=max(b[e[i]].lo,u.lo-S);
        if(e[i])b[e[i]-1].hi=min(b[e[i]-1].hi,u.hi-S);
      }
      if(b[0].empty())return 1;
      M=b[9];X=b[xi];X.hi=min(X.hi,M.hi);
      if(X.empty())return 1;
      Iv f=(M.sq()-X.sq().over(4)).rt();
      f.lo=max(f.lo,dn(866*M.lo,1000));
      H=f+one;p=f.times(2)+one;
      DS=M.sq()+p;D=DS.rt();
      b[10].clip(D);b[8].lo=max(b[8].lo,root(M.sq().lo-p.hi));
      b[9].clip({b[10].lo-S,b[10].hi-den86});
      if(b[8].empty()||b[9].empty()||b[10].empty())return 1;
      for(int i=1;i<=10;i++){
        Iv v=b[i-1].sq(),m=b[0].sq(),g=b[i].sq();
        L uv=max(up(37321*v.hi,10000),4*v.hi-m.lo);
        b[i].hi=min(b[i].hi,1+root(uv));
        L lv=min(dn(10000*g.lo,37321),dn(g.lo+m.lo,4));
        b[i-1].lo=max(b[i-1].lo,root(lv));
        if(b[i].empty()||b[i-1].empty())return 1;
      }
    }
    for(int i=1;i<=10;i++)b[i].lo=max(b[i].lo,b[i-1].lo);
    for(int i=9;i>=0;i--)b[i].hi=min(b[i].hi,b[i+1].hi);
    for(int i=0;i<=10;i++){
      if(b[i].empty()||(i&&b[i-1].lo>=b[i].hi))return 1;
      bs[i]=b[i].sq();
    }
    M=b[9];X=b[xi];D=b[10];DS.clip(bs[10]);assert(X.lo>=S);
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
    for(int i=0;i<=7;i++)if(b[i].lo<zmax)ztop=max(ztop,min(zmax,b[i].hi));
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
      return (v.l&masks(lt,9))!=0;
    };
    Slot t[55];int nt=0,weight[11][11]={},sum=0;
    near=plain=far=high=0;fill(begin(nearKey),end(nearKey),false);
    const int mates=min(2*(10-e[10]),xi+2),top=NT&(-(2<<xi));
    for(int i=1;i<=10;i++)for(int j=e[i];j<i&&j<9;j++){
      Iv r=b[i],s=b[j],delta=r-s,y=r+s;
      delta.clip({0,S});y.lo=max(y.lo,S);if(delta.empty()||y.empty())continue;
      Iv a=(delta*y+one).over(2);a.clip({0,r.hi});if(a.empty())continue;
      Iv z=((y.sq()-one)*(one-delta.sq())).over(4).rt();
      z.clip({0,s.hi});if(i==10)z.clip({0,up(X.hi,2)});if(z.empty())continue;
      Iv v=DS+bs[i]-(H*a).times(2),l=v-X*z,g=v+X*z;
      if(l.hi<=0||g.lo>DS.hi)continue;
      if(i!=10&&!(i>=qi&&a.hi>=S&&g.lo<=bs[9].hi)&&!g.hit(DS))continue;
      int lm=masks(l,i==10?xi:9),gm=masks(g,i==10?xi:10);
      if(!lm||!gm)continue;
      bool dbl=masks(z.times(2).sq(),i==10?xi:10)!=0;
      Slot w={i,j,a,z,lm,gm,dbl};
      int nd=tighten(w);if(!nd)continue;
      t[nt++]=w;weight[i][j]=nd;sum+=nd;
      if(i==10)continue;
      if(i<=7&&(w.g&DM)&&b[i].lo<zmax&&starts(w)){
        nearKey[i*11+j]=true;near|=1u<<i;
      }
      if(i>qi&&(w.g&NT)&&(w.l&NT)){
        plain|=1u<<i;
        if(w.g&top)far|=1u<<i;
      }
    }
    if(sum<19||!near||!far||popcount(near|plain)<3)return 2;
    int caps[12]={};
    weight[10][9]=2;
    for(int i=0;i<=10;i++){
      int v=0;for(int j=e[i];j<i;j++)v+=weight[i][j];
      if(i==10)v=min(v,mates);
      v+=caps[i];
      if(i<10&&b[i].hi<H.lo){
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
    if(caps[11]<21)return 4;
    L a[8],h[8],turn[8];good=0;
    for(int k=0;k<8;k++){
      a[k]=max(zmin,b[k].lo);h[k]=min(zmax,b[k].hi);
      if(a[k]>h[k]||a[k]>=zmax)continue;
      turn[k]=min(cmax,up(22*S*h[k],21*D.lo));good|=1u<<k;
    }
    if(!(good>>xi&1))return 3;
    const L max3=up(22*S,7)-gamma-2*tau-min(cmin,828*tau/1000);
    if(max3<=0)return 3;
    auto cosine=[](L t){return S-up(mulhi(t,t),2);};
    for(int i=0;i<8;i++)for(int j=0;j<8;j++){
      tri[i][j]=0;
      if(!(good>>i&1)||!(good>>j&1))continue;
      L cross=mulhi(h[i],h[j]);if(cross<B)continue;
      L dmin=max(B,mullo(a[i],a[j])),c=max(S/2,cosine(up(turn[i]+turn[j],2)));
      tri[i][j]=masks({DS.lo-2*cross,DS.hi-2*mullo(dmin,c)},9)&1022;
    }
    raw=near;near=0;
    for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(tri[i][j])
      for(int k=0;k<8;k++)if(tri[j][k]){
        L m=up(min(turn[i]+turn[j]+turn[k],max3)+turn[j],2);
        L c=max(-S/2,cosine(m));
        L lo=mullo(a[i],a[i])+mullo(a[k],a[k])+
              (c>=0?2*mullo(c,mullo(a[i],a[k])):-2*mulhi(-c,mulhi(h[i],h[k])));
        L hi=mulhi(h[i]+h[k],h[i]+h[k]);
        quad[i][j][k]=masks({lo,hi},8)&510;
        if(i==xi&&(raw>>j&1)&&quad[i][j][k])near|=1u<<j;
      }
    for(int i=1;i<=8;i++)if(b[i].hi>=four)high|=1u<<i;
    if(!near||!(plain&high&(-2u*(near&-near))))return 3;
    ns=0;
    for(int k=0;k<nt;k++){
      const auto &v=t[k];
      for(int sgn:{-1,1})site[ns++]={11*v.i+v.j,sgn,v.i,v.j,v.a,v.z,
                  sgn<0?v.g:v.l,sgn<0?v.l:v.g,v.dbl};
    }
    if(!graph())return 2;
    if(!path())return 3;
    return 0;
  }
};
Chart chart;
L stat[5]={},maxdepth=0,words=0,kept=0,roots=0,ran=0,open=0,lo=0,hi=292600,step=1;
void search(Box b,L dep){
  maxdepth=max(dep,maxdepth);int c=chart.check(b);stat[c]++;
  if(c)return;
  int idx=-1;L best=-1;
  for(int i=0;i<10;i++){
    L width=b[i].hi-b[i].lo,score=width*(i==9?3:i==xi?2:1);
    if(width>1&&score>best){idx=i;best=score;}
  }
  if(idx<0||dep>=100){
    if(!open){
      fprintf(stderr,"Open root %ld, displacement rank %d, span %d\n",roots-1,qi,xi);
      for(int i=0;i<=10;i++)fprintf(stderr,"%d %d %ld %ld\n",i,e[i],b[i].lo,b[i].hi);
    }
    open++;return;
  }
  L z=(b[idx].lo+b[idx].hi)/2;Box child=b;
  child[idx].hi=z;search(child,dep+1);b[idx].lo=z;search(b,dep+1);
}
bool pre(L R,Box &out){
  const L K=1024000;
  L a[11]={K},c[11]={};
  c[8]=R-119*(K/100);c[9]=R;c[10]=R+86*(K/100);
  for(int i=1;i<=10;i++){
    a[i]=i==1?1932*a[0]/1000:2*a[i-1];
    if(e[i]<i)a[i]=min(a[i],a[e[i]]+K);
  }
  for(int i=10;i>0;i--){
    c[i-1]=max(c[i-1],c[i]/2);
    if(e[i]<i)c[e[i]]=max(c[e[i]],c[i]-K);
  }
  for(int i=1;i<=10;i++)c[i]=max(c[i],c[i-1]);
  int caps[12]={},t=e[10];
  for(int i=0;i<=10;i++){
    if(c[i]>a[i])return false;
    int v=caps[i]+2*((t<=i&&i<10?t:i)-e[i]);
    for(int j=0;j<i;j++)if(5*c[j]>=4*(R+K)){
      int crossing=0;
      for(int k=j;k<=i;k++)crossing+=max(0,(t<=k&&k<10?min(t,j):j)-e[k]);
      v=min(v,caps[j]+2*crossing+(i+1-j)*(i+1-j)/2);
    }
    if(20*a[i]<17*R){
      int h=0;for(L w:a)h+=w+a[i]>=R+86*(K/100);
      v=min(v,h*h-2);
    }
    caps[i+1]=v;
    out[i]={dn(S*c[i],K),min(27*S,up(S*a[i],K))};
  }
  return caps[11]>=21;
}
void enumerate(int i,int sum){
  if(i<=10){
    for(int v=e[i-1];v<=min(i,9);v++){
      e[i]=v;enumerate(i+1,sum+i-v);
    }
    return;
  }
  ++words;if(sum<11)return;
  Box b;
  assert(!pre(26*1024000,b));if(!pre(13*512000,b))return;++kept;
  b[0].hi=min(S,b[0].hi);
  b[9].clip({MLO,MHI});b[10].clip({MLO,MHI+S});
  for(qi=0;qi<=8;qi++)if(b[qi].lo<=S&&b[qi].hi>=S)
    for(xi=0;xi<=9;xi++){
      L k=roots++;
      if(k<lo||k>=hi||(k-lo)%step)continue;
      ++ran;Box v=b;v[qi]=one;search(v,0);
    }
}
int main(int argc,char **argv){
  if(argc>=3){lo=atol(argv[1]);hi=atol(argv[2]);}
  if(argc>=4)step=atol(argv[3]);
  assert(0<=lo&&lo<hi&&hi<=292600&&step>0);
  enumerate(1,0);
  printf("range %ld %ld step %ld words %ld kept %ld roots %ld examined %ld depth %ld open %ld splits %ld algebra %ld population %ld path %ld prefix %ld\n",
    lo,hi,step,words,kept,roots,ran,maxdepth,open,stat[0]-open,stat[1],stat[2],stat[3],stat[4]);
  assert(words==41990&&kept==11873&&roots==292600);
  assert(ran==(hi-lo+step-1)/step);
  assert(ran+stat[0]==stat[1]+stat[2]+stat[3]+stat[4]+2*open);
  assert(!open);
}
