#include <immintrin.h>
#include <algorithm>
#include <cstdio>
#include <cmath>
#include <cstdlib>
#include <cstdint>
using namespace std;

using byte1 = signed char;
uint64_t state;
unsigned rng(){state^=state<<7; state^=state>>9; return (state*0x9e3779b97f4a7c15ull)>>32;}
unsigned randindex(int upper){ return uint64_t(rng())*upper>>32; }
const int len=256;
template<int m> void attempt(int n,int T,int cycle) {
   int N=n*2;
   byte1 buf[4*len]={},buf2[4*len]={},*x=buf+2*len,*yr=buf2+2*len;
   alignas(64) byte1 diff[m*2]={},tmp[m*2]={};

   int low=999;
   int ones[256],zeros[256];
   for(int i=0;i<N;i++) x[i]=i>=n/2&&i<n+n/2;
   int kedge= (14+randindex(9))*n/100, kcenter=randindex(15)*n/100;
   for(int i=0;i<n*4;i++){
      int a=randindex(n),b=randindex(n);
      if(b>=n/2)b+=n;
      if(abs(a+n/2-n)>=kcenter && min(b,N-1-b)>=kedge)swap(x[a+n/2],x[b]);
   }
   int l=0,r=0;
   for (int i=0;i<N;i++) {
     yr[-i]=!x[i];
     if (min(i,N-1-i)<kedge || abs(i-n)<kcenter) continue;
     if(x[i])ones[l++]=i;else zeros[r++]=i;
   }
   for(int k=-m;k<m;k++){
     int c=0;for(int i=0;i<N;i++) c+=x[i]*yr[k-i];
     diff[m+k]=c-T;
   }
   int score=1000000;
   int bias = (cycle%3==0?0:cycle%3==1?1:2);
   int tmax=cycle%2?26000:60000;
   double temp=48., decay=exp(-3.25/tmax);
   double thresh[1024]; for(int i=0;i<1024;i++)thresh[i]=-log((randindex(1<<28)+.5)/(1<<28));
   __m512i z = _mm512_setzero_si512();
   for(int j=0;j<tmax;j++) {
      temp*=decay;
      int a=randindex(l),b=randindex(r);
      int p=ones[a],q=zeros[b];
      for(int i=0;i<2*m;i+=64) {
         __m512i a=_mm512_loadu_si512(yr+i-m-p), b=_mm512_loadu_si512(yr+i-m-q),
              c=_mm512_loadu_si512(x+p+i-m), d=_mm512_loadu_si512(x+q+i-m),
              e=_mm512_load_si512(diff+i);
         _mm512_store_si512(tmp+i,_mm512_add_epi8(e,_mm512_add_epi8(_mm512_sub_epi8(b,a),_mm512_sub_epi8(c,d))));
      }
      if(abs(p-q)<m){tmp[m+p-q]++;tmp[m+q-p]++;}else if(abs(p-q)==m)tmp[0]++;tmp[m]-=2;
      __m512i sq=z;
      int sat=0;
      for(int i=0;i<2*m;i+=64){
         __m512i y=_mm512_load_si512(tmp+i);
         __m512i pos=_mm512_max_epi8(y,z);
         sq=_mm512_dpbusd_epi32(sq,pos,pos);
         sat+=__builtin_popcountll(_mm512_cmpge_epi8_mask(y,z));
      }
      int orig=_mm512_reduce_add_epi32(sq);
      int energy=16*orig+bias*sat; if(energy<=score || score+temp*thresh[j&1023]>=energy){
        copy(tmp,tmp+2*m,diff);
        swap(x[p],x[q]);swap(yr[-p],yr[-q]);swap(ones[a],zeros[b]);
        score=energy;
        if(orig<low){
         low=orig;
         if(low<=2){printf("n=%d T=%d e=%d cycle=%d it=%d ",n,T,low,cycle,j);for(int i=0;i<N;i++)putchar(48+x[i]);puts("");fflush(stdout);}
         if(low==0) {
              int actual=0;
              for(int k=-N;k<=N;++k){
               int c=0;for(int i=0;i<N;i++) c+=x[i]*yr[k-i];
               actual=max(actual,c);
              }
              if(actual<=T)exit(0);
             }
        }
      }
   }
   if(cycle%5000==0) fprintf(stderr,"n=%d cycle=%d low=%d\n",n,cycle,low);
}
int main(int argc,char **argv){
 if (argc < 4) {
   fprintf(stderr, "usage: ./search N TARGET RESTARTS [SEED]\n");
   return 2;
 }
 int n=atoi(argv[1]),target=atoi(argv[2]);
 if(n<12 || n>121 || target<1 || target>n || atoi(argv[3])<1) return 2;
 state=(argc>4?atoi(argv[4]):3123)+n+target;
 for(int r=0;r<atoi(argv[3]);r++) {
   if(n<70)attempt<96>(n,target,r);else attempt<128>(n,target,r);
 }
}
