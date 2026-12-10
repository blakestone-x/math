#include <cstdio>
#include <cassert>
#include <cstdlib>
#include <array>
#include <algorithm>
using namespace std;int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):32;FILE*fo[256];assert(n>0&&n<=256);for(int i=0;i<n;i++){char t[40];sprintf(t,"shard.%03d",i);fo[i]=fopen(t,"w");assert(fo[i]);}char line[200];while(fgets(line,sizeof(line),stdin)){array<int,9>a{},d{};assert(sscanf(line,"HALF: %d %d %d %d %d %d %d %d %d",&a[0],&a[1],&a[2],&a[3],&a[4],&a[5],&a[6],&a[7],&a[8])==9);int R[9]={},B[9]={};for(int i=0;i<9;i++)for(int j=i+1;j<9;j++){int x=a[i]^a[j];int h=__builtin_popcount((x|x>>1)&1365);if(h==4)R[i]++,R[j]++;if(h==6)B[i]++,B[j]++;}for(int i=0;i<9;i++)d[i]=9*min(R[i],B[i])+max(R[i],B[i]);sort(d.begin(),d.end());unsigned hash=0;for(int v:d)hash=103u*hash+(v+1);hash=(hash^(hash>>16))*0x85ebca6bu;fputs(line,fo[hash%n]);}for(int i=0;i<n;i++)fclose(fo[i]);}
