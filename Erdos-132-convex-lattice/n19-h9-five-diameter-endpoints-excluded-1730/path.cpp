#include "bounds.hpp"

I c(I x){return rt(1-sq(x)*half*half);}
long long leaves,opens,nodes;
int mode;
bool bad(I *v,int n){
 for(int i=0;i<n;i++)if(!clip(v[i],T,S))return true;
 return ranktest(I(T,S/12),v,n);
}
bool second(V *A,I *v,int n,V r,I D,V F,V W,I h,int k){
 nodes++;
 V U=A[2]+turn(r,-h); // site 7
 int m=n;
 for(int i=0;i<7;i++)if(i!=2)v[m++]=i==4?sq(D-1)+D*sq(h):norm(U-A[i]);
 v[m++]=norm(U-W);
 if(bad(v,m))return false;
 I a=rt(sq(D-1)+D*sq(h));
 if(!clip(a,S/128,S))return false;
 V R=(A[4]-U)*(I(1)/a);
 if(!clip(R.x,-S,S)||!clip(R.y,-S,S))return false;
 V X=(A[4]+U)*half+rot(R)*c(a);
 for(int i=0;i<7;i++)if(i!=4)v[m++]=norm(X-A[i]);
 v[m++]=norm(X-F);
 I j=norm(X-W),l=norm(U-F);
 if(!(j.l<=S&&S<=j.r)&&!(l.l<=S&&S<=l.r))return false;
 if(bad(v,m))return false;
 if(!k)return true;
 L z=(h.l+h.r)/2;
 return second(A,v,n,r,D,F,W,I(h.l,z),k-1)||second(A,v,n,r,D,F,W,I(z,h.r),k-1);
}
bool ext(V *A,I *v,int n,V r,I D,I h,int k){
 nodes++;
 V F=A[0]+turn(r,h); // site 4
 int m=n;
 for(int i=1;i<=7;i++)if(i!=mode)v[m++]=i==3?sq(D-1)+D*sq(h):norm(F-A[i]);
 if(bad(v,m))return false;
 I a=rt(sq(D-1)+D*sq(h));
 if(!clip(a,S/128,S))return false;
 V R=(A[3]-F)*(I(1)/a);
 if(!clip(R.x,-S,S)||!clip(R.y,-S,S))return false;
 V W=(A[3]+F)*half-rot(R)*c(a);
 for(int i=0;i<=7;i++)if((!mode||i!=mode)&&i!=3)v[m++]=norm(W-A[i]);
 if(bad(v,m))return false;
 if(!k)return mode!=7||second(A,v,m,(A[4]-A[2])*(I(1)/D),D,F,W,I(0,S),14);
 L z=(h.l+h.r)/2;
 return ext(A,v,n,r,D,I(h.l,z),k-1)||ext(A,v,n,r,D,I(z,h.r),k-1);
}
bool test(I x,I y,I z,int d){
 if(mode!=0)z=y;
 I s=2*x*y*(c(x)*c(y)-x*y*half*half);
 if(!clip(s,0,7*S/16))return false;
 I D=rt(I(1)/(1-s)),p=sq(D)-1;
 I a=D*x,b=D*y,l=D*z;
 if(!clip(a,S/128,S)||!clip(b,S/128,S)||!clip(l,S/128,S))return false;
 I v[48]={sq(a),sq(b),sq(l)};
 int n=3;
 if(!mode)v[n++]=sq(D)*(1-2*x*z*(c(x)*c(z)-x*z*half*half));
 V E={1,0},r=turn(E,y),q=turn(E,-x),t=turn(q,-z);
 V A[8]={(E-r)*D,{},(q-t)*D,E*D,q*D};
 v[n++]=norm(A[0]-A[2]);
 if(bad(v,n))return false;
 auto w=[&](I f,I h){return p/(D*c(f)+c(h));};
 I g=w(x,a),u=w(y,b),j=w(z,l);
 A[5]=A[3]-V{c(y),y*half}*u;
 A[6]=A[4]-V{q.x*c(z)+q.y*z*half,q.y*c(z)-q.x*z*half}*j;
 A[7]=V{c(x),-x*half}*g;
 for(int i=5;i<8;i++)if(i!=mode){
   v[n++]=sq(i==5?u:i==6?j:g);
   for(int k=0;k<i;k++){
     if(k==mode&&mode)continue;
     if((i==5&&(k==0||k==1||k==3))||(i==6&&(k==1||k==2||k==4))||(i==7&&(k==3||k==4||k==1)))continue;
     v[n++]=norm(A[i]-A[k]);
   }
 }
 if(bad(v,n))return false;
 if(d<6)return true;
 return ext(A,v,n,r,D,I(0,S),d+2);
}
void go(I x,I y,I z,int d){
 if(!test(x,y,z,d)){leaves++;return;}
 if(d==20){if(opens++<3){printf("open %.7f %.7f %.7f\n",x.l/double(S),y.l/double(S),z.l/double(S));}return;}
 auto hal=[](I a){L m=(a.l+a.r)/2;return vector<I>{I(a.l,m),I(m,a.r)};};
 for(I u:hal(x))for(I v:hal(y))for(I w:(mode?vector<I>{z}:hal(z)))go(u,v,w,d+1);
}
int main(){
 for(mode=7;mode>=0;mode--){
  if(mode>0&&mode<5)continue;
  leaves=opens=nodes=0;
  I z(0,S);go(z,z,z,0);
  printf("mode %d leaves %lld open %lld nodes %lld\n",mode,leaves,opens,nodes);fflush(stdout);assert(!opens);
 }
}
