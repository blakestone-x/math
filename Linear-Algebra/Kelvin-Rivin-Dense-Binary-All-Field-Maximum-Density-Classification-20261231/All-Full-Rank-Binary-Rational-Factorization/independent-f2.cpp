#include <array>
#include <iostream>
#include <cassert>
#include <vector>
using namespace std;
int rank2(int a){array<int,4> b;for(int i=0;i<4;++i)b[i]=a>>(4*i)&15;int r=0;for(int j=0;j<4;++j){int p=r;while(p<4&&!(b[p]>>j&1))++p;if(p==4)continue;swap(b[r],b[p]);for(int i=r+1;i<4;++i)if(b[i]>>j&1)b[i]^=b[r];++r;}return r;}
int main(){vector<int>L,H;vector<bool>covered(65536);for(int a=0;a<65536;++a){int r=rank2(a);if(r<=2)L.push_back(a);if(r==4)H.push_back(a);}long long checks=0;for(int a:L)for(int b:L){covered[a&b]=true;++checks;}int misses=0;for(int a:H)misses+=!covered[a];cout<<"low="<<L.size()<<" full="<<H.size()<<" pairs="<<checks<<" misses="<<misses<<" PASS\n";assert(L.size()==7576&&H.size()==20160&&checks==57395776&&misses==5304);}
