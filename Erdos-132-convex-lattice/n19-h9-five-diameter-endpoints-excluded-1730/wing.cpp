#include "bounds.hpp"

I c(I x){return rt(1-sq(x)*half*half);}
long long leaves,opens,nodes;
int mode;
bool bad(I *v,int n){
 for(int i=0;i<n;i++)if(!clip(v[i],T,S))return true;
 return ranktest(I(T,S/12),v,n);
}
bool ext(V *A,I *v,int n,I D,I h,int k){
 nodes++;
 int l=mode==4?0:2,r=mode==4?3:4;
 int sign=(mode==1||mode==4)?-1:1;
 V R=(A[r]-A[l])*(I(1)/D);
 V U=A[l]+turn(R,sign*h);
 int m=n;
 for(int i=0;i<7;i++)if(i!=l&&(mode<5||i!=mode))v[m++]=i==r?sq(D-1)+D*sq(h):norm(U-A[i]);
 if(bad(v,m))return false;
 I a=rt(sq(D-1)+D*sq(h));
 if(!clip(a,S/128,S))return false;
 V Y=(U-A[r])*(I(1)/a);
 if(!clip(Y.x,-S,S)||!clip(Y.y,-S,S))return false;
 V X=(U+A[r])*half+rot(Y)*(sign*c(a));
 for(int i=0;i<7;i++)if(i!=r&&(mode<5||i!=mode))v[m++]=norm(X-A[i]);
 if(bad(v,m))return false;
 if(!k)return true;
 L z=(h.l+h.r)/2;
 return ext(A,v,n,D,I(h.l,z),k-1)||ext(A,v,n,D,I(z,h.r),k-1);
}
struct R{I deficit,sin,M;};
R ang(I a,I b,I u){
 I i=(a-u*b)/2,f=rt(1-sq(i)),j=u*b/2,d=a/2;
 I t=(d+i)/(c(a)+f),M=(1+sq(t))/4;
 return {u*b*u*b*M/2,j*(c(a)+d*t),M};
}
bool test(I a,I b,I u,I t,int d){
 I p=u*a*b;
 if(!clip(p,0,7*S/9+1))return false;
 I D=rt(1+p);
 I i=(a-u*b)/2,A0=(b-u*a)/2,g=rt(1-sq(i)),k=rt(1-sq(A0));
 auto sx=ang(a,b,u),sy=ang(b,a,u);
 V X{sx.deficit,sx.sin},Y{1-sy.deficit,sy.sin};
 V B{1,0},P{1-a*i,a*g},F{b*A0,b*k},Q{};
 V A[7]={{},B,P,F,Q,X,Y};
 I v[45]={sq(a),sq(b)};
 int n=2;
 if(mode!=5){v[n++]=sq(u*b)*sx.M;v[n++]=norm(X-F);}
 if(mode!=6){v[n++]=sq(u*a)*sy.M;v[n++]=norm(P-Y);}
 if(mode<2)v[n++]=norm(P-F);
 if(mode!=5&&mode!=6)v[n++]=norm(X-Y);
 if(bad(v,n))return false;
 if(mode==1){swap(A[1],A[2]);swap(A[3],A[4]);}
 A[0]=A[3]+turn(A[1]-A[3],mode==1?t:-t);
 for(int w=1;w<7;w++)if(w!=3&&(mode<5||w!=mode))v[n++]=w==1?sq(D*t):norm(A[0]-A[w]);
 if(bad(v,n))return false;
 if(d<5)return true;
 return ext(A,v,n,D,I(0,S),d+2);
}
void go(I a,I b,I u,I t,int d){
 if(!test(a,b,u,t,d)){leaves++;return;}
 if(d==14){if(opens++<3){printf("open %.6f %.6f %.6f %.6f\n",a.l/double(S),b.l/double(S),u.l/double(S),t.l/double(S));}return;}
 auto split=[](I w){L r=(w.l+w.r)/2;return vector<I>{I(w.l,r),I(r,w.r)};};
 for(I x:split(a))for(I y:split(b))for(I z:(mode>=2?vector<I>{u}:split(u)))for(I h:split(t))go(x,y,z,h,d+1);
}
int main(){
 for(mode=6;mode>=0;mode--){
   if(mode==2||mode==3)continue;
   leaves=opens=nodes=0;
   I z(0,S),a(S/128,S);
   go(a,a,mode>=2?I(1):z,z,0);
   printf("mode %d leaves %lld open %lld nodes %lld\n",mode,leaves,opens,nodes);fflush(stdout);assert(!opens);
 }
}
