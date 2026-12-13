#include <array>
#include "bounds.hpp"

I c(I x){return rt(1-sq(x)*half*half);}
long long opens,leaves;
bool test(I a,I b,I d){
 V x[9];
 x[2]={0,0};x[8]={a,0};x[5]={a*half,c(a)};
 x[6]=turn(x[5],-b);
 x[4]=x[8]+turn(x[5]-x[8],d);
 auto right=[&](int i,int j,int k){
  V v=x[j]-x[i]; I l2=norm(v);
  if(!clip(l2,T,S))return false;
  I s=I(1)/rt(l2);v=v*s;
  if(!clip(v.x,-S,S)||!clip(v.y,-S,S))return false;
  x[k]=(x[i]+x[j])*half-rot(v)*rt(1-l2*half*half);
  return true;
 };
 if(!right(6,8,3)||!right(2,4,7))return false;
 I p=norm(x[3]-x[7])-1;
 if(!clip(p,0,S))return false;
 auto place=[&](int i,int j,I z,int sign){
  V v=(x[5]-x[i])*(I(1)/z);
  if(!clip(v.x,-S,S)||!clip(v.y,-S,S))return false;
  I f=(sq(z)-p)/(2*z);
  if(!clip(f,-S,S))return false;
  x[j]=x[i]+v*f+rot(v)*(sign*rt(1-sq(f)));
  return true;
 };
 if(!place(4,0,d,-1)||!place(6,1,b,1))return false;
 I low[25]={sq(a),sq(b),sq(d)};int n=3;
 for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){
  switch(10*i+j){
   case 5:case 15:case 37:case 4:case 16:case 25:case 26:case 27:
   case 36:case 38:case 47:case 48:case 58:case 28:case 45:case 56:continue;
  }
  I z=norm(x[i]-x[j]);
  if(!clip(z,T,S))return false;
  low[n++]=z;
 }
 assert(n==23);
 if(ranktest(I(T,S/16),low,n))return false;
 sort(low,low+n,[](I u,I v){return u.r<v.r;});
 I rank[7];int k=0;
 for(int i=0;i<n;i++)if(!k||rank[k-1].r<low[i].l){if(k==7)return false;rank[k++]=low[i];}
 if(k==7){
  int possible=0;
  for(I r:rank)for(I t:rank){
   I z=(r-t+sq(a))/(2*a),y=rt(r-sq(z));
   if(sq(z).l>r.r)continue;
   for(int sign:{-1,1}){
    V u{z,sign*y};
    bool good=true;
    for(int j:{0,1,3,4,5,6,7}){
      I q=norm(u-x[j]);bool ok=(j!=4&&j!=6&&q.l<=S&&q.r>=S);
      for(I h:rank)ok|=(q.l<=h.r&&q.r>=h.l);
      if(!ok){good=false;break;}
    }
    if(good){
     if((sq(I(y.r-y.l,y.r-y.l))+sq(I(z.r-z.l,z.r-z.l))).r>=rank[0].l)return true;
     if(++possible>=10)return true;
    }
   }
  }
  return false;
 }
 return true;
}
void go(I a,I b,I d,int k){
 if(!test(a,b,d)){leaves++;return;}
 if(k==17){
  if(opens++<3){printf("open %.6f %.6f %.6f\n",a.l/double(S),b.l/double(S),d.l/double(S));}return;
 }
 auto halves=[](I z){L m=(z.l+z.r)/2;return array<I,2>{I(z.l,m),I(m,z.r)};};
 for(I x:halves(a))for(I y:halves(b))for(I z:halves(d))go(x,y,z,k+1);
}
int main(){
 I unit(S/128,S);
 go(unit,unit,unit,0);
 printf("leaf %lld open %lld\n",leaves,opens);assert(!opens);
}
