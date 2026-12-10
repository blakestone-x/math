#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#define main enum_main
#include "tau3sym.cpp"
#undef main
#pragma GCC diagnostic pop
int scalar(int a,int b){
 int v[7],w[7];for(int j=0;j<7;j++)v[j]=j;
 for(int i=0;i<6;i++){w[0]=i+1;for(int j=0;j<6;j++)w[j+1]=min({v[j+1]+1,w[j]+1,v[j]+(word[a][i]!=word[b][j])});
 for(int j=0;j<7;j++)v[j]=w[j];}
 return v[6];}
int main(){init();long long n=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++){if(ed(a,b)!=scalar(a,b))return 1;++n;}
 printf("Bit-parallel and scalar edit algorithms agree on %lld distinct halfword pairs.\n",n);}
