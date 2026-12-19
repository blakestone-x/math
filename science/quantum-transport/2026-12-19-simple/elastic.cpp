// Uniform single-pole elastic power upper bound. No fast math. Disable contraction.
#include "interval.hpp"
#include <tuple>
#include <map>

I log_small(I x){  // log x, 1<=x<=2
    assert(x.l>=1 && x.h<=2);
    I y=(x-1)/(x+1);
    I z=sq(y), q=0;
    for(int j=17;j>=0;j--)q=I(1)/(2*j+1)+z*q;
    return 2*y*q+sym(1e-17);
}
const I log2b=log_small(2);

I log_real(double x){
    int k;
    double f=frexp(x,&k);
    assert(f>=.5 && f<1.);
    return log_small(f*2)+(k-1)*log2b;
}
I angle(I y){
    I t=y/(1+root(1+sq(y)));
    assert(radius(t)<.42);
    I z=sq(t), q=0;
    for(int j=21;j>=0;j--)q=I(1)/(2*j+1)-z*q;
    return 2*t*q+sym(1e-17);
}
C logc(C z){
    I a=sq(z.a)+sq(z.b);
    I u=unite(log_real(a.l),log_real(a.h))*.5;
    I v;
    if (z.b.l>=z.a.h)v=pi/2-angle(z.a/z.b);
    else if(-z.b.h>=z.a.h)v=-(pi/2-angle(z.a/(-z.b)));
    else v=angle(z.b/z.a);
    return C(u,v);
}
C psi(C x){
    C ans;
    for(int j=0;j<12;j++)ans=ans+rev(C(x.a+j,x.b));
    C z(x.a+12,x.b),w=rev(z),w2=square(w);
    ans=ans+w*.5;
    C t=w2;
    for(int j=0;j<7;j++){
        ans=ans+t*(B2[j]/(2*j+2));
        t=t*w2;
    }
    return logc(z)+C(-ans.a,-ans.b)+C(sym(3e-18),sym(3e-18));
}

using Key=tuple<double,double,double>;
map<Key,double> memo;
long long vertices=0,nodes=0;
int deepest=0;
double upper(double v,double a,double b){
    Key key{v,a,b};
    auto it=memo.find(key);
    if(it!=memo.end())return it->second;
    ++vertices;
    C h=psi(C(.5+I(b)/(4*pi),I(a)/(4*pi)));
    C c=psi(C(.5+I(b)/(2*pi),(I(a)-v)/(2*pi)));
    I u= -I(v)+2*I(b)*(h.b-c.b);
    I w= -2*I(b)*(log2b+h.a-c.a);
    double x=(I(v)*(root(sq(u)+sq(w))-v)*.5).h;
    memo.emplace(key,x);
    return x;
}

I V(1,1),A(3,3),B(2,2);
int nearbest=0;
const I lower=I(21799281600LL)/100000000000LL;
const I target=I(21799281601LL)/100000000000LL;
bool verify(I v,I a,I b,int depth=0){
    ++nodes;
    deepest=max(deepest,depth);
    // Whole-box tail cut using |z(E)-z(2v)|.
    I E=a-2*v;
    if((lower*root(sq(E)+sq(b))).l>(I(v.h)*(sq(pi)/2+1.5*sq(I(v.h)))).h)return true;
    I dv=2+I(v.h)/2+2;   // includes curvature of -v^2
    I da=.75*I(v.h);
    I db=I(v.h)*(5+1.1*I(b.h));
    if(b.l>0){
        I j=2*I(v.h)*(I(v.h)+2*log2b)/sq(I(b.l));
        da.h=min(da.h,(2*j).h);
        db.h=min(db.h,j.h);
    }
    double ev=(sq(I(v.h)-v.l)*I(dv.h)).h;
    double ea=(sq(I(a.h)-a.l)*I(da.h)).h;
    double eb=(sq(I(b.h)-b.l)*I(db.h)).h;
    I cost=(I(ev)+ea+eb)/16;
    if(cost.h<=4){
        double best=-1e6;
        for(double x:{v.l,v.h})for(double y:{a.l,a.h})for(double z:{b.l,b.h})
           best=max(best,upper(x,y,z));
        if((I(best)+cost).h<lower.l)return true;
        if((I(best)+cost).h<target.l
           &&radius(v-I(92668968)/100000000)<.0000499
           &&radius(a-I(309491169)/100000000)<.0000499
           &&radius(b-I(276090448)/100000000)<.0000499){
            if (!nearbest) {V=v;A=a;B=b;}
            else {V=unite(V,v);A=unite(A,a);B=unite(B,b);}
            nearbest++;
            return true;
        }
        if(depth>90 || best>target.h){
           printf("unresolved %.12g %.12g %.12g upper %.15g cost %.15g\n",v.l,a.l,b.l,best,cost.h);
           return false;
        }
    }
    I x=v,y=a,z=b;
    if(ev>=ea&&ev>=eb)x.l=v.h=(v.l+v.h)*.5;
    else if(ea>=eb)y.l=a.h=(a.l+a.h)*.5;
    else z.l=b.h=(b.l+b.h)*.5;
    return verify(v,a,b,depth+1)&&verify(x,y,z,depth+1);
}

int main(){
    assert(fegetround()==FE_TONEAREST);
    printf("diagnostic D upper at search seed %.14f\n",upper(.92668968,3.09491169,2.76090448));
    bool passed=verify(I(.25,2.5),I(-175.,175.),I(0.,175.));
    printf("pass %d nodes %lld vertices %lld max depth %d\n",passed,nodes,vertices,deepest);
    printf("near best %d v %.12f %.12f a %.12f %.12f b %.12f %.12f\n",nearbest,V.l,V.h,A.l,A.h,B.l,B.h);
    if(!passed)return 1;
}
