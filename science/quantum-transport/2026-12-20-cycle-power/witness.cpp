// Additional check at the exact operating controls.
#define NO_DRIVER
#include "gates.cpp"
void witness(I t){
  printf("common offset");t.print();puts("");
  Box b=project(t,t,I(102,103)/1000000000);
  for(int j=0;j<4;j++) b=contract(b,false);
  for(int k=0;k<4;k++)b[k]=b[k]+I(-1e-6,1e-6);
  b=contract(b,true);
  for(int j=0;j<4;j++) b=contract(b,false);
  assert(b[0].h<b[1].l && b[2].h<b[3].l);
  auto steady=evaluate(b,true);
  auto bare=evaluate(b);
  auto a1=direct(d,wD),a2=direct(d2,w2);
  I P=voltage*(I(102.66723209,102.66723241)/1000000000)+a1.P+a2.P;
  I Q=I(1274.83571104,1274.83571109)/1000000000+a1.Q+a2.Q;
  I gap=P-steady.power;
  printf("cycle power, heat, efficiency"); P.print();Q.print();(P/Q).print();
  printf("\nsteady power, heat");steady.power.print();steady.b[4].print();
  printf("\npower gap and fraction of cycle output");gap.print();(gap/P).print();
  printf("\nsteady probe-path power");bare.power.print();
  puts("");
  assert(P.l>decimal(.007429506452619).h && P.h<decimal(.007429506452622).l);
  assert(Q.l>decimal(.025077873563177).h && Q.h<decimal(.025077873563184).l);
  assert((P/Q).l>decimal(.296257433226).h && (P/Q).h<decimal(.296257433228).l);
  assert(steady.power.l>decimal(.007429506441697).h);
  if(t.h<0)assert(steady.b[4].h<Q.l);
  else assert(steady.b[4].l>Q.h);
  assert((gap/P).l>decimal(1.469e-9).h && (gap/P).h<decimal(1.471e-9).l);
}

int main(){
  witness(0);witness(decimal(-1e-7));
  I t(-1.00001e-7,0);
  Box b=project(t,t,I(102,103)/1000000000);
  for(int j=0;j<4;j++) b=contract(b,false);
  for(int k=0;k<4;k++)b[k]=b[k]+I(-1e-6,1e-6);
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
  a[4]=a[5]=decimal(-1e-7);
  z[4]=z[5]=0;
  for(int j=0;j<5;j++){a=contract(a,false);z=contract(z,false);}
  auto A=evaluate(a,true),Z=evaluate(z,true);
  assert(A.b[4].h<decimal(.025077873563177).l);
  assert(Z.b[4].l>decimal(.025077873563184).h);
  I range=Z.power+slope*t;
  printf("common slope and power range");slope.print();range.print();puts("");
  assert(range.l>decimal(.007429506441697).h);
}
