// Extends the annulus.cpp arithmetic and orbit proof to projected occupation noise.
// Two Fermi probes, fixed bias parameter M=601/100.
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
I radical(I x){return I(root(x.l),root(x.h)+1);}
I hull(I a,I b){return I(min(a.l,b.l),max(a.h,b.h));}
I logistic(I z){
    // F(z) from exp(-z) at positive z.
    if(z.h<0)return 1-logistic(-z);
    assert(z.l>=0 && z.h<16*S);
    I m=split(-z,32),v=1;
    for(int j=16;j>0;j--)v=1+split(m*v,j);
    v=v+sym(1); // exp(.5)*.5^17/17! < 2^-53
    for(int j=0;j<5;j++)v=v*v;
    return v/(1+v);
}
const I pi=hull(rational(3141592653589793238LL,1000000000000000000LL),
                rational(3141592653589793239LL,1000000000000000000LL));
const I c=split(pi*pi,3);
const I scale=logistic(8)*(1-logistic(8));
const I eps=rational(1,5),w0=rational(917,100000),wy=rational(342,100000);
const I half0=w0*eps/2,halfy=wy*eps/2,halfx=eps/2;
const I M=rational(601,100);
struct V{I x,y;};
V operator+(V a,V b){return {a.x+b.x,a.y+b.y};}
V operator-(V a,V b){return {a.x-b.x,a.y-b.y};}
V operator*(I a,V b){return {a*b.x,a*b.y};}
V operator/(V a,I b){return {a.x/b,a.y/b};}
I det(V a,V b){return a.x*b.y-a.y*b.x;}
const V center{rational(197,100000),rational(146,100000)};
struct Avg{
    I f,ef,g,eg,eeg;
};
// Coefficients by the Riccati equation for F. Average against 1,E,E^2.
template<bool derivative>
Avg avg(I m,I T,int E,I h){
    int n=abs(E)==10?16:6;
    I f[17],b=h/T,F0,F1,G0,G1,G2;
    f[0]=logistic((m+E)/T);
    for(int j=0;j<=n;j++){
        I t;
        if(j<n || derivative){
            for(int k=0;k<j/2+(j&1);k++)t=t+f[k]*f[j-k];
            t=t+t;
            if(!(j&1))t=t+f[j/2]*f[j/2];
            t=f[j]-t;
        }
        if(j<n)f[j+1]=split(-b*t,j+1);
        if(j&1){
            F1=F1+split(f[j],j+2);
            if(derivative)G1=G1+split(t,j+2);
        }else{
            F0=F0+split(f[j],j+1);
            if(derivative){
                G0=G0+split(t,j+1);
                G2=G2+split(t,j+3);
            }
        }
    }
    I pad=sym(1);
    F0=F0+pad; F1=F1+pad;
    G0=G0+pad; G1=G1+pad; G2=G2+pad;
    return {F0,E*F0+h*F1,G0,E*G0+h*G1,E*E*G0+2*E*h*G1+h*h*G2};
}
const Avg left0=avg<true>(M,2,0,half0),lefty=avg<true>(M,2,2,halfy);
struct Field{
    V f,Jx,Jy,Ax,Ay,Ux,Uy;
    I T,current,Qxx,Qxy,Qyy,Qinternal;
};
template<bool derivative>
Field field(V p){
    I m=2+p.x;
    I T=radical(1+(2*p.y-4*p.x-p.x*p.x)/c);
    assert(T.l>rational(95,100).h && T.h<rational(105,100).l);
    Avg a=avg<derivative>(m,T,0,half0);
    Avg b=avg<derivative>(m,T,2,halfy);
    Avg r=avg<derivative>(m,T,10,halfx);
    Avg l=avg<derivative>(m,T,-10,halfx);
    I v=w0*(a.f-left0.f)+wy*(b.f-lefty.f);
    I j=w0*(a.ef-left0.ef)+wy*(b.ef-lefty.ef);
    Field z{};
    z.f={(v+2*(r.f+l.f-1))/scale,-j/scale};
    z.T=T;
    z.current=-eps*v;
    if(derivative){
        z.Qxx=(w0*(a.g+left0.g)+wy*(b.g+lefty.g))/(2*scale);
        z.Qxy=-(w0*(a.eg+left0.eg)+wy*(b.eg+lefty.eg))/(2*scale);
        z.Qyy=(w0*(a.eeg+left0.eeg)+wy*(b.eeg+lefty.eeg))/(2*scale);
        z.Qinternal=2*(l.g+r.g)/scale;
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
            (k?z.Uy:z.Ux)=I(-1)*t/scale; // lead particle and energy readings
        }
    }
    return z;
}
struct Arc{
    I a,b,c,d;
    Arc(I x,I y,I u,I v,L n){
        a=x;
        b=split(u,n);
        c=3*(y-x)-split(2*u+v,n);
        d=2*(x-y)+split(u+v,n);
    }
    I at(I t)const{return a+t*(b+t*(c+t*d));}
    I derivative(I t,L n)const{return scaled(b+t*(2*c+t*(3*d)),n);}
    L disk()const{
        W r=a.mag()+32*(W(b.mag())+32*(W(c.mag())+32*W(d.mag())));
        return small(r);
    }
    L speed(L n)const{
        W r=W(n)*(b.mag()+32*(2*W(c.mag())+32*3*W(d.mag())));
        return small(r);
    }
};
array<I,13> grid(){
    I z[13];
    z[0]=1;z[6]=0;z[12]=-1;
    z[4]=I(1)/2;z[8]=-z[4];
    for(int k:{2,1,3,5}){
        z[k]=radical(split(1+z[2*k],2));
        z[12-k]=-z[k];
    }
    array<I,13> ans;
    for(int j=0;j<=12;j++)ans[j]=split(1+z[j],2);
    return ans;
}
const auto checkgrid=grid();
const I delta=rational(1,500000);
struct Patch{
    Arc x,y,g;
    L n;
    V guide(I t)const{return {x.at(t),y.at(t)};}
    V velocity(I t)const{return {x.derivative(t,n),y.derivative(t,n)};}
    void analytic()const{
        // Complex polynomial bounds on |t|<=32.
        assert(max(x.disk(),y.disk())<S/20 && g.disk()<2*S);
        assert(max(x.speed(n),y.speed(n))<S/2 && g.speed(n)<4*S);
    }
    I inward(int sign)const{
        I first;
        L gap=0;
        for(int k=0;k<=12;k++){
            I t=checkgrid[k],rho=sign*delta;
            V d=guide(t)-center;
            I l=1+rho*g.at(t);
            V point=center+l*d;
            V slope=l*velocity(t)+(rho*g.derivative(t,n))*d;
            I value=sign*det(slope,field<false>(point).f);
            if(k==0)first=value;
            gap=max(gap,(value-first).mag());
        }
        // Supremum of interpolating polynomial ≤24 times data supremum.
        // Taylor tail beyond degree 12 is less than 10^-14.
        I bound=first-24*I(gap,gap)-rational(25,100000000000000LL);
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
// Exponential on the small integrated coefficient range.
I exponential(I a){
    assert(a.mag()<S/2);
    I v=1;
    for(int k=16;k>=1;k--)v=1+split(v*a,k);
    return v+sym(1);
}
struct Slice{
    I invfactor, H, dt;
    V d,f,Ux,Uy;
    I D,xx,xy,yy,internal;
};
int main(){
    vector<Slice> tape;
    I B,H;
    assert(scale.l>rational(3,10000).h);
    L n;
    cin>>n;
    assert(cin && n>=128 && n<=65536);
    vector<array<I,6>> nodes(n);
    for(auto& row:nodes)for(I& x:row){
        L i; cin>>i; assert(cin);
        L r=small(W(i)*(S>>51));
        x=I(r,r);
    }
    I period,divergence;
    Range temp,mu,current,lognorm,turn,rate,inward;
    for(int k=0;k<n;k++){
        auto a=nodes[k],b=nodes[(k+1)%n];
        auto h=[&](int j){return Arc(a[j],b[j],a[j+3],b[j+3],n);};
        Patch p{h(0),h(1),h(2),n};
        p.analytic();
        for(int sign:{1,-1})inward.add(p.inward(sign));
        const L slices=64;
        for(L j=0;j<slices;j++){
        I t(j*S/slices,(j+1)*S/slices),g=p.g.at(t);
        assert(g.l>0);
        I l=1+delta*g*sym(S);
        V d=p.guide(t)-center,velocity=p.velocity(t);
        I K=det(d,velocity);
        assert(K.l>0);
        I angular=K/(d.x*d.x+d.y*d.y);
        assert(angular.h<12*S);
        turn.add(angular);
        V box=center+l*d;
        Field z=field<true>(box);
        // Mean value enclosure of the field in the whole annular patch.
        V q=p.guide(rational(2*j+1,2*slices)),hull=box-q;
        V f=field<false>(q).f+hull.x*z.Jx+hull.y*z.Jy;
        I dt=l*K/det(d,f);
        rate.add(dt);
        I ds=split(dt,n*slices);
        V x=box-center;
        I D=det(x,f);
        assert(D.l>0);
        // Center the difference Jd-f to avoid first-order cancellation.
        V d0=q-center;
        V rem=d0.x*z.Jx+d0.y*z.Jy-field<false>(q).f
             +hull.x*(z.Jx-z.Jx)+hull.y*(z.Jy-z.Jy);
        I one_a=-det(x,rem)/D;
        I bcoef=det(rem,f)/D;
        I increment=ds*bcoef;
        I Brange=B+::hull(I(0),increment);
        I hstep=ds*one_a*exponential(Brange);
        I Hrange=H+::hull(I(0),hstep);
        tape.push_back({exponential(-Brange),Hrange,ds,x,f,z.Ux,z.Uy,D,z.Qxx,z.Qxy,z.Qyy,z.Qinternal});
        B=B+increment;H=H+hstep;
        period=period+split(dt,n*slices);
        divergence=divergence+split((z.Jx.x+z.Jy.y)*dt,n*slices);
        temp.add(z.T);
        mu.add(2+box.x);
        current.add(z.current);
        I v=z.Ax.x+2*absval(z.Ay.x);
        I w=z.Ay.y+absval(z.Ax.y)/2;
        lognorm.add({max(v.l,w.l),max(v.h,w.h)});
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
    assert(period.l>0 && divergence.h<0 && lognorm.maxhigh<0);
    I q0=-H/(1-exponential(B));
    cout<<"B, H, q0 x 10^8";print(B,100000000);print(H,100000000);print(q0,100000000);cout<<endl;
    I outer,totalInternal,rho;
    vector<I> accumulation;
    Range radial, sensitivity;
    for(auto a:tape){
        I q=(q0+a.H)*a.invfactor;
        // Time gradient divided by 16.
        I x=(q*a.f.y-a.d.y)/(16*a.D);
        I y=(a.d.x-q*a.f.x)/(16*a.D);
        // Response in cycles per unit current, scaled down by 16*10^5.
        V w{x,y};
        I cond=det(a.Uy,a.Ux);
        assert(cond.l>0);
        I sens=(absval(det(w,a.Uy))+absval(det(a.Ux,w)))/cond/period/scaled(eps*scale,100000);
        sensitivity.add(sens);
        outer=outer+(a.xx*x*x+2*a.xy*x*y+a.yy*y*y)*a.dt;
        totalInternal=totalInternal+a.internal*x*x*a.dt;
        I X=a.f.y/(64*a.D),Y=-a.f.x/(64*a.D);
        I weight=(a.xx+a.internal)*X*X+2*a.xy*X*Y+a.yy*Y*Y;
        I step=weight*a.dt*a.invfactor*a.invfactor;
        accumulation.push_back(rho+hull(I(0),step));
        rho=rho+step;
    }
    I rho0=rho/(exponential(-2*B)-1);
    for(size_t k=0;k<tape.size();k++){
        I w=tape[k].invfactor;
        radial.add((rho0+accumulation[k])/(w*w));
    }
    cout<<"pointwise phase sensitivity upper bound, cycles per unit current, ";
    print({0,sensitivity.maxhigh},1600000); cout<<endl;
    cout<<"radial variance times K, in thousandths, min"; print({radial.minlow,radial.minhigh},4096000);
    cout<<" max"; print({radial.maxlow,radial.maxhigh},4096000);cout<<endl;
    assert(radial.maxlow>rational(123000,4096).h && radial.maxhigh<rational(126000,4096).l);
    outer=outer/(period*period);totalInternal=totalInternal/(period*period);
    cout<<"phase variance times K, in millionths of a cycle squared"<<endl;
    cout<<"exterior ";print(outer,256000000);cout<<endl;
    cout<<"interior ";print(totalInternal,256000000);cout<<endl;
    cout<<"total ";print(outer+totalInternal,256000000);cout<<endl;
    assert((outer+totalInternal).l>rational(296,256).h);
    assert((outer+totalInternal).h<rational(311,256).l);
}
