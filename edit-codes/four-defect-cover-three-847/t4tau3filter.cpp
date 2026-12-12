#include <cstdio>
#include <algorithm>
#include <cstring>
using namespace std;
int main(){int cnt[10][10]={},k=0;char l[200];while(fgets(l,sizeof(l),stdin)){int a[9],idx=0;
if(sscanf(l,"HALF: %d %d %d %d %d %d %d %d %d%n",a,a+1,a+2,a+3,a+4,a+5,a+6,a+7,a+8,&idx)!=9)return 2;
int E[8],ne=0,active=0,r=0,b=0;for(int i=0;i<9;i++)for(int j=0;j<i;j++){int v=a[i]^a[j];int h=__builtin_popcount((v|v>>1)&0x555);if(h==5)continue;if(ne==8||h<4||h>6)return 3;int e=(1<<i)|(1<<j);E[ne++]=e;active|=e;r+=(h==4);b+=(h==6);}
if(r!=4||b!=4)return 4;int tau=4;for(int c=1;c<512;c++){int p=__builtin_popcount(c);if(p>=tau)continue;bool ok=1;for(int e:E)if(!(e&c)){ok=0;break;}if(ok)tau=p;}if(tau>3)return 5;cnt[tau][__builtin_popcount(active)]++;k++;if(tau==3&&__builtin_popcount(active)>=7)fputs(l,stdout);}
fprintf(stderr,"raw %d\n",k);for(int t=0;t<=3;t++)for(int a=0;a<=9;a++)if(cnt[t][a])fprintf(stderr,"cover %d active %d classes %d\n",t,a,cnt[t][a]);}
