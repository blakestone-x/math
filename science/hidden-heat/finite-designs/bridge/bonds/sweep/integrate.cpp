// Exact energy integrals for the polarized pair. Compile with -ftrapv.
#include <cassert>
#include <cstdint>
#include <algorithm>
using I=__int128_t;
using Z=int64_t;
constexpr Z S=Z(1)<<19; // field coefficient denominator
constexpr Z B=Z(4096)*81*125*1000;
constexpr I D=I(B)*S*S;
inline I divexact(I a, Z b){assert(a%b==0); return a/b;}
inline I scale(I a, int b){assert(B%b==0); return a*(B/b);}
static int material(int x,int y,int bridge){
    if(x<24)return y<112?200:1;
    if(x<32)return bridge && y>=80 && y<104 ?200:1;
    return y<8?6:200;
}
// Gram matrices for Bernstein values (G/30) and derivatives (L/3).
constexpr Z G[2][3][3]={{{10,5,0},{5,10,0},{0,0,0}},{{6,3,1},{3,4,3},{1,3,6}}};
constexpr Z L[2][3][3]={{{3,-3,0},{-3,3,0},{0,0,0}},{{4,-2,-2},{-2,4,-2},{-2,-2,4}}};
template<int p> static I edge(const Z* a, int step, int len, int v){
    // D times the integral of (v/8 - derivative)^2.
    I r=0;
    for(int i=0;i<=p;i++)for(int j=0;j<=p;j++)r+=I(a[i*step])*a[j*step]*L[p-1][i][j];
    return scale(8*r,3*len)-scale(I(v)*S*(a[p*step]-a[0]),4)+scale(I(v)*v*len*S*S,512);
}
template<int p> static inline I grad(const Z* a,int m,int n){
    I x=0,y=0;
    for(int i=0;i<(p+1)*(p+1);i++){
        Z rx=0,ry=0;
        for(int j=0;j<(p+1)*(p+1);j++){
            rx+=a[j]*(G[p-1][i/(p+1)][j/(p+1)]*L[p-1][i%(p+1)][j%(p+1)]);
            ry+=a[j]*(L[p-1][i/(p+1)][j/(p+1)]*G[p-1][i%(p+1)][j%(p+1)]);
        }
        x+=I(a[i])*rx;
        y+=I(a[i])*ry;
    }
    return scale(x*n,90*m)+scale(y*m,90*n);
}
template<int p> static void run(int nx,int ny,const int* X,const int* Y,int after,int h,int sx,int sy,int width,int t,const Z* U,const Z* W,Z* result){
    assert(t && -500<=t && t<=500 && (h==0||h==10));
    assert(nx>=2 && ny>=2 && X[0]==0 && X[nx]==256 && Y[0]==0 && Y[ny]==128);
    auto has=[](const int* v,int n,int k){return std::find(v,v+n+1,k)!=v+n+1;};
    assert((width==1||width==2) && has(X,nx,sx) && has(X,nx,sx+width));
    assert(has(Y,ny,sy) && has(Y,ny,sy+width));
    assert(has(X,nx,24)&&has(X,nx,32)&&has(Y,ny,8)&&has(Y,ny,112));
    if(after)assert(has(Y,ny,80)&&has(Y,ny,104));
    int stride=nx*p+1,weightUnit=64/(width*width);
    I sum=0,contacts=0;
    for(int j=0;j<ny;j++)for(int i=0;i<nx;i++){
        const int x=X[i],y=Y[j],m=X[i+1]-x,n=Y[j+1]-y,k=material(x,y,after);
        assert((m==1||m==2)&&(n==1||n==2));
        const int weight=(x>=sx&&x<sx+width)?weightUnit*t:0;
        const int b=(y>=sy&&y<sy+width)?weight:0;
        const int v=y-128-weight*std::max(0,sy+width-std::max(y,sy));
        Z A[(p+1)*(p+1)],C[(p+1)*(p+1)],total=0;
        for(int a=0;a<=p;a++)for(int l=0;l<=p;l++){
            int pos=(j*p+a)*stride+i*p+l;
            Z u=U[pos],w=W[pos];
            assert(-1000*S<=u && u<=1000*S && -1000*S<=w && w<=1000*S);
            if((j*p+a)==0 && !h)assert(!u);
            if(j*p+a==ny*p||i*p+l==0||i*p+l==nx*p)assert(!w);
            A[a*(p+1)+l]=u; C[a*(p+1)+l]=w; total+=u;
        }
        // U tests f-tg. q=(W_y, v/8+(1+b)(Y-y/8)-W_x) carries f+tg.
        sum+=k*grad<p>(A,m,n)-scale(I(2)*S*(1-b)*m*n*total,64*(p+1)*(p+1));
        I linear=0;
        for(int a=0;a<=p;a++)
            linear+=I(C[a*(p+1)+p]-C[a*(p+1)])*(v*(p+2)+n*(1+b)*(a+1));
        const I dv=I(n)*(1+b);
        I eq=grad<p>(C,m,n)-scale(2*n*linear*S,64*(p+1)*(p+2))
                        +scale(I(m)*n*(3*I(v)*v+3*dv*v+dv*dv)*S*S,3*4096);
        sum+=divexact(eq,k);
        if(i&&material(x-1,y,after)!=k)contacts+=edge<p>(C,p+1,n,0);
        if(j&&material(x,y-1,after)!=k)contacts+=edge<p>(C,1,m,v);
        if(!j&&h){
            I mass=0;
            for(int a=0;a<=p;a++)for(int l=0;l<=p;l++)
                mass+=I(A[a])*A[l]*G[p-1][a][l];
            sum+=scale(h*m*mass,8*30)+divexact(edge<p>(C,1,m,v),h);
        }
    }
    assert(contacts>=0);
    // Round both coefficients up in units 10^-6. Division by 4t is in Python.
    for(int j=0;j<2;j++){
        I a=j?contacts:sum;
        I z=a/(D/1000000)+1;
        assert(D%1000000==0 && z>INT64_MIN && z<INT64_MAX);
        result[j]=Z(z);
    }
}
extern "C" void verify(int p,int nx,int ny,const int* X,const int* Y,int after,int h,int sx,int sy,int width,int t,const Z* U,const Z* W,Z* result){
    assert(p==1||p==2);
    (p==1?run<1>:run<2>)(nx,ny,X,Y,after,h,sx,sy,width,t,U,W,result);
}
