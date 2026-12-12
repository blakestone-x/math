// C++17, GCC/Clang with signed 128-bit integers. No input files or floating point.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>

using I = long long;
using Z = __int128_t;
using namespace std;

constexpr I Q=4096, D=2048, H=128, R=Q*D;
I T, L0, L1; // budget numerator and band endpoints
constexpr I scale=10000;
constexpr I G=16384;              // suggestion precision only

void check(bool ok) { if(!ok) abort(); }
I root(Z x) { // all required roots are below 2^26
    check(0<=x && x<(Z(1)<<52));
    I a=0;
    for(I b=1<<25; b; b>>=1) if(Z(a+b)*(a+b)<=x) a+=b;
    check(Z(a)*a<=x && x<Z(a+1)*(a+1));
    return a;
}

struct P { I x,y; };
P operator-(P a,P b) { return {a.x-b.x,a.y-b.y}; }
I dot(P a,P b) { return a.x*b.x+a.y*b.y; }
I det(P a,P b) { return a.x*b.y-a.y*b.x; }
constexpr P o[4]={{0,0},{Q,0},{Q,Q},{0,Q}};
constexpr P t[4]={{1,0},{0,1},{-1,0},{0,-1}};
constexpr P n[4]={{0,1},{-1,0},{0,-1},{1,0}};
constexpr int at[5]={0,0,1,2,2};
constexpr int B[4][7]={{-1,1,0,0,0,0,0},{0,-1,1,0,0,-1,0},
                        {0,0,-1,1,0,0,-1},{0,0,0,-1,1,0,0}};
struct Box { I l[6],r[6]; };
struct Stats { I visits=0, path=0, dual=0, depth=0; };
struct Values { I affine, residual[4]; };
int w[5]; // unwrapped sides
I lim[128], face_sum;
int rules[128], nr;

// Baseline doubled areas in units 1/Q^2, and affine length in units 1/R.
Values evaluate(const P j[3],const P u[2]) {
    I q[5],e[7];
    Values v{};
    for(int i=0;i<5;i++) {
        int a=w[i]%4;
        P f=j[at[i]]-o[a];
        v.affine+=dot(f,n[a])*D;
        I b=dot(f,t[a]);
        P h={o[a].x+t[a].x*b,o[a].y+t[a].y*b};
        q[i]=(2*(w[i]/4)+max(0,a-1))*Q*Q+det(o[a],h);
        e[i]=det(h,j[at[i]]);
    }
    for(int i=0;i<2;i++) {
        v.affine+=dot(j[i+1]-j[i],u[i]);
        e[5+i]=det(j[i],j[i+1]);
    }
    for(int i=0;i<4;i++) {
        I a=q[i+1]-q[i];
        for(int k=0;k<7;k++) a+=B[i][k]*e[k];
        v.residual[i]=2*Q*Q-5*a; // units 1/(10 Q^2)
    }
    return v;
}

// Every nonzero lim[mask] is a valid lower bound for the indicated edges.
void init_paths() {
    fill(lim,lim+128,0);
    face_sum=0;
    for(int i=0;i<5;i++) for(int j=i+1;j<5;j++) {
        int mask=(1<<i)|(1<<j);
        for(int k=at[i];k<at[j];k++) mask|=1<<(5+k);
        int a=w[j]-w[i], b=j-i;
        if(a>2) { a=4-a; b=5-b; }
        I r=R;
        if(a<2) r=root(Z(314159)*(2000*b-L1)*(2-a)*R*R/(100000*scale)); // pi > 3.14159
        lim[mask]=r;
        if(j-i==1 || j-i==4) face_sum+=r;
    }
    for(int i=1;i<128;i++) if(lim[i])
        for(int j=1;j<128;j++) if(lim[j] && !(i&j))
            lim[i|j]=max(lim[i|j],lim[i]+lim[j]);
    nr=0;
    for(int i=1;i<128;i++) if(lim[i]) rules[nr++]=i;
}

// Return false when the path or coordinate bounds alone exclude this box.
// Otherwise U[k]/R is an upper bound for the true length of edge k.
bool caps(const Box &b,I U[7]) {
    if(face_sum>2*T) return false;
    I d0[7],sum=0;
    for(int i=0;i<5;i++) {
        int side=w[i]%4, h=2*at[i]+(side%2?0:1);
        d0[i]=(side==0||side==3 ? b.l[h] : Q-b.r[h])*D;
        sum+=d0[i];
    }
    for(int i=0;i<2;i++) {
        I q=0;
        for(int h=2*i;h<2*i+2;h++) {
            I g=max<I>(0,max(b.l[h]-b.r[h+2],b.l[h+2]-b.r[h]));
            q+=g*g;
        }
        d0[5+i]=root(Z(q)*D*D);
        sum+=d0[5+i];
    }
    if(sum>T) return false;
    for(int k=0;k<7;k++) U[k]=T-sum+d0[k];
    for(int a=0;a<nr;a++) {
        int mask=rules[a];
        I z=lim[mask]+sum;
        for(int k=0;k<7;k++) if(mask&(1<<k)) z-=d0[k];
        if(z>T) return false;
        for(int k=0;k<7;k++) if(!(mask&(1<<k))) U[k]=min(U[k],T-z+d0[k]);
    }
    for(int k=0;k<7;k++) check(0<=U[k] && U[k]<=T);
    return true;
}

// These routines only suggest supports and multipliers. Their admissibility
// is checked directly; no optimality or rounding claim about a solve is used.
P support(P v) {
    I r=root(Z(dot(v,v))*D*D)+1;
    P u={D*D*v.x/r,D*D*v.y/r};
    check(dot(u,u)<=D*D);
    return u;
}
using Matrix = array<array<I,4>,4>;
// Search for useful multipliers by shifting subsets of the four variables.
// The fifth is fixed to zero. The score below, not this heuristic, certifies.
void suggest(const Values &v,const I U[7],I p[4]) {
    Matrix A{};
    I rhs[4];
    for(int k=0;k<7;k++) {
        I h=1+I(Z(G)*(k<5?4:1)*U[k]*U[k]*U[k]/(Z(R)*R*R));
        for(int i=0;i<4;i++) for(int j=0;j<4;j++) A[i][j]+=h*B[i][k]*B[j][k];
    }
    for(int i=0;i<4;i++) rhs[i]=v.residual[i]*12*G*H/(10*Q*Q);

    I rate=(L1*12*G*H+scale-1)/scale;
    fill(p,p+4,0);
    for(int round=0; round<6; round++) {
       bool any=false;
       for(int mask=1;mask<16;mask++){
          I hi=-8*H,lo=8*H,a=0,b=0,otherhi=0,otherlo=0;
          for(int i=0;i<4;i++){
             if(mask & (1<<i)){
                hi=max(hi,p[i]);lo=min(lo,p[i]);b+=rhs[i];
                for(int j=0;j<4;j++){ b-=p[j]*A[i][j]; if(mask & (1<<j))a+=A[i][j]; }
             }else{otherhi=max(otherhi,p[i]);otherlo=min(otherlo,p[i]);}
          }
          check(a>0);
          I L=min(otherlo-lo,otherhi-hi),U=max(otherlo-lo,otherhi-hi);
          I step=(b<a*L?min(L,(b+rate)/a):b>a*U?max(U,(b-rate)/a):b/a);
          step=clamp(step,-8*H-lo,8*H-hi);
          if(step){any=true;for(int i=0;i<4;i++)if(mask&(1<<i))p[i]+=step;}
       }
       if(!any)break;
    }
    for(int i=0;i<4;i++) check(-8*H<=p[i]&&p[i]<=8*H);

}

// At every vertex, multiply the dual excess by 120 H^2 R^3.
// Round the subtracted area-uncertainty penalty up, never down.
bool dual_cut(const Box &b,const I U[7]) {
    P m[3],u[2];
    for(int i=0;i<3;i++) m[i]={(b.l[2*i]+b.r[2*i])/2,(b.l[2*i+1]+b.r[2*i+1])/2};
    for(int i=0;i<2;i++) u[i]=support(m[i+1]-m[i]);
    I p[4];
    suggest(evaluate(m,u),U,p);
    I diff=max<I>(0,*max_element(p,p+4))-min<I>(0,*min_element(p,p+4));
    Z penalty=(Z(diff)*L1*120*H*R*R*R+scale-1)/scale;
    for(int k=0;k<7;k++) {
        I h=0;
        for(int i=0;i<4;i++) h+=B[i][k]*p[i];
        penalty+=Z(5)*(k<5?4:1)*h*h*U[k]*U[k]*U[k];
    }
    for(int s=0;s<64;s++) {
        P j[3];
        for(int i=0;i<3;i++) {
            int a=2*i;
            j[i]={(s&(1<<a)?b.r:b.l)[a],(s&(2<<a)?b.r:b.l)[a+1]};
        }
        Values v=evaluate(j,u);
        I area=0;
        for(int i=0;i<4;i++) area+=p[i]*v.residual[i];
        Z score=Z(v.affine-T)*120*H*H*R*R + Z(area)*12*H*D*D*R - penalty;
        if(score<=0) return false;
    }
    return true;
}

void solve(Box b,int depth,Stats &s) {
    s.visits++;
    s.depth=max<I>(s.depth,depth);
    I U[7];
    if(!caps(b,U)) { s.path++; return; }
    if(dual_cut(b,U)) { s.dual++; return; }
    int i=depth%6;
    I mid=(b.l[i]+b.r[i])/2;
    check(b.l[i]<mid && mid<b.r[i]); // no inconclusive leaf accepted
    Box left=b;
    left.r[i]=mid;
    b.l[i]=mid;
    solve(left,depth+1,s);
    solve(b,depth+1,s);
}
Stats band(I low,I high) {
    L0=low;
    L1=high;
    check(0<=low && low<high && high<=550);
    T=(2503*R+999)/1000-root(Z(314159)*L0*R*R/(16*scale*100000));
    Stats tot;
    int profiles=0, reps=0, small=0;
    for(int id=0;id<3125;id++) {
        int y=id,sum=0,zero=0;
        array<int,5>a;
        for(int i=4;i>=0;i--) { a[i]=y%5; sum+=a[i]; zero+=(a[i]==0); y/=5; }
        if(sum!=4) continue;
        array<int,5> reflection{a[3],a[2],a[1],a[0],a[4]};
        if(a<=reflection) { reps++; small+=(zero<=2); }
        profiles++; // check both reflection partners
        w[0]=0;
        for(int i=1;i<5;i++) w[i]=w[i-1]+a[i-1];
        init_paths();
        Stats s;
        solve(Box{{},{Q,Q,Q,Q,Q,Q}},0,s);
        check(s.visits==2*(s.path+s.dual)-1);
        tot.visits+=s.visits; tot.path+=s.path; tot.dual+=s.dual;
        tot.depth=max(tot.depth,s.depth);
    }
    check(profiles==70 && reps==38 && small==19);
    cout<<low<<" "<<high<<" "<<T<<" "<<profiles<<" "<<tot.visits<<" "
        <<tot.path<<" "<<tot.dual<<" "<<tot.depth<<endl;
    return tot;
}
int main() {
    constexpr I endpoints[]={0,50,150,250,350,450,550};
    cout<<"low high T profiles visits path dual depth"<<endl;
    Stats total;
    for(int i=0;i<6;i++) {
        Stats s=band(endpoints[i],endpoints[i+1]);
        total.visits+=s.visits; total.path+=s.path; total.dual+=s.dual;
        total.depth=max(total.depth,s.depth);
    }
    check(total.visits==2*(total.path+total.dual)-420);
    cout<<"totals: "<<total.visits<<" visits, "<<total.path<<" path leaves, "
        <<total.dual<<" dual leaves, maximum depth "<<total.depth<<endl;
    cout<<"all 6 bands x 70 side profiles excluded"<<endl;
}
