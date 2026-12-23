// Four congruence classes, with an arbitrary transversal in class 1.
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
using namespace std;
const int Q=2048;
int t,w,n,a[48],D[Q],S[Q],dd[48],ss[48],yes;
long long nodes;
bool add(int x,int k,int delta){
    bool ok=true;
    for(int i=0;i<k;i++){
        int l=(x-a[i]+n)%n;
        int r=n-l;
        for(int y:{l,r}){
            int& cnt=dd[y%t];
            if(delta==1) cnt+=D[y]++>0;
            else cnt-=--D[y]>0;
            ok&=cnt<=t-w;
        }
        int s=(x+a[i])%n;
        int z=n-1-s;
        // s and its mirror z must be in different classes or different
        // positions of the same class. Keep track of all occupied slots.
        for(int y:{s,z}){
            int& cnt=ss[y%t];
            if(delta==1)cnt+=S[y]++>0;
            else cnt-=--S[y]>0;
            ok&=cnt<=t-1-w;
        }
    }
    return ok;
}
void search(int k){
    nodes++;
    if(k==t){
        for(int j=0;j<n;j++){
            assert(S[j]>0);
            assert(j%t==0 || D[j]>0);
        }
        yes=1;
        cout<<"hit";
        for(int i=0;i<t;i++)cout<<" "<<a[i];
        cout<<endl;return;
    }
    for(int i=k;i<n && !yes;i+=t){
        a[k]=i;
        if(add(i,k,1))search(k+1);
        add(i,k,-1);
    }
}
int main(int argc,char**argv){
    if(argc!=3)return 1;
    t=atoi(argv[1]);w=atoi(argv[2]);
    if(t<2||t>40||w<1||w>=t)return 2;
    n=t*w;
    search(0);
    cout<<"t "<<t<<" w "<<w<<" nodes "<<nodes<<" hit "<<yes<<endl;
}
