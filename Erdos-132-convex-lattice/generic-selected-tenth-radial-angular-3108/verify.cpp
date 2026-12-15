// Eleven-label selected seam with q <= 1/10. No path or component count premise.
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
constexpr L S=65536, MLO=10*S, MHI=26*S;
constexpr int DM=1<<10;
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
constexpr int maxslots=110;
int lowbit(int m){assert(m>0);return countr_zero(unsigned(m));}
struct Chart{
  Box bs;
  Iv M,D,X,H,p,DS;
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
  int check(Box &b){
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
    M=b[9];X=b[xi];D=b[10];DS.clip(bs[10]);assert(X.lo>0);
    Slot t[55];int nt=0,weight[11][11]={},sum=0;
    const int mates=min(2*(10-e[10]),xi+2);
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
    }
    if(sum<19)return 2;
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
    ns=0;
    for(int k=0;k<nt;k++){
      const auto &v=t[k];
      for(int sgn:{-1,1})site[ns++]={11*v.i+v.j,sgn,v.i,v.j,v.a,v.z,
                  sgn<0?v.g:v.l,sgn<0?v.l:v.g,v.dbl};
    }
    if(!graph())return 2;
    return 0;
  }
};
Chart chart;
L stat[5]={},maxdepth=0,words=0,kept=0,roots=0,ran=0,open=0,lo=0,hi=42510,step=1;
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
  c[8]=R-112*(K/100);c[9]=R;c[10]=R+86*(K/100);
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
  assert(!pre(26*1024000,b));if(!pre(10*1024000,b))return;++kept;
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
  assert(0<=lo&&lo<hi&&hi<=42510&&step>0);
  enumerate(1,0);
  printf("range %ld %ld step %ld words %ld kept %ld roots %ld examined %ld depth %ld open %ld splits %ld algebra %ld population %ld unused %ld prefix %ld\n",
    lo,hi,step,words,kept,roots,ran,maxdepth,open,stat[0]-open,stat[1],stat[2],stat[3],stat[4]);
  assert(words==41990&&kept==2156&&roots==42510);
  assert(ran==(hi-lo+step-1)/step);
  assert(ran+stat[0]==stat[1]+stat[2]+stat[3]+stat[4]+2*open);
  assert(!open);
}
