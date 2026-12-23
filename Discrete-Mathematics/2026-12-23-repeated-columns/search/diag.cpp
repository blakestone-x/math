// Odd functions on n=2p-1 columns. The zero column has the two slots +/-a.
// Reject a branch if any nonzero column has already spent its duplicate budget.
#include <iostream>
#include <cstdlib>
#include <vector>
#include <algorithm>
using namespace std;
constexpr int M=128;
int n,p,a,F[M],mult[M][M],dup[M],diags[M];
long long nodes,hits;
vector<int> ord;
bool check(int s,int z,int delta){
    if(!s)return true;
    if(s>=p){s=n-s;z=(p-z)%p;}
    if(delta>0)dup[s]+=(mult[s][z]++>0);
    else dup[s]-=(--mult[s][z]>0);
    return dup[s]<=1;
}
int extend(int x,int t,int delta){
    bool ok=true;
    int y=F[x];
    ok&=check(x,(y+a)%p,delta);
    ok&=check(x,(y+p-a)%p,delta);
    ok&=check(2*x,2*y%p,delta);
    for(int i=0;i<t;i++){
        int j=ord[i],w=F[j];
        ok&=check((x+j)%n,(y+w)%p,delta);
        ok&=check((x+n-j)%n,(y+p-w)%p,delta);
    }
    return ok;
}
void search(int k){
    nodes++;
    if(k==p-1){
        hits++;
        int h=0;
        for(int i=1;i<p;i++)h+=(mult[2*i<p?2*i:n-2*i][(2*i<p?2*F[i]:2*p-2*F[i])%p]==1);
        diags[h]++;
        if(hits==1){cout<<" example "<<a<<" /";for(int i=1;i<p;i++)cout<<" "<<F[i];cout<<"\n";}
        return;
    }
    int x=ord[k];
    for(int y=0;y<p;y++){
        F[x]=y;
        if(extend(x,k,1))search(k+1);
        extend(x,k,-1);
    }
}
int main(int argc,char** argv){
    int stop=argc>1?atoi(argv[1]):10;
    if(stop>=M/2)return 1;
    for(p=2;p<=stop;p++){
        n=2*p-1;
        nodes=hits=0;
        fill(diags,diags+M,0);
        ord.clear();
        for(int i=1;i<p;i++)ord.push_back(i);
        for(a=1;a<=p;a++)if(p%a==0)search(0);
        cout<<"p "<<p<<" nodes "<<nodes<<" hits "<<hits<<" unique-diagonal rows (up to sign)";
        for(int i=0;i<p;i++)if(diags[i])cout<<" "<<i<<"="<<diags[i];
        cout<<endl;
    }
}
