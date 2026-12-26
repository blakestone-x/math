// Logically the input to the scoring rule is the two scaled measured gaps.
// Store each observed coordinate as a large integer head plus a small
// residual. Never round their sum to a double. With phase a, Y/a is
// H + r_i/a + tail. H has exactly 30 balanced digits before carries.
// Access to the integer part is needed even if a*B^30 greatly exceeds L.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <random>
#include <vector>
using namespace std;
const double c=.31523675168719339806;
const int n=30;
mt19937_64 generator(970063);
double u01(){return ((generator()>>12)+.5)/4503599627370496.;}
struct Car{double start,time; uint64_t bits;};
vector<Car> cars;
void park(double x,double len,double t){
    if(len<=1.)return;
    double r=len-1.,a=r*u01(),s=t-log(u01())/r;
    park(x,a,s);cars.push_back({x+a,s,generator()});park(x+a+1.,r-a,s);
}
// Is (H1+left,H2+right) a 30-digit word over the difference alphabet?
// Only the changed low digits need inspection, since H is itself admissible.
bool valid(int left,int right,uint64_t m,uint64_t b,uint64_t p,int B){
    for(int i=0;i<n;i++){
        if(!left&&!right)return true;
        int x=left+int(b&1)-int(m&1), y=right+int(p&1)-int(b&1);
        int dx=x%B,dy=y%B;
        if(dx==B-1)dx=-1;
        if(dy==B-1)dy=-1;
        if(abs(dx)>1||abs(dy)>1||abs(dx+dy)>1)return false;
        left=(x-dx)/B;right=(y-dy)/B;
        m>>=1;b>>=1;p>>=1;
    }
    return !left&&!right;
}
struct Camera{
    int base,digits;
    double phase,rho;
    vector<double> tails;
    int hit=0,empty=0;
    Camera(int B,int count,double a):base(B),digits(count),phase(a),rho(1./(B-1)),tails(1<<count){
        for(int j=1;j<(1<<digits);j++)tails[j]=((j&1)+tails[j>>1])/B;
    }
    double tail(uint64_t x)const{return tails[(x>>n)&(tails.size()-1)];}
    int choose(int L){
        double factor=c*L/phase,best=1e100;
        int index=-1;
        const double tol=2e-10;
        for(int i=1;i+1<int(cars.size());i++){
            const Car &m=cars[i-1],&b=cars[i],&p=cars[i+1];
            double z=tail(b.bits);
            double x=(b.start-m.start-1)*factor+z-tail(m.bits);
            double y=(p.start-b.start-1)*factor+tail(p.bits)-z;
            int l=int(floor(x+.5)),r=int(floor(y+.5));
            double X=x-l,Y=y-r;
            if(min({X,Y,X+Y}) < -rho-tol || X+Y>=best)continue;
            if(valid(l,r,m.bits,b.bits,p.bits,base)){best=X+Y;index=i;}
        }
        return index;
    }
};
void run(int L,int reps){
    vector<Camera> cameras;
    for(int B:{6,7,8,64,4096}){
        double a=max(4.,sqrt(double(B)));
        cameras.emplace_back(B,16,a);
        if(B==6||B==4096)cameras.emplace_back(B,8,a);
    }
    int exact=0;
    for(int j=0;j<reps;j++){
        cars.clear();park(0.,L,0.);
        int last=0,tight=-1;
        double w=1.e100;
        for(int i=0;i<int(cars.size());i++){
            if(cars[last].time<cars[i].time)last=i;
            if(i&&i+1<int(cars.size())){
                double d=cars[i+1].start-cars[i-1].start;
                if(d<w){w=d;tight=i;}
            }
        }
        exact+=tight==last;
        for(auto &cam:cameras){
            int label=cam.choose(L);
            cam.hit+=label==last;
            cam.empty+=label<0;
        }
    }
    auto print=[&](int B,int a,int d,int wins,int none){
        double p=double(wins)/reps;
        printf("%d,%d,%d,%d,%d,%d,%d,%.8f,%.8f\n",L,reps,B,a,d,wins,none,p,sqrt(p*(1-p)/(reps-1)));
    };
    for(auto &cam:cameras)print(cam.base,int(cam.phase),cam.digits,cam.hit,cam.empty);
    print(0,0,0,exact,0);fflush(stdout);
}
int main(){
    puts("L,trials,base,phase,tail_digits,correct,none,success,se");
    run(2048,6000); run(16384,3000); run(131072,1000);return 0;
}
