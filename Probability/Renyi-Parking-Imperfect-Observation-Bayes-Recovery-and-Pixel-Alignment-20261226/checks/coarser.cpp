// Paired holdout. The adjusted grid uses strictly fewer pixels per car.
// Independent iterative first-hit implementation in spatial order.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>
using namespace std;
struct Node{double x,len,t;};
struct Camera{
    double pitch; // number of pixels in one car; 0 means exact
    double total=0,second=0;
    double trial(vector<double> const &xs, int last, double u){
        auto obs=[&](double x){return pitch==0?x:floor(pitch*x+u);};
        double best=1e9;
        int ties=0,hit=0;
        for(int i=1;i+1<int(xs.size());i++){
            double w=obs(xs[i+1])-obs(xs[i-1]);
            if(w<best){best=w;ties=0;hit=0;}
            if(w==best){++ties;hit+=(i==last);}
        }
        double p=double(hit)/ties;
        total+=p;second+=p*p;return p;
    }
};
int main(){
    const int L=65536, trials=5000;
    mt19937_64 gen(531802);
    uniform_real_distribution<double> U(0,1);
    vector<Node> stack;
    vector<double> X;
    array<Camera,4> views={Camera{207},Camera{206.420739946738},Camera{103.5},Camera{0}};
    double delta=0,second=0;
    for(int rep=0;rep<trials;rep++){
        X.clear();
        int win=-1;double best=-1;
        stack.push_back({0,L,0});
        while(!stack.empty()){
            Node v=stack.back();stack.pop_back();
            if(v.len==0){if(v.t>best){win=X.size();best=v.t;} X.push_back(v.x);continue;}
            double slack=v.len-1, a=slack*U(gen);
            double t=v.t-log1p(-U(gen))/slack;
            if(slack-a>1)stack.push_back({v.x+a+1,slack-a,t});
            stack.push_back({v.x+a,0,t});
            if(a>1)stack.push_back({v.x,a,t});
        }
        double u=U(gen);
        double p=views[0].trial(X,win,u);
        double q=views[1].trial(X,win,u);
        views[2].trial(X,win,u/2); // same physical origin, grouped in pairs
        views[3].trial(X,win,u);
        delta+=q-p;second+=(q-p)*(q-p);
    }
    auto report=[&](double s,double z){double m=s/trials;printf("%.8f %.8f\n",m,sqrt((z/trials-m*m)/(trials-1)));};
    printf("L %d trials %d\npixels_per_car success se\n",L,trials);
    for(auto v:views){printf("%.9f ",v.pitch);report(v.total,v.second);}
    printf("paired_change ");report(delta,second);
}
