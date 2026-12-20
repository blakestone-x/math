// Additional check at the exact operating controls.
#define NO_DRIVER
#include "gates.cpp"
void witness(I t){
  printf("common offset");t.print();puts("");
  Box b=project(t,t,I(90,94)/1000000000);
  for(int j=0;j<4;j++) b=contract(b,false);
  for(int k=0;k<4;k++)b[k]=b[k]+I(-1e-6,1e-6);
  b=contract(b,true);
  for(int j=0;j<4;j++) b=contract(b,false);
  assert(b[0].h<b[1].l && b[2].h<b[3].l);
  auto steady=evaluate(b,true);
  auto bare=evaluate(b);
  auto a1=direct(d,wD),a2=direct(d2,w2);
  I P=voltage*(I(91.21639302,91.21639325)/1000000000)+a1.P+a2.P;
  I Q=I(1132.64878066,1132.64878089)/1000000000+a1.Q+a2.Q;
  I gap=P-steady.power;
  printf("cycle power, heat, efficiency"); P.print();Q.print();(P/Q).print();
  printf("\nsteady power, heat");steady.power.print();steady.b[4].print();
  printf("\npower gap and fraction of cycle output");gap.print();(gap/P).print();
  printf("\nsteady probe-path power");bare.power.print();
  puts("");
  assert(P.l>decimal(2.27771654455e-6).h && P.h<decimal(2.27771654482e-6).l);
  assert(Q.l>decimal(9.39641728804e-6).h && Q.h<decimal(9.39641728829e-6).l);
  assert((P/Q).l>decimal(.2424026599).h && (P/Q).h<decimal(.2424026600).l);
  assert(steady.power.l>decimal(2.27745662715e-6).h);
  assert(steady.b[4].l>Q.h && bare.power.h<0);
  assert((gap/P).l>decimal(.0001141131).h && (gap/P).h<decimal(.0001141133).l);
}

int main(){
  witness(0);
  I t(-.0010641,-.0010619);
  Box b=project(t,t,I(90,94)/1000000000);
  for(int j=0;j<4;j++)b=contract(b,false);
  for(int k=0;k<4;k++)b[k]=b[k]+I(-1e-5,1e-5);
  b=contract(b,true);
  assert(b[0].h<b[1].l && b[2].h<b[3].l);
  auto J=evaluate(b).M;
  I slope;
  for(int l=4;l<6;l++){
    Box rhs;
    for(int i=0;i<4;i++)rhs[i]=-J[i][l];
    Box u=solve4(J,rhs);
    for(auto q:u)assert(q.absmax()<4);
    slope=slope+derivative(b,u,l);
  }
  Box a=b,z=b;
  a[4]=a[5]=decimal(-.001064);
  z[4]=z[5]=decimal(-.001062);
  for(int j=0;j<5;j++){a=contract(a,false);z=contract(z,false);}
  auto A=evaluate(a,true),Z=evaluate(z,true);
  printf("steady endpoint heats");A.b[4].print();Z.b[4].print();puts("");
  I range=Z.power+slope*(t-z[4]);
  printf("common slope and power range");slope.print();range.print();puts("");
  assert(A.b[4].h<decimal(9.39641728804e-6).l);
  assert(Z.b[4].l>decimal(9.39641728829e-6).h);
  assert(range.l>decimal(2.2774560499e-6).h);
}
