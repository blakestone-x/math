// Deterministic ordered four-event stress test. C++17 stdlib only.
// Each row is one marked order. The other markers count as events in every interval.
// Strict comparisons on all ranks. Ties cause an explicit failure.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <iomanip>
#include <iostream>
#include <random>
#include <array>
#include <vector>
using namespace std;
struct Point{ double u,v,w; };
bool below(Point a,Point b,int k){
    return a.u<b.u&&a.v<b.v&&(k==2||a.w<b.w);
}
struct Rank{ int v,w; };
struct CDQ{
    const vector<Rank>& x;
    vector<int> bit,f,ids,buf;
    explicit CDQ(const vector<Rank>& a) : x(a),bit(a.size()+1),f(a.size(),1),ids(a.size()),buf(a.size()){}
    // Solve first half, transfer to second using sorted v and prefix maxima in w,
    // solve second half. Sorting acts only on index arrays.
    void go(int l,int r) {
        if(r-l<=1)return;
        int m=(l+r)/2;go(l,m);
        auto cmp=[&](int a,int b){return x[a].v<x[b].v;};
        sort(ids.begin()+m,ids.begin()+r,cmp);
        int left=l;
        for(int h=m;h<r;h++){
            int b=ids[h];
            while(left<m&&cmp(ids[left],b)){
                int a=ids[left++];
                for(int j=x[a].w;j<(int)bit.size();j+=j&-j)bit[j]=max(bit[j],f[a]);
            }
            for(int j=x[b].w-1;j>0;j-=j&-j)f[b]=max(f[b],bit[j]+1);
        }
        for(int i=l;i<left;i++)for(int j=x[ids[i]].w;j<(int)bit.size();j+=j&-j)bit[j]=0;
        for(int i=m;i<r;i++)ids[i]=i;
        go(m,r);
        merge(ids.begin()+l,ids.begin()+m,ids.begin()+m,ids.begin()+r,buf.begin()+l,cmp);
        copy(buf.begin()+l,buf.begin()+r,ids.begin()+l);
    }
    int result(){for(int i=0;i<(int)x.size();i++)ids[i]=i;go(0,x.size());return x.empty()?0:*max_element(f.begin(),f.end());}
};
int height(const vector<Point>& a,int k,Point p,Point q,bool check) {
    vector<Point> y;
    for(auto z:a) if(below(p,z,k)&&below(z,q,k)) y.push_back(z);
    vector<double> vs,ws;
    for(auto z:y){vs.push_back(z.v);ws.push_back(z.w);}
    sort(vs.begin(),vs.end());sort(ws.begin(),ws.end());
    assert(adjacent_find(vs.begin(),vs.end())==vs.end());
    assert(k==2||adjacent_find(ws.begin(),ws.end())==ws.end());
    int h=0;
    if(k==2){
        vector<double> v;
        for(auto z:y){auto it=lower_bound(v.begin(),v.end(),z.v);if(it==v.end())v.push_back(z.v);else *it=z.v;}
        h=(int)v.size();
    }else{
        vector<Rank> x;
        for(auto z:y)x.push_back({int(lower_bound(vs.begin(),vs.end(),z.v)-vs.begin()+1),int(lower_bound(ws.begin(),ws.end(),z.w)-ws.begin()+1)});
        h=CDQ(x).result();
    }
    if(check){
        vector<int> d(y.size(),1);int ref=0;
        for(int i=0;i<(int)y.size();i++){
          for(int j=0;j<i;j++) if(below(y[j],y[i],k)) d[i]=max(d[i],d[j]+1);
          ref=max(ref,d[i]);
        }
        assert(ref==h);
    }
    return h+1;
}
void run(int n,int reps,int k,double s,bool check) {
    mt19937_64 rng(8191ULL+8743ULL*k+997ULL*n);
    auto sample=[&](){return double(rng()>>11)*0x1.0p-53;};
    const Point a{0,0,0},b{.5-s,s,s},c{.5+s,1-s,1-s},d{1,1,1};
    for(int t=0;t<reps;++t){
        vector<Point> x{b,c};
        for(int i=0;i<n;i++)x.push_back({sample(),sample(),sample()});
        sort(x.begin(),x.end(),[](Point a,Point b){return a.u<b.u;});
        for(int j=1;j<n+2;j++) assert(x[j].u>x[j-1].u);
        auto H=[&](Point p,Point q){return height(x,k,p,q,check);};
        long long ad=H(a,d),bc=H(b,c),ac=H(a,c),bd=H(b,d);
        assert(ad>=max(ac,bd)+1&&min(ac,bd)>=bc+1);
        if(!check)cout<<k<<","<<n<<","<<t<<","<<ad<<","<<bc<<","<<ac<<","<<bd<<","<<ac*ac+bd*bd-ad*ad-bc*bc<<"\n";
    }
}
int main(){
    cout<<"k,n,trial,AD,BC,AC,BD,excess_squared_links\n";
    for(int k:{2,3}){
        for(int n:{0,1,7,18,49,91,250})run(n,125,k,.01,true);
        cerr<<"k="<<k<<" checked 3500 intervals with a separate quadratic recurrence\n";
        for(auto arr:vector<array<int,2>>{{1024,240},{8192,120},{65536,64},{262144,24}}){
            run(arr[0],arr[1],k,.01,false); cout.flush(); cerr<<arr[0]<<" done\n";
        }
    }
}
