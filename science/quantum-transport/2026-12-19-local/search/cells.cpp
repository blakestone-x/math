#include <vector>
#include <cmath>
#include <algorithm>
using namespace std;
constexpr int N=5;
constexpr double Q=1.520925068455;
struct Node{
 double x,f[4],u[10][6];
};
int e0[6]={0,1,0,2,0,2},e1[6]={2,3,3,1,1,3};
int a[10]={-1,0,1,2,3,4,5,0,2,4},b[10]={-1,-1,-1,-1,-1,-1,-1,1,3,5};
struct Eval{
 vector<Node> n; double V;
 Eval(const double *y, int k, const double *x){
  V=y[0]; n.resize(k);
  for(int j=0;j<k;j++){
   Node &d=n[j]; d.x=x[j]; double t=d.x*.25;
   // At negative energies store occupation minus 1 to avoid common cancellation.
   double h=d.x>0?1:-1;
   d.f[0]=h/(1+exp(h*(V+2*t)));
   d.f[1]=h/(1+exp(h*(y[1]+y[2]*t)));
   d.f[2]=h/(1+exp(h*(y[3]+y[4]*t)));
   d.f[3]=h/(1+exp(h*(V+4*t)));
   double costs[4][6]={{V,0,0,0,0,-(t+.5*V)},{0,1,t,0,0,0},{0,0,0,1,t,0},{0,0,0,0,0,0}};
   for(int l=0;l<6;l++){
    d.u[0][l]=0;
    for(int i=0;i<6;i++)d.u[i+1][l]=(d.f[e0[i]]-d.f[e1[i]])*(costs[e0[i]][l]-costs[e1[i]][l]);
    for(int i=7;i<10;i++)d.u[i][l]=d.u[a[i]+1][l]+d.u[b[i]+1][l];
   }
  }
 }
 inline int score(int j,const double *k,double*g) const{
  int best=0;g[0]=0;
  for(int i=1;i<10;i++){
   const double*r=n[j].u[i];
   g[i]=r[0]+r[1]*k[0]+r[2]*k[1]+r[3]*k[2]+r[4]*k[3]+r[5]*k[4];
   if(g[i]>g[best])best=i;
  }
  return best;
 }
 inline void adj(int j,int pat,const double*k,double wt,double *out)const{
  const Node&t=n[j];double x=t.x/4.,p[4]={V-k[4]*(V*.5+x),k[0]+k[1]*x,k[2]+k[3]*x,0};
  double grad[4]={},curr=0;
  for(int h:{a[pat],b[pat]})if(h>=0){
   int i=e0[h],l=e1[h];
   grad[i]+=p[i]-p[l];grad[l]-=p[i]-p[l];
   if(!i)curr=t.f[i]-t.f[l];
  }
  for(int i=0;i<4;i++)grad[i]*=-wt*abs(t.f[i])*(1-abs(t.f[i]));
  out[0]+=grad[0]+grad[3]+wt*curr*(1-k[4]/2);
  out[1]+=grad[1];out[2]+=grad[1]*x;out[3]+=grad[2];out[4]+=grad[2]*x;
 }
 // Integrate the maximum of the 10 nodewise secants exactly on every cell.
 double run(const double *k,double*dk,double*dy,double*route)const{
  double G[2][10],val=Q*k[4]/4;
  fill_n(dk,5,0.);dk[4]=Q/4;
  if(dy)fill_n(dy,5,0.);
  int i=score(0,k,G[0]);if(route)route[0]=i;
  for(size_t j=1;j<n.size();j++){
   double *l=G[(j-1)&1],*r=G[j&1];
   int end=score(j,k,r);if(route)route[j]=end;
   double h=n[j].x-n[j-1].x;
   double s=0;
   for(int cnt=0;cnt<10 && s<1;cnt++){
    double t=1; int nxt=end;
    if(i!=end){
     for(int m=0;m<10;m++)if(r[m]>r[i]){
      double u=l[i]-l[m],v=r[m]-r[i];
      if(u+v<=0)continue;double cross=u/(u+v);
      if(cross<t){t=cross;nxt=m;}
     }
    }
    if(t<s)t=s;
    double right=.5*(t+s),scale=h*(t-s);
    double w0=scale*(1-right),w1=scale*right;
    val+=w0*l[i]+w1*r[i];
    for(int z=0;z<5;z++)dk[z]+=w0*n[j-1].u[i][z+1]+w1*n[j].u[i][z+1];
    if(dy){adj(j-1,i,k,w0,dy);adj(j,i,k,w1,dy);}
    s=t;i=nxt;
   }
   i=end;
  }
  return val;
 }
};
extern "C" Eval* create(const double*y,int k,const double*x){return new Eval(y,k,x);}
extern "C" void release(Eval*c){delete c;}
extern "C" double eval(Eval*c,const double*k,double*dk,double*dy,double*r){return c->run(k,dk,dy,r);}
