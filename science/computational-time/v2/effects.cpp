// Uniform effects in complex 2x2 matrix coordinates. No spacetime input.
// G++ 14; sequential random stream per (size, trial).
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
struct E {double a,b,u,v;};
E operator+(E x,E y){return {x.a+y.a,x.b+y.b,x.u+y.u,x.v+y.v};}
const E O{0,0,0,0}, I{1,1,0,0};
inline bool lt(const E &x,const E &y){
 double a=y.a-x.a,b=y.b-x.b,c=y.u-x.u,d=y.v-x.v;
 return a>0&&b>0&&a*b>c*c+d*d;
}
E sample(mt19937_64& rng){
 auto draw=[&](){return double(rng()>>11)*0x1.0p-53;};
 for(;;){
   E x{draw(),draw(),draw()-.5,draw()-.5};
   if(lt(O,x)&&lt(x,I))return x;
 }
}
// By trace order, only already processed points can be predecessors.
// Search decreasing chain layers. A single predecessor settles the best layer.
int height(const vector<E>& z, bool check){
 vector<vector<E>> levels;
 for(const auto& y:z){
    int h=(int)levels.size();
    for(;h>0;--h){
        auto &xs=levels[h-1];
        auto i=xs.rbegin();
        while(i!=xs.rend()&&!lt(*i,y))++i;
        if(i!=xs.rend())break;
    }
    if(h==(int)levels.size())levels.emplace_back();
    levels[h].push_back(y);
 }
 if(check){
    vector<int> heights;int best=0;
    for(size_t j=0;j<z.size();++j){
        int h=1;
        for(size_t i=0;i<j;++i) if(lt(z[i],z[j]))h=max(h,heights[i]+1);
        heights.push_back(h); best=max(h,best);
    }
    assert(best==(int)levels.size());
 }
 return 1+(int)levels.size();
}
void run(int n,int trial,bool check){
 mt19937_64 rng(17389315ull + 4951ull*n + trial);
 vector<E> z; for(int j=0;j<n;j++) z.push_back(sample(rng));
 // disjoint pairs before sorting, independent Bernoulli comparability observations
 int comp=0;
 for(int i=0;i+1<n;i+=2) comp+=lt(z[i],z[i+1])||lt(z[i+1],z[i]);
 auto bytrace=[](E x,E y){return x.a+x.b<y.a+y.b;};
 sort(z.begin(),z.end(),bytrace);
 auto segment=[&](E x,E y){
    assert(lt(x,y));
    vector<E> b;
    for(auto p:z)if(lt(x,p)&&lt(p,y))b.push_back(p);
    return make_pair(height(b,check),(int)b.size());
 };
 auto whole=height(z,check);
 E mid{.9,.1,0,0};
 double c=.2/sqrt(3.);
 const E p=E{.25+c,.25-c,c,c}, q=p+E{.25-c,.25+c,c,-c}, r=q+E{.25-c,.25+c,-c,c};
 vector<E> marks{O,mid,I,O,p,q,r,I};
 vector<int> h,counts;
 for(int i: {0,1,3,4,5,6}){
    auto t=segment(marks[i],marks[i+1]);h.push_back(t.first);counts.push_back(t.second);
 }
 // Each route is its own marked order. Unrestricted height includes its own markers.
 auto augmented=[&](vector<E> extra){
    vector<E> a=z;a.insert(a.end(),extra.begin(),extra.end());sort(a.begin(),a.end(),bytrace);
    return height(a,check);
 };
 int two=augmented({mid}),four=augmented({p,q,r});
 assert(whole<=two && two<=whole+1 && two>=h[0]+h[1]);
 assert(whole<=four && four<=whole+3 && four>=h[2]+h[3]+h[4]+h[5]);
 if(check)return;
 cout<<n<<","<<trial<<","<<comp<<","<<whole<<","<<two<<","<<four;
 for(int x:h)cout<<","<<x;
 for(int x:counts)cout<<","<<x;
 cout<<"\n";
}
int main(){
 cout<<"n,trial,comparable,H,Htwo,Hfour,h1,h2,h3,h4,h5,h6,c1,c2,c3,c4,c5,c6\n";
 for(int n:{0,1,20,100,500})for(int t=0;t<50;t++)run(n,t,true);
 cerr<<"2250 direct height recurrences matched.\n";
 for(auto a:vector<array<int,2>>{{512,160},{2048,100},{8192,60},{32768,32},{131072,12}}){
    for(int i=0;i<a[1];i++){run(a[0],1000+i,false);cout.flush();}
    cerr<<"Finished "<<a[0]<<"\n";
 }
}
