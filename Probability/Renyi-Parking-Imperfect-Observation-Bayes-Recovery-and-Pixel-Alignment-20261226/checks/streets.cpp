// Exact-in-law continuum first-hit recursion, floating-point implementation.
// Use paired photographs of each street to isolate the effect of alignment.
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <random>
#include <vector>
using namespace std;
const double c=0.31523675168719339806, xstar=1.585201065244513;
mt19937_64 engine(6021203);
double rand01(){return ((engine()>>12)+0.5)/4503599627370496.;}
struct Point {double x,t;};
vector<Point> cars;
void split(double x,double d,double t){
    if(d<=1.)return;
    double r=d-1., a=rand01()*r, s=t-log(rand01())/r;
    split(x,a,s);
    cars.push_back({x+a,s});
    split(x+a+1.,r-a,s);
}
struct Camera{
    int k;
    double theta;
    long long counts=0,nonempty=0,winner=0;
    double score=0, score2=0, span=0;
    void photo(double origin,int last){
        int floor_span=2*k+int(2*theta);
        int best=1000000000,ties=0,wins=0;
        auto bin=[&](int i){return int(floor(cars[i].x*(k+theta)+origin));};
        int prev=bin(0),now=bin(1);
        for(int i=1;i+1<int(cars.size());++i){
            int next=bin(i+1),size=next-prev;
            if(size<best){best=size; ties=0; wins=0;}
            if(size==best){ties++; wins+=last==i;}
            prev=now; now=next;
        }
        double p=double(wins)/ties;
        span+=p;
        if(best==floor_span){
            counts+=ties; nonempty++; winner+=wins;
            score+=p; score2+=p*p;
        }
    }
};
void study(int L,int reps){
    vector<Camera> cam;
    for(int target:{1,4,25,100}){
        int k=lround(c*L/target);
        cam.push_back({k,0.});
        if(target>1)cam.push_back({k,(1-xstar/sqrt(target))/2});
        if(target==100)cam.push_back({k,(2-xstar/sqrt(target))/2});
    }
    for(int rep=0;rep<reps;rep++){
        cars.clear(); split(0,L,0);
        int last=int(max_element(cars.begin(),cars.end(),[](auto a,auto b){return a.t<b.t;})-cars.begin());
        double u=rand01();
        for(auto& view:cam)view.photo(u,last);
    }
    for(auto& v:cam){
        double m=v.score/reps;
        printf("%d,%d,%d,%.12f,%.8f,%.6f,%.6f,%.6f,%.8f,%.8f,%.8f\n",L,reps,v.k,v.theta,c*L/(v.k+v.theta),
               double(v.counts)/reps,double(v.nonempty)/reps,double(v.winner)/reps,m,
               sqrt((v.score2/reps-m*m)/(reps-1)),v.span/reps);
    }
    fflush(stdout);
}
int main(){
    puts("L,reps,k,phase,lambda,mean_count,nonempty,win_in_class,credited,se,minimum_observed_span");
    study(2048,10000);study(16384,7000);study(65536,4000);
}
