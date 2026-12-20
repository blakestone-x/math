// Three distinct steady comparisons at verified settings.
#define NO_DRIVER
#include "gates.cpp"

int main(){
 auto a1=direct(d,wD),a2=direct(contacts[7].e,contacts[7].w);
 I P=voltage*(I(2.26371632,2.26371835)/1000000000)+a1.P+a2.P;
 I Q=I(27.97736185,27.97736388)/1000000000+a1.Q+a2.Q;
 assert(P.l>decimal(1.82188326e-9).h && P.h<decimal(1.82188439e-9).l);
 assert(Q.l>decimal(43.45644718e-9).h && Q.h<decimal(43.45644922e-9).l);
 assert((P/Q).l>decimal(.04192434).h && (P/Q).h<decimal(.04192438).l);
 printf("cycle power, heat, efficiency");P.print();Q.print();(P/Q).print();puts("");
 for(int mode=0;mode<3;mode++){
  I t=mode==0?I(0):mode==1?decimal(-.018068):I(-.0218516,-.0218504);
  I c=mode==0?I(0):mode==1?decimal(-.0201214):decimal(-.0235594);
  I X=mode==0?I(2.2992,2.2994):mode==1?I(2.2792,2.2794):I(2.2750,2.2752);
  Box b=project(t,c,X/1000000000);
  for(int j=0;j<4;j++)b=contract(b,false);
  for(int k=0;k<4;k++)b[k]=b[k]+I(-1e-4,1e-4);
  b=contract(b,true);
  assert(b[0].h<b[1].l && b[2].h<b[3].l);
  if(mode<2){
    for(int j=0;j<4;j++)b=contract(b,false);
    auto v=evaluate(b,true);
    if(mode==1)assert(v.power.l>decimal(1.8027162478e-9).h);
    if(mode==0)assert(((P-v.power)/P).l>decimal(.01073348).h && ((P-v.power)/P).h<decimal(.01073411).l);
    printf("steady %d power, heat, shortfall",mode);v.power.print();v.b[4].print();((P-v.power)/P).print();puts("");
    continue;
  }
  auto J=evaluate(b).M;
  Box rhs;
  for(int i=0;i<4;i++)rhs[i]=-J[i][4];
  Box u=solve4(J,rhs);
  for(auto q:u)assert(q.absmax()<10);
  I slope=derivative(b,u,4);
  Box l=b,r=b;
  l[4]=decimal(-.0218515);r[4]=decimal(-.0218505);
  for(int j=0;j<5;j++){l=contract(l,false);r=contract(r,false);}
  auto L=evaluate(l,true),R=evaluate(r,true);
  printf("steady endpoint heats");L.b[4].print();R.b[4].print();puts("");
  I range=R.power+slope*(t-r[4]);
  assert(L.b[4].h<Q.l && Q.h<R.b[4].l);
  assert(range.l>decimal(1.8027063959e-9).h);
  printf("hot derivative, power range, shortfall");slope.print();range.print();((P-range)/P).print();puts("");
 }
}
