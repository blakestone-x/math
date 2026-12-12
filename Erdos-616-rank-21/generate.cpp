// Proof search for the rank-21 case. Its only trusted output is what
// the separately implemented replay.cpp accepts. Write events to stdout.
#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
const int X=4,m=X+1,r=5*X+1;
struct Tuple{
 int a[16]={};
 int &operator[](int j){return a[j];}
 int cum(int j)const{int s=0;for(int k=1;k<16;k++)if((k&j)==j)s+=a[k];return s;}
 bool good(){
 for(int i:{3,5,6,9,10,12}) if(cum(i)<m)return false;
 for(int z:{7,11,13,14}){
   int p[3],k=0;for(int i:{1,2,4,8})if(i&z)p[k++]=cum(z^i)-m;
   sort(p,p+3);int t=cum(z);if(t<1)return false;
   if(t<=X){
    if(p[2]+p[1]>t-1)return false;
    if(3*m+p[0]+p[1]+p[2]-t+(3*m+1)/2>r+2)return false;
   }
 }
 return true;
 }
 void emit() const{
  for(int j=1;j<15;j++) cout<<' '<<a[j];
 }
 uint64_t key(){uint64_t w=0;for(int i:{7,11,13,14,3,5,6,9,10,12})w=w*32+a[i];return w;}
};
vector<Tuple> states;
unordered_map<uint64_t,int> indexs;
void add(Tuple t){
 if(indexs.count(t.key()))return;
 int n=states.size();states.push_back(t);
 array<int,4> z={1,2,4,8};
 do{
 Tuple p;
 for(int i=1;i<16;i++){int u=0;for(int j=0;j<4;j++)if((1<<j)&i)u|=z[j];p[i]=t[u];}
 indexs[p.key()]=n;
 }while(next_permutation(z.begin(),z.end()));
}
// Choose the four cells of multiplicity three before the six pairs.
void gen(Tuple t,int steps,int cost){
 static int cc[]={7,11,13,14,3,5,6,9,10,12};
 if(steps==10){
 for(int i:{1,2,4,8}){t[i]=r-t.cum(i);if(t[i]<0)return;}
 if(t.good())add(t);
 return;
 }
 int z=cc[steps];
 int lb=max(0,m-t.cum(z)),a=1;
 if(steps<4){lb=1;a=2;}
 for(int k=lb;cost+a*k<=r+2;k++){
 t[z]=k;gen(t,steps+1,cost+a*k);
 }
}
using V=array<int,4>;
const int kmax=50;
typedef bitset<kmax> Mask;
Mask allowed;
map<V,Mask> triangles;
struct option{
 Mask req;
 vector<Mask> extra;
 Tuple e;
 bool valid(){
 if((req&allowed)!=req)return false;
 for(Mask m:extra)if((m&allowed).none())return false;
 return true;}
};
vector<vector<option>>opts;
int bits(int x){return __builtin_popcount(x);}
// Each new small triple must extend to a surviving empty quartet.
void record(int id,Tuple &t,Tuple &e){
 option o;o.e=e;
 for(int j:{3,5,6,9,10,12}){
  int b=j&-j,c=j-b;int a[3]={t.cum(j),e.cum(b),e.cum(c)};
  sort(a,a+3);int d=e.cum(j);
  if(!d)return;
  if(d>X)continue;
  V v={a[0],a[1],a[2],d};
  auto it=triangles.find(v);
  if(it==triangles.end())return;
  o.extra.push_back(it->second);
 }
 for(int j:{1,2,4,8})if(e.cum(15^j)==0){
  Tuple s;for(int k=1;k<15;k++){
   s[k|j]+=e[k];s[k&~j]+=t[k]-e[k];
  }
  auto it=indexs.find(s.key());
  if(it==indexs.end())return;
  o.req.set(it->second);
 }
 opts[id].push_back(o);
}
void generate(int id, Tuple &t,Tuple e,int at,int total){
 static int cc[]={7,11,13,14,3,5,6,9,10,12,1,2,4,8};
 if(at==14){record(id,t,e);return;}
 int j=cc[at],lb=0,ub=min(t[j],r-total);
 if(at>=4&&at<10)lb=max(0,1-e.cum(j));
 if(at>=10){
  lb=max(0,m-e.cum(j));
  for(int i:{1,2,4,8})if(i!=j&&e.cum(i|j)<=X){
   ub=min(ub,m+e.cum(i|j)-1-e.cum(j));
  }
 }
 if(at==4&&e[7]&&e[11]&&e[13]&&e[14])return;
 for(int k=lb;k<=ub;k++){
  e[j]=k;generate(id,t,e,at+1,total+k);
 }
}

// A labeled 5-profile is encoded by its 25 pair, triple and quartet counts.
// Hash matches always require full equality.
struct Key{
  unsigned char a[25];
  bool operator==(const Key &k)const{return !memcmp(a,k.a,25);}
};
struct Hash{size_t operator()(const Key& c) const{
 uint64_t h=0;for(int j=0;j<25;j++)h=27*h+c.a[j];return h;
}};
unordered_set<Key,Hash> forbidden;
vector<Key> image;
Key lift(array<int,5> P){
 Key k;int a=0;
 for(int j=1;j<31;j++)if(bits(j)>1){
    int s=0; for(int i=0;i<5;i++)if((1<<i)&j)s|=P[i];
    k.a[a++]=s;
 }
 return k;
}
Key project(unsigned char *all,const Key& ind){
 Key k;for(int i=0;i<25;i++)k.a[i]=all[ind.a[i]];return k;
}
void setup(){
 for(int d:{1,2,4,8,16,32}){
  array<int,5> p;int k=0;for(int i:{1,2,4,8,16,32})if(i!=d)p[k++]=i;
  image.push_back(lift(p));
 }
}
void forbid(unsigned char *all){
 array<int,5> p={1,2,4,8,16};
 do{forbidden.insert(project(all,lift(p)));}while(next_permutation(p.begin(),p.end()));
}
struct Data{
 int t[16]={};
 vector<Tuple> opt;
 vector<Tuple> ban;
 vector<vector<int>> supports;
 vector<int> ok;
 vector<Tuple> cum;
 int id;

 int total;
 int p[16],q[16];
 int nmax,mu[4],ma[4],a[4]={},f[4],g[4],d[16],u[16],v[16];



 unsigned char all[64]={};
 void loadE(int i){
   for(int j=1;j<15;j++)all[j|16]=cum[i][j];
 }
 Tuple minusE;

 // Compare E and F on each cell. minusE counts banned points inside E.
 bool viable(int i,int j,int banid){
  for(int k=1;k<15;k++){
   int E=opt[i][k],F=opt[j][k];
   p[k]=max(0,E+F-t[k]+ban[banid][k]-minusE[k]);
   q[k]=min(E-minusE[k],F);
  }
  for(int k=0;k<4;k++){int h=1<<k;mu[k]=ma[k]=0;
   for(int z=1;z<15;z++)if(h&z)mu[k]+=p[z],ma[k]+=q[z];
   if(ma[k]<1)return false;
   f[k]=cum[i][h],g[k]=cum[j][h];
  }
  nmax=min(cum[i][0],cum[j][0]);
  for(int z:{3,5,6,9,10,12}){
   u[z]=cum[i][z];v[z]=cum[j][z];d[z]=0;
  }
  for(int k=1;k<15;k++)all[k|32]=cum[j][k];
  return rec(0,0);
 }
 // Enumerate all possible E-F overlaps, postponing their free overlap outside.
 bool rec(int k,int total){
  static int cc[]={7,11,13,14,3,5,6,9,10,12,1,2,4,8};
  if(k==14){
   int hi=total+nmax;
   for(int j=0;j<4;j++){
    if(a[j]<1)return false;
    if(a[j]<=X){
     if(max(f[j],g[j])>X+a[j])return false;
     hi=min(hi,2*m+a[j]-1-max(f[j],g[j]));
    }
   }
   for(int n=max(total,m);n<=hi;n++)if(tryn(n))return true;
   return false;
  }
  int z=cc[k],lb=p[z];
  if(!(z&(z-1)))lb=max(1-a[__builtin_ctz(z)],lb);
  for(int l=q[z];l>=lb;l--){
    for(int j=0;j<4;j++)if(z&(1<<j))a[j]+=l;
    for(int j:{3,5,6,9,10,12})if((z&j)==j)d[j]+=l;
    bool yes=rec(k+1,total+l);
    for(int j=0;j<4;j++)if(z&(1<<j))a[j]-=l;
    for(int j:{3,5,6,9,10,12})if((z&j)==j)d[j]-=l;
    if(yes)return true;
  }
  return false;
 }
 // Every legal split of this ban between E and its complement must work.
 bool challenge(int banid,int i,int k){
   while(k<15&&!ban[banid][k])k++;
   if(k==15){
    for(int j:supports[banid])if(ok[j]&&viable(i,j,banid))return true;
    return false;
   }
   for(int x=max(0,ban[banid][k]+opt[i][k]-t[k]);x<=min(ban[banid][k],opt[i][k]);x++){
    minusE[k]=x;
    if(!challenge(banid,i,k+1))return false;
   }
   minusE[k]=0;
   return true;
 }
 // The only new triples or quartets involve both E and F.
 bool tryn(int n){
  for(int k=0;k<4;k++)if(a[k]<=X){
   int P=f[k]-m,Q=g[k]-m,R=n-m;
   if(max({P+Q,P+R,Q+R})>=a[k]||P+Q+R>a[k])return false;
  }
  for(int i=0;i<4;i++)for(int j=0;j<i;j++){
   int z=(1<<i)|(1<<j);
   if(d[z])continue;
   int c=0; for(int k=1;k<15;k++)if((k&z)==z)c+=t[k];
   int y[6]={c-u[z]-v[z],f[i]-u[z]-a[i],f[j]-u[z]-a[j],g[i]-v[z]-a[i],g[j]-v[z]-a[j],n-a[i]-a[j]};
   for(int q:y)if(q<0)return false;
   int s=accumulate(y,y+6,0)+2*(u[z]+v[z]+a[i]+a[j]);
   if(s>r+2)return false;
   Tuple tmp;tmp[7]=u[z];tmp[11]=v[z];tmp[13]=a[i];tmp[14]=a[j];int h=0;
   for(int k:{3,5,6,9,10,12})tmp[k]=y[h++];
   auto it=indexs.find(tmp.key());
   if(it==indexs.end()||!allowed[it->second])return false;

  }

  all[48]=n;
  for(int k=0;k<4;k++)all[48|(1<<k)]=a[k];
  for(int j:{3,5,6,9,10,12})all[48|j]=d[j];
  for(int k=0;k<4;k++){
   if(forbidden.count(project(all,image[k])))return false;
  }
  return true;
 }
 // A ban includes all points in at least one triple.
 void genban(Tuple b,int j,int left){
  if(!left){
   bool covered=false;for(int h:{7,11,13,14})covered|=b[h]==t[h];if(!covered)return;
   vector<int>s;
   for(int i=0;i<total;i++){
    int h;for(h=1;h<15;h++)if(b[h]+opt[i][h]>t[h])break;
    if(h==15)s.push_back(i);
   }
   supports.push_back(s);ban.push_back(b);return;
  }
  for(int h=j;h<15;h++)if(bits(h)>=2&&b[h]<t[h]){
   b[h]++;genban(b,h,left-1);b[h]--;
  }
 }
 void solve(int h){
  id=h;Tuple T=states[h];copy(T.a,T.a+16,t);for(int j=1;j<16;j++)all[j]=T.cum(j);
  for(auto&o:opts[h])if(o.valid()){
    for(int j=1;j<15;j++)all[j|16]=o.e.cum(j);
    if(forbidden.count(project(all,image[5])))continue;
    opt.push_back(o.e);Tuple C;
    for(int j=1;j<15;j++)C[j]=o.e.cum(j);
    C[0]=r-o.e.cum(0);
    cum.push_back(C);
  }
  total=opt.size();ok=vector<int>(total,1);
  genban(Tuple{},1,X);
  vector<int> order;
  for(int z=0;z<int(ban.size());z++)order.push_back(z);
  sort(order.begin(),order.end(),[&](int a,int b){
    return supports[a].size()==supports[b].size()?a<b:supports[a].size()<supports[b].size();
  });


  while(true){
   int removed=0;
   for(int i=0;i<total;i++)if(ok[i]){

    loadE(i);
    if(forbidden.count(project(all,image[5]))){ok[i]=0;removed++;continue;}
    for(int z:order){
     minusE=Tuple{};
     if(!challenge(z,i,1)){
      cout<<"E"; T.emit(); opt[i].emit();
      for(int j=1;j<15;j++) for(int b=0;b<ban[z][j];b++)
          cout<<' '<<(j+(b<minusE[j]?16:0));
      cout<<'\n';
      ok[i]=0; removed++; forbid(all); break;
     }
    }
   }

   if(removed==0)break;

  }
  if(count(ok.begin(),ok.end(),1)==0){
    cout<<"Q"; T.emit(); cout<<'\n';
    allowed.reset(id);
  }
 }
};
int main(){
 ios::sync_with_stdio(false);
 gen(Tuple{},0,0);
 if(states.size()!=34||indexs.size()!=355) return 1;
 opts.resize(states.size());
 for(auto&[key,id]:indexs){auto k=key;
  Tuple t;for(int j:{12,10,9,6,5,3,14,13,11,7})t[j]=k%32,k>>=5;
  int a[3]={t.cum(3),t.cum(5),t.cum(6)};sort(a,a+3);
  V v={a[0],a[1],a[2],t[7]};triangles[v].set(id);
 }
 for(int id=0;id<(int)states.size();id++){
  generate(id,states[id],Tuple{},0,0);allowed.set(id);

 }
 setup();for(int pass=0;pass<20;pass++){
 auto before=forbidden.size();
 for(int i=0;i<34;i++)if(allowed[i]){ Data a;a.solve(i);}
 cerr<<"sweep "<<pass+1<<": "<<allowed.count()<<" quartets left, "
     <<forbidden.size()<<" excluded labeled five-edge profiles\n";
 if(allowed.none()||before==forbidden.size())break;
}
 return allowed.any()?1:0;
}
