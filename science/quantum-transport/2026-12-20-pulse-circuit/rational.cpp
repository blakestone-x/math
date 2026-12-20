// A finite causal four-port at symmetric bias M=11.
// A separate numerical guide proposes periodic curves. No floating-point
// value is trusted, including the tentative integer square roots.
#ifdef NDEBUG
#error Assertions must be enabled
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <iostream>
#include <vector>
using namespace std;
using L=long long;
using W=__int128;
constexpr int bits=53;
constexpr L S=L(1)<<bits;
static_assert((W(-7)>>2)==-2);
L small(W a){
    assert(-W(1LL<<62)<a && a<W(1LL<<62));
    return L(a);
}
L down(W a,L b){
    assert(b>0);
    return small(a>=0 ? a/b : -((-a+b-1)/b));
}
struct I{
    L l,h;
    I(int x=0):l(small(W(x)*S)),h(l){}
    I(L x,L y):l(small(x)),h(small(y)){assert(l<=h);}
    L mag()const{return max(abs(l),abs(h));}
};
I rational(L a,L b){return I(down(W(a)*S,b),-down(-W(a)*S,b));}
I operator+(I a,I b){return I(a.l+b.l,a.h+b.h);}
I operator-(I a){return I(-a.h,-a.l);}
I operator-(I a,I b){return a+(-b);}
I operator*(I a,I b){
    W x=W(a.l)*b.l,y=W(a.l)*b.h,z=W(a.h)*b.l,t=W(a.h)*b.h;
    return I(small(min(min(x,y),min(z,t))>>bits),
             small(-((-max(max(x,y),max(z,t)))>>bits)));
}
I scaled(I a,L k){
    assert(k>=0);
    return I(small(W(a.l)*k),small(W(a.h)*k));
}
I split(I a,L k){return I(down(a.l,k),-down(-a.h,k));}
I operator/(I x,I y){
    assert(y.l>0);
    return I(down(W(x.l)*S,x.l<0?y.l:y.h),-down(-W(x.h)*S,x.h<0?y.h:y.l));
}
I sym(L r){return I(-r,r);}
L root(L x){
    assert(x>0);
    W y=W(x)*S;
    L a=L(sqrt((long double)y));
    assert(a>0 && a<(1LL<<59));
    while(W(a)*a>y)--a;
    while(W(a+1)*(a+1)<=y)++a;
    assert(W(a)*a<=y && W(a+1)*(a+1)>y);
    return a;
}
I radical(I x){if(x.l==0 && x.h==0)return I(0);return I(root(x.l),root(x.h)+1);}
I hull(I a,I b){return I(min(a.l,b.l),max(a.h,b.h));}
I logistic(I z){
    // F(z) from exp(-z) at positive z.
    if(z.h<0)return 1-logistic(-z);
    assert(z.l>=0 && z.h<32*S);
    I m=split(-z,64),v=1;
    for(int j=16;j>0;j--)v=1+split(m*v,j);
    v=v+sym(1); // exp(.5)*.5^17/17! < 2^-53
    for(int j=0;j<6;j++)v=v*v;
    return v/(1+v);
}
const I pi=hull(rational(3141592653589793238LL,1000000000000000000LL),
                rational(3141592653589793239LL,1000000000000000000LL));
const I c=split(pi*pi,3);
const I scale=logistic(8)*(1-logistic(8));
const I eps=rational(1,5),w0=rational(917,100000),wy=rational(342,100000);
const I half0=rational(1,4),halfy=half0,halfx=rational(5,4);
const I M=11;
struct V{I x,y;};
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
V operator*(I a,V b){return {a*b.x,a*b.y};}
V operator/(V a,I b){return {a.x/b,a.y/b};}
I det(V a,V b){return a.x*b.y-a.y*b.x;}
const V center{rational(886298,1000000),rational(1449995,1000000)};
struct Avg{
    I f,ef,g,eg,eeg;
};
// Coefficients by the Riccati equation for F. Average against 1,E,E^2.
I mu[3][27];
template<bool derivative>
Avg avg(I m,I T,int E,I h){
    constexpr int n=24;
    const I *M=mu[E==0?0:E==2?1:2];
    if(E<0)h=-h;
    I f[25],b=h/T,F0,F1,G0,G1,G2;
    f[0]=logistic((m+E)/T);
    for(int j=0;j<=n;j++){
        I t;
        if(j<n || derivative){
            for(int k=1;k<j/2+(j&1);k++)t=t+f[k]*f[j-k];
            t=t+t;
            if(j && !(j&1))t=t+f[j/2]*f[j/2];
            t=j?(1-2*f[0])*f[j]-t:f[0]*(1-f[0]);
        }
        if(j<n)f[j+1]=split(-b*t,j+1);
        F0=F0+f[j]*M[j];F1=F1+f[j]*M[j+1];
        if(derivative){
            G0=G0+t*M[j];G1=G1+t*M[j+1];G2=G2+t*M[j+2];
        }
    }
    I pad=sym(64);
    F0=F0+pad; F1=F1+pad;
    G0=G0+pad; G1=G1+pad; G2=G2+pad;
    return {F0,E*F0+h*F1,G0,E*G0+h*G1,E*E*G0+2*E*h*G1+h*h*G2};
}
Avg left0,lefty;
struct Field{
    V f,Jx,Jy,Ax,Ay;
    I T,current;
};
template<bool derivative>
Field field(V p){
    I m=2+p.x;
    assert(m.l>0 && m.h<rational(16,5).l);
    I T=radical(1+(2*p.y-4*p.x-p.x*p.x)/c);
    assert(T.l>rational(45,100).h && T.h<rational(175,100).l);
    Avg a=avg<derivative>(m,T,0,half0);
    Avg b=avg<derivative>(m,T,2,halfy);
    Avg r=avg<derivative>(m,T,10,halfx);
    Avg l=avg<derivative>(m,T,-10,halfx);
    I v=w0*(a.f-left0.f)+wy*(b.f-lefty.f);
    I j=w0*(a.ef-left0.ef)+wy*(b.ef-lefty.ef);
    Field z{};
    z.f={(v+2*(r.f+l.f-mu[2][0]))/scale,-j/scale};
    z.T=T;
    z.current=-eps*v;
    if(derivative){
        I H=c*T*T*T;
        auto D=[&](Avg q){
            V d={(m*q.g+q.eg)/H,(m*q.eg+q.eeg)/H};
            return array<V,2>{V{-q.g/T,-q.eg/T}-m*d,d};
        };
        auto A=D(a),B=D(b),R=D(r),Lft=D(l);
        for(int k=0;k<2;k++){
            V t=w0*A[k]+wy*B[k],z0=2*(R[k]+Lft[k]);
            (k?z.Jy:z.Jx)=V{t.x+z0.x,-t.y}/scale;
            (k?z.Ay:z.Ax)=V{t.x,-t.y-z0.y}/scale;
        }
    }
    return z;
}
struct Arc{
    I a,b,c,d;
    Arc(I x,I y,I u,I v,L n){
        a=x;
        b=split(u,n);
        c=3*(y-x)-(split(2*u,n)+split(v,n));
        d=2*(x-y)+split(u+v,n);
    }
    I at(I t)const{return a+t*(b+t*(c+t*d));}
    I derivative(I t,L n)const{return scaled(b+t*(2*c+t*(3*d)),n);}
    L disk()const{
        W r=16*(W(b.mag())+16*(W(c.mag())+16*W(d.mag())));
        return small(r);
    }
    L speed(L n)const{
        W r=W(n)*(b.mag()+16*(2*W(c.mag())+16*3*W(d.mag())));
        return small(r);
    }
};
array<I,17> grid(){
    I z[17];
    z[0]=1;z[8]=0;z[16]=-1;
    for(int k:{4,2,6,1,3,5,7}){
        z[k]=radical(split(1+z[2*k],2));
        z[16-k]=-z[k];
    }
    array<I,17> ans;
    for(int j=0;j<=16;j++)ans[j]=split(1+z[j],2);
    return ans;
}
const auto checkgrid=grid();
const I delta=rational(1,10000);
struct Patch{
    Arc x,y,g;
    L n;
    V guide(I t)const{return {x.at(t),y.at(t)};}
    V velocity(I t)const{return {x.derivative(t,n),y.derivative(t,n)};}
    void analytic()const{
        // Complex polynomial bounds on |t|<=16.
        assert(max(x.disk(),y.disk())<rational(39,10000).l && g.disk()+g.a.mag()<6*S);
        assert((2+x.a).mag()<rational(31,10).l && max((x.a-center.x).mag(),(y.a-center.y).mag())<3*S);
        assert((1+(2*y.a-4*x.a-x.a*x.a)/c).l>rational(21,100).h);
        assert(max(x.speed(n),y.speed(n))<9*S && g.speed(n)<240*S);
    }
    I inward(int sign)const{
        I first;
        L gap=0;
        for(int k=0;k<=16;k++){
            I t=checkgrid[k],rho=sign*delta;
            V d=guide(t)-center;
            I l=1+rho*g.at(t);
            V point=center+l*d;
            V slope=l*velocity(t)+(rho*g.derivative(t,n))*d;
            I value=sign*det(slope,field<false>(point).f);
            if(k==0)first=value;
            gap=max(gap,(value-first).mag());
        }
        // Supremum of interpolating polynomial ≤32 times data supremum.
        // Taylor tail beyond degree 16 is less than 10^-14.
        I bound=first-32*I(gap,gap)-rational(33,100000000000000LL);
        // Difference between truncated and physical field on a boundary.
        bound=bound-rational(3,100000);
        if(bound.l<=0) cerr<<"inward failed: sign "<<sign<<" checkgrid "<<double(first.l)/S<<" gap "<<double(gap)/S<<endl;
        assert(bound.l>0);
        return bound;
    }
};
struct Range{
    L minlow=1LL<<61,minhigh=1LL<<61,maxlow=-(1LL<<61),maxhigh=-(1LL<<61);
    void add(I a){
        minlow=min(minlow,a.l);minhigh=min(minhigh,a.h);
        maxlow=max(maxlow,a.l);maxhigh=max(maxhigh,a.h);
    }
};
void print(I a,L factor){
    cout<<" ["<<down(W(a.l)*factor,S)<<", "<<-down(-W(a.h)*factor,S)<<"]";
}
void report(const char* name,Range v,L factor){
    cout<<name<<" x "<<factor<<" min";
    print({v.minlow,v.minhigh},factor);
    cout<<" max";
    print({v.maxlow,v.maxhigh},factor);
    cout<<endl;
}
I absval(I a){return {0,a.mag()};}
int main(){
    assert((scale*eps).l>rational(67,1000000).h);
    for(auto& row:mu){
        for(I& x:row){
            L a,b;cin>>a>>b;
            assert(cin);x=I(a,b);
        }
        assert(row[0].l>0 && row[0].h<rational(101,100).l);
    }
    left0=avg<false>(M,2,0,half0);lefty=avg<false>(M,2,2,halfy);
    const V err={sym(rational(19,10000000).h),sym(rational(11,10000000).h)};
    const I readError=sym(rational(11,100000000000LL).h);
    const I Jac=sym(rational(32,100000).h);
    L n;
    cin>>n;
    assert(cin && n>=128 && n<=65536);
    vector<array<I,6>> nodes(n);
    for(auto& row:nodes)for(I& x:row){
        L i; cin>>i; assert(cin);
        L r=small(W(i)*(S>>50));
        x=I(r,r);
    }
    I period,divergence,turntotal,transverse;
    Range temp,mu,current,lognorm,turn,rate,inward;
    for(int k=0;k<n;k++){
        auto a=nodes[k],b=nodes[(k+1)%n];
        auto h=[&](int j){return Arc(a[j],b[j],a[j+3],b[j+3],n);};
        Patch p{h(0),h(1),h(2),n};
        p.analytic();
        for(int sign:{1,-1})inward.add(p.inward(sign));
        const L slices=8;
        for(L j=0;j<slices;j++){
        I t(j*S/slices,(j+1)*S/slices),g=p.g.at(t);
        assert(g.l>0);
        I l=1+delta*g*sym(S);
        V d=p.guide(t)-center,velocity=p.velocity(t);
        I K=det(d,velocity);
        assert(K.l>0);
        I angular=K/(d.x*d.x+d.y*d.y);
        turntotal=turntotal+split(angular,n*slices);
        turn.add(angular);
        V box=center+l*d;
        Field z=field<true>(box);
        // Mean value enclosure of the field in the whole annular patch.
        V q=p.guide(rational(2*j+1,2*slices)),hull=box-q;
        Field mid=field<false>(q);
        V f=mid.f+hull.x*z.Jx+hull.y*z.Jy;
        I dt=l*K/det(d,f+err);
        z.Jx.x=z.Jx.x+Jac;z.Jy.y=z.Jy.y+Jac;
        z.Ax.x=z.Ax.x+Jac;z.Ax.y=z.Ax.y+Jac;
        z.Ay.x=z.Ay.x+Jac;z.Ay.y=z.Ay.y+Jac;
        rate.add(dt);
        period=period+split(dt,n*slices);
        divergence=divergence+dt*split((z.Jx.x+z.Jy.y),n*slices);
        temp.add(z.T);
        mu.add(2+box.x);
        I along=split(z.Ax.x*velocity.x+z.Ay.x*velocity.y,2*n*slices);
        I radial=(z.Ax.x*d.x+z.Ay.x*d.y)*g*delta;
        I approx=mid.current+readError+eps*scale*sym(along.mag()+radial.mag());
        current.add(approx);
        I v=z.Ax.x+3*absval(z.Ay.x);
        I w=z.Ay.y+absval(z.Ax.y)/3;
        I value{max(v.l,w.l),max(v.h,w.h)};
        lognorm.add(value);transverse=transverse+dt*split(value,n*slices);
        }
    }
    cout<<"panels "<<n<<endl;
    report("inward lower bound",inward,1000000000000LL);
    report("guide angular speed",turn,10000);
    report("scaled dt per phase",rate,10000);
    report("T",temp,1000000);
    report("mu_B",mu,1000000);
    report("left current",current,10000000000LL);
    report("transverse maximum norm bound",lognorm,100000);
    cout<<"scaled period x 10^6"; print(period,1000000);
    cout<<" original period x 10"; cout<<" ["<<down(W(period.l)*10,(eps*scale).h)<<", "<<-down(-W(period.h)*10,(eps*scale).l)<<"]";
    cout<<endl<<"integrated divergence x 10^6"; print(divergence,1000000);cout<<endl;
    cout<<"angular integral x 10^6";print(turntotal,1000000);cout<<endl;
    cout<<"integrated transverse upper bound x 10^6";print({transverse.h,transverse.h},1000000);cout<<endl;
    assert(current.maxhigh<0 && 1109*W(-current.maxlow)<-current.minhigh);
    assert(period.l>0 && divergence.h<0 && transverse.h<0 && turntotal.h<12*S);
}
