#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int addT[8][8],mulT[8][8]; int sizeR;
int code(array<int,4>a){return ((a[0]*sizeR+a[1])*sizeR+a[2])*sizeR+a[3];}
array<int,4> dec(int x){array<int,4>a;for(int j=3;j>=0;--j){a[j]=x%sizeR;x/=sizeR;}return a;}
int rankmod(array<int,4>a){int d=((a[0]&1)*(a[3]&1))^((a[1]&1)*(a[2]&1));return d?2:((a[0]|a[1]|a[2]|a[3])&1)?1:0;}
array<int,4> prod(array<int,4>a,array<int,4>b){return {addT[mulT[a[0]][b[0]]][mulT[a[1]][b[2]]],addT[mulT[a[0]][b[1]]][mulT[a[1]][b[3]]],addT[mulT[a[2]][b[0]]][mulT[a[3]][b[2]]],addT[mulT[a[2]][b[1]]][mulT[a[3]][b[3]]]};}
bool stable0(array<int,4>a,int e){int is=0;for(int v=1;v<4;++v){int span=1;for(int l=1;l<=e;++l){int y=(((a[0]>>l)&1)*(v&1))^(((a[1]>>l)&1)*((v>>1)&1));int z=(((a[2]>>l)&1)*(v&1))^(((a[3]>>l)&1)*((v>>1)&1));int u=y+2*z;int more=0;for(int j=0;j<4;++j)if(span>>j&1)more|=1<<(j^u);span|=more;}if(span!=15)return false;is|=span;}return is==15;}
bool expectedPrime(array<int,4>a,int e){int r=rankmod(a);if(r==2)return false;if(r==0)return stable0(a,e);for(int i=0;i<2;++i)for(int j=0;j<2;++j)if(a[2*i+j]&1){int x=a[2*i+j], b=a[2*i+1-j],c=a[2*(1-i)+j],d=a[2*(1-i)+1-j],inv=-1;for(int u=0;u<sizeR;++u)if(mulT[x][u]==1)inv=u;assert(inv>=0);return d!=mulT[mulT[c][inv]][b];}assert(false);return false;}
void run(int e,bool mixed){sizeR=1<<(e+1);for(int a=0;a<sizeR;++a)for(int b=0;b<sizeR;++b){if(!mixed){addT[a][b]=a^b;mulT[a][b]=((a&1)&(b&1))^((a&1)?(b&~1):0)^((b&1)?(a&~1):0);}else{addT[a][b]=((a+b)&3)^((a^b)&4);mulT[a][b]=((a*b)&3)^((a&1)?(b&4):0)^((b&1)?(a&4):0);}}
int N=sizeR*sizeR*sizeR*sizeR;vector<array<int,4>> non;vector<bool> nonPrime(N,false);for(int i=0;i<N;++i){auto a=dec(i);if(rankmod(a)<2)non.push_back(a);}
long long tests=0;for(auto a:non)for(auto b:non){nonPrime[code(prod(a,b))]=true;++tests;}
int counts[2]={0,0};for(auto a:non){bool p=!nonPrime[code(a)],q=expectedPrime(a,e);assert(p==q);if(p)++counts[rankmod(a)];}
cout<<"e="<<e<<" mixed="<<mixed<<" all="<<N<<" nonunits="<<non.size()<<" products="<<tests<<" prime rank0="<<counts[0]<<" rank1="<<counts[1]<<" PASS\n";}
int main(){run(1,false);run(1,true);run(2,false);run(2,true);}
