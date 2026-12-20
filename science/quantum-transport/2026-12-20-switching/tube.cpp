// Interval tube verification, strict round-to-nearest binary extended arithmetic.
#if defined(__FAST_MATH__) || defined(NDEBUG)
#error Use strict arithmetic and assertions
#endif
#include <array>
#include <cmath>
#include <cassert>
#include <cfenv>
#include <limits>
#include <iostream>
#include <iomanip>
using namespace std;
using F=long double;
static_assert(numeric_limits<F>::digits>=64 && numeric_limits<F>::radix==2);
inline F lo(F x){assert(isfinite(x));return x-(abs(x)+1e-100L)*0x1p-61L;}
inline F hi(F x){assert(isfinite(x));return x+(abs(x)+1e-100L)*0x1p-61L;}
struct I{
 F a,b;
 I(F a=0):a(a),b(a){}
 I(F a,F b):a(a),b(b){}
 F mag()const{return max(-a,b);}
};
I operator+(I x,I y){return {lo(x.a+y.a),hi(x.b+y.b)};}
I operator-(I x){return {-x.b,-x.a};}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
 F a=x.a*y.a,b=x.a*y.b,c=x.b*y.a,d=x.b*y.b;
 return {lo(min(min(a,b),min(c,d))),hi(max(max(a,b),max(c,d)))};
}
I sym(F r){return {-r,r};}
I sq(I x){return {x.a<=0&&x.b>=0?0:lo(min(x.a*x.a,x.b*x.b)),hi(x.mag()*x.mag())};}
I inv(I x){if(x.b<0)return -inv(-x);assert(x.a>0);return {lo(1/x.b),hi(1/x.a)};}
I operator/(I x,I y){return x*inv(y);}
struct C{
 I a,b;
 C(I x=0,I y=0):a(x),b(y){}
};
C operator+(C x,C y){return {x.a+y.a,x.b+y.b};}
C operator-(C x){return {-x.a,-x.b};}
C operator-(C x,C y){return x+(-y);}
C operator*(C x,C y){return {x.a*y.a-x.b*y.b,x.a*y.b+x.b*y.a};}
C operator*(C x,I y){return {x.a*y,x.b*y};}
C conj(C x){return {x.a,-x.b};}
C rev(C x){return conj(x)*inv(sq(x.a)+sq(x.b));}
const I pi(3.141592653589793237L,3.141592653589793240L),ln2(.693147180559945308L,.693147180559945311L);
const I V=pi*pi/3;
const C tau(0,inv(2*pi));
const I bern[]={I(1)/6,I(-1)/30,I(1)/42,I(-1)/30,I(5)/66,I(-691)/2730,I(7)/6,I(-3617)/510,I(43867)/798,I(-174611)/330};
const I tail=sym(1e-21L);
I lg(I t){
 int n=0;
 assert(t.a>0 && t.b<128);
 while(t.a<.75L){t=t*2;n--;}
 while(t.b>1.5L){t=t*.5L;n++;}
 I w=(t-1)/(t+1);assert(w.mag()<.25L);
 I p=0,m=w*w;
 for(int j=18;j>=0;j--)p=I(1)/(2*j+1)+m*p;
 return 2*w*p+n*ln2+tail;
}
template<bool deriv>
C psi(C x,C& g){
 assert(x.a.a>=.5L);
 C t=rev(x+C(16)),w=x*rev(x+C(32)),p,m=w*w;
 assert((sq(w.a)+sq(w.b)).b<.0625L);
 for(int j=18;j>=0;j--)p=C(I(1)/(2*j+1))+m*p;
 C a=w*p*I(2)-t*I(.5L)+C(tail,tail);
 C t2=t*t;
 if(deriv)g=t+t2*I(.5L)+C(tail,tail);
 p=t2;
 for(int j=0;j<10;j++){
   a=a-p*(bern[j]/(2*(j+1)));
   if(deriv)g=g+p*t*bern[j];
   p=p*t2;
 }
 for(int j=0;j<16;j++){
   C q=rev(x+C(j));
   a=a-q;
   if(deriv)g=g+q*q;
 }
 return a;
}
using Vec=array<I,4>;
using Mat=array<Vec,4>;
Mat mul(Mat A,Mat B){
 Mat C{};
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)C[i][j]=C[i][j]+A[i][k]*B[k][j];
 return C;
}
Vec mul(Mat A,Vec v){
 Vec u{};
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)u[i]=u[i]+A[i][j]*v[j];
 return u;
}
F norm(Vec v){I n;for(I x:v)n=n+x.mag();return n.b;}
F linf(Vec v){F b=0;for(I x:v)b=max(b,x.mag());return b;}
F norm(Mat A){F b=0;for(Vec v:A)b=max(b,norm(v));return b;}
Mat inverse(Mat A){
 Mat B{};
 for(int j=0;j<4;j++){
   B[j][j]=1;
 }
 for(int i=0;i<4;i++){
   int p=i;
   for(int k=i+1;k<4;k++)if(A[k][i].mag()>A[p][i].mag())p=k;
   swap(A[i],A[p]);swap(B[i],B[p]);
   I t=inv(A[i][i]);
   for(int j=0;j<4;j++){A[i][j]=A[i][j]*t;B[i][j]=B[i][j]*t;}
   for(int k=0;k<4;k++)if(k!=i){
     I q=A[k][i];
     for(int j=0;j<4;j++){
       A[k][j]=A[k][j]-q*A[i][j];
       B[k][j]=B[k][j]-q*B[i][j];
     }
   }
 }
 return B;
}
struct Field{
 I d[2][4]{};
 C r[2][2][4]{};
 C z[2]{};
 Vec fixed{};
 int bias=0;
 Field(){
   const I h=I(3)/5,p=I(7)/8000,bg=I(1)/10001;
   C beta[]={C(9999,-200)*inv(10001),C(9999,200)*inv(10001)};
   z[0]=C(0,-h);z[1]=C(7,-h);
   // Physical order A,B,H,C. Only the two probe output rows are needed.
   for(int i=0;i<2;i++){
     d[i][2]=-bg*(i==0?1-p:p);
     d[i][3]=-bg*(i==1?1-p:p);
     d[i][1-i]=-p*(1-p)*sq(I(20000)/10001);
     d[i][i]=-d[i][1-i]-d[i][2]-d[i][3];
     for(int k=0;k<2;k++){
       C other=C(1)+conj(beta[1-k])*I(.5L)+C(0,h)*conj(beta[1-k])*rev(z[k]-conj(z[1-k]));
       r[k][i][1-i]=C(0,-h*p*(1-p))*beta[k]*other;
       r[k][i][2+k]=C(0,h*(i==k?1-p:p)/2)*beta[k];
       r[k][i][i]=-r[k][i][1-i]-r[k][i][2+k];
     }
   }
 }
 template<bool deriv>
 void add(Vec& f,Mat& J,int i,I m,I t){
    I H=(m*m+V*t*t)/2;
    for(int j=0;j<2;j++){
      f[2*j]=f[2*j]+d[j][i]*m;
      f[2*j+1]=f[2*j+1]+d[j][i]*H;
      if(deriv){
        J[2*j][2*i]=d[j][i];
        J[2*j+1][2*i]=d[j][i]*m;
        J[2*j+1][2*i+1]=d[j][i]*V*t;
      }
    }
    I l=lg(t);
    for(int k=0;k<2;k++){
      C q=z[k]-C(m),g;
      C y=C(.5L)+tau*q*inv(t);
      C B=psi<deriv>(y,g)+C(l);
      C b,c;
      if(deriv){
        b=-g*tau*inv(t);
        c=(C(1)+b*q)*inv(t);
      }
      for(int j=0;j<2;j++){
        C a=r[k][j][i]*I(2);
        int u=2*j,v=u+1;
        f[u]=f[u]-(a*B).a;
        f[v]=f[v]-(a*(C(m)+z[k]*B)).a;
        if(deriv){
          int h=2*i;
          J[u][h]=J[u][h]-(a*b).a;
          J[u][h+1]=J[u][h+1]-(a*c).a;
          J[v][h]=J[v][h]-(a*(C(1)+z[k]*b)).a;
          J[v][h+1]=J[v][h+1]-(a*z[k]*c).a;
        }
      }
    }
 }
 void set(int v){
    if(v==bias)return;
    bias=v;Mat J{};
    fixed={};
    add<false>(fixed,J,2,-4,2);
    add<false>(fixed,J,3,v-4,1);
 }
 template<bool deriv> Vec eval(Vec x,Mat& J){
    Vec f=fixed;
    if(deriv)J={};
    for(int i=0;i<2;i++)add<deriv>(f,J,i,x[2*i]-4,x[2*i+1]);
    for(int u:{0,2}){
       I m=x[u]-4,t=x[u+1];
       I E=(m*f[u]-f[u+1])/(V*t);
       if(deriv)for(int j=0;j<4;j++){
          J[u+1][j]=(m*J[u][j]-J[u+1][j]+(u==j?f[u]:I()))/(V*t)-(j==u+1?E/t:I());
          J[u][j]=-J[u][j];
       }
       f[u]=-f[u];
       f[u+1]=E;
    }
    return f;
 }
};
I root(I x){
 assert(x.a>=0);
 I y(lo(sqrt(x.a)),hi(sqrt(x.b)));
 if(x.a==0)y.a=0;else assert(sq(y.a).b<=x.a);
 assert(sq(y.b).a>=x.b);
 return y;
}
array<I,25> nodes(){
 array<I,25> v{};
 v[0]=1;v[12]=0;v[24]=-1;
 v[8]=I(.5L);v[16]=I(-.5L);
 for(int k:{4,2,6,10,1,3,5,7,9,11}){
    v[k]=root((1+v[2*k])/2);v[24-k]=-v[k];
 }
 return v;
}
const auto angle=nodes();
struct Guide{
 Vec p[7];
 Mat V,W;
 I h;
 void read(F span){
    h=span;
    for(auto& row:p)for(auto& a:row){F v;cin>>v;a=v;}
    for(auto& row:V)for(auto& a:row){F v;cin>>v;a=v;}
    assert(cin);
    W=inverse(V);
    for(int j=0;j<4;j+=2){
        I r(0),q(0);
        for(int k=6;k>0;k--){
           r=(r+p[k][j].mag())*8;
           q=(q+p[k][j+1].mag())*8;
        }
        I m=p[0][j]-4,t=p[0][j+1];
        assert(t.a>=.5L&&t.b<=100&&m.mag()<=100);
        assert((m/t).mag()<=20&&((m-7)/t).mag()<=20);
        if(!(r.b<t.a/16&&q.b<t.a/16)){
           cerr<<"large arc "<<r.b/t.a<<" "<<q.b/t.a<<endl;
           abort();
        }
    }
 }
 Vec at(I u,Vec* du=nullptr)const{
    Vec ans=p[6],d{};
    for(int k=5;k>=0;k--)for(int i=0;i<4;i++){
       d[i]=d[i]*u+ans[i];ans[i]=ans[i]*u+p[k][i];
    }
    if(du)*du=d;
    return ans;
 }
 // Trigonometric interpolation on the 24 Chebyshev subintervals.
 F defect(Field& field)const{
    F x=0;
    for(I u:angle){
       Vec d;
       auto q=at(u,&d);
       Mat A;
       Vec f=field.eval<false>(q,A);
       for(int i=0;i<4;i++)f[i]=f[i]-2*d[i]/h;
       x=max(x,linf(f));
    }
    return (norm(W)*(I(6)*x+I(7)*1e-15L)).b;
 }
 // Logarithmic maximum norm of the transformed Jacobian.
 F rate(Field& field,F R) const{
    Vec x=p[0];
    for(int i=0;i<4;i++){
       for(int k=1;k<=6;k++)x[i]=x[i]+sym(p[k][i].mag());
       x[i]=x[i]+sym((I(R)*norm(V[i])).b);
    }
    Mat J;
    field.eval<true>(x,J);
    auto B=mul(W,mul(J,V));
    F m=-1e50L;
    for(int i=0;i<4;i++){
       I b=B[i][i];
       for(int j=0;j<4;j++)if(i!=j)b=b+B[i][j].mag();
       m=max(m,b.b);
    }
    return m;
 }
};
Vec equilibrium(bool high){
    const Vec low{162378289859831.L,26382888293178.L,-142573356064541.L,30450905626363.L};
    const Vec hot{95296143883216.L,2678430842694.L,-80810045714443.L,2603798461660.L};
    Vec z=high?hot:low;
    for(I& x:z)x=x/1e14L;
    return z;
}
Vec physical(Vec z){
    return {4-z[0]/z[1],1/z[1],11-z[2]/z[3],1/z[3]};
}
Vec logit(Vec z){
    return {(4-z[0])/z[1],1/z[1],(11-z[2])/z[3],1/z[3]};
}
F dist(Vec a,Vec b){
    for(int i=0;i<4;i++)a[i]=a[i]-b[i];
    return linf(a);
}
// Same coordinates and radii as the local contraction proof, restricted to
// smaller concentric cubes for operation with arbitrary extra hold times.
F basin(Vec end, bool high, F restart){
    const Mat VL{{
       {-225569303,-964205902,383297305,425892730},
       {-17193970,-68462300,474484484,-374917227},
       {970908069,-255519314,-414743568,293538738},
       {-78488077,18159619,675229904,769342229}
    }};
    const Mat VH{{
       {757148830,-728198549,728277695,-720974267},
       {4772503,-53973327,-7942573,-4116209},
       {-653214728,681243807,685183738,-692941013},
       {3659429,-52159650,8471114,3451979}
    }};
    Mat B=high?VH:VL;
    for(auto& row:B)for(I& v:row)v=v/1e9L;
    Vec y=equilibrium(high),delta=logit(end),box=y;
    F rad=high?0x1p-30L:0x1p-32L;
    for(int j=0;j<4;j++){
       delta[j]=delta[j]-y[j];
       box[j]=box[j]+sym((I(rad)*norm(B[j])).b);
    }
    F r=linf(mul(inverse(B),delta));
    assert(r<rad);
    assert(dist(physical(box),physical(y))<restart);
    return r;
}
int main(){
 assert(fegetround()==FE_TONEAREST);
 ios::sync_with_stdio(false);cout<<setprecision(15);
 cin.tie(nullptr);
 Field field;
 Guide a;
 Mat last{};
 Vec center{0,2,0,1};
 F R=0;
 int n=0,v;F h;
 int step=0;
 const int biases[]={13,15,13,9,13};
 const int spans[]={30000,16000,1500000,10000,100000};
 F elapsed=0,peak=0;

 while(cin>>v>>h){
   assert(step<5&&v==biases[step]);
   assert(h>0&&h<=1024&&h*0x1p30L==floor(h*0x1p30L));
   elapsed+=h;
   assert(elapsed<=spans[step]);
   field.set(v);a.read(h);
   Vec delta=a.at(-1);
   for(int j=0;j<4;j++)delta[j]=delta[j]-center[j];
   I initial=I(linf(mul(a.W,delta)))+I(R)*norm(mul(a.W,last));
   F err=a.defect(field);
   F box=(initial*1.01L+I(2)*h*err+1e-14L).b;
   F m=0;
   bool valid=false;
   for(int k=0;k<10;k++){
     m=a.rate(field,box);
     if((I(m)*h).b>=1)break;
     R=((initial+I(h)*err)/(1-I(h)*m)).b;
     if(m<0){
       R=max(R,(I(err)/(-m)).b);
       R=min(R,(initial+I(h)*err).b);
     }
     if(R<box){valid=true;break;}
     box=hi(R*1.002L);
   }
   assert(initial.b<box&&box<.01L);
   n++;peak=max(peak,box);
   if(!valid||R>.01L)cerr<<n<<" t="<<elapsed<<" h="<<h<<" initial="<<initial.b<<" defect="<<err<<" rate="<<m<<" R="<<R<<endl;
   assert(valid&&R<.01L);
   last=a.V;center=a.at(1);
   if(elapsed==spans[step]){
      Vec end=center;
      for(int j=0;j<4;j++)end[j]=end[j]+sym((I(R)*norm(last[j])).b);
      cout<<"step "<<step<<" v "<<v<<" duration "<<int(elapsed)<<" pieces "<<n
          <<" max radius below "<<(1+floor((I(peak)*1e10L).b))<<" e-10"<<endl;
      if(v==13){
          bool high=step==2;
          auto y=equilibrium(high);
          F restart=high?0x1p-22L:0x1p-27L;
          F distance=basin(end,high,restart);
          cout<<"  transformed distance below "<<1+floor((I(distance)*1e13L).b)<<" e-13"<<endl;
          center=physical(y);last={};
          for(int j=0;j<4;j++)last[j][j]=1;
          R=restart;
      }
      ++step;elapsed=peak=0;n=0;
   }
 }
 assert(step==5);
 cout<<"cold initialization and repeatable low-high-low switch verified"<<endl;
}
