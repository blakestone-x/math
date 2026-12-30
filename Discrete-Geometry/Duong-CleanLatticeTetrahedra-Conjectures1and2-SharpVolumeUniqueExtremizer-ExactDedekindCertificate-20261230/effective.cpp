#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=long long;
using Q=array<I,4>;
const I CUT=4000;
I mod(I x,I n){I r=x%n;return r<0?r+n:r;}
I inverse(I x,I n){
    x=mod(x,n); I a=x,b=n,u=1,v=0;
    while(b){I q=a/b,t=a-q*b;a=b;b=t;t=u-q*v;u=v;v=t;}
    assert(a==1);return mod(u,n);
}
// D(m,n)=12*n*s(m,n), integer. Dedekind reciprocity.
I ded(I m,I n){
    if(n==1)return 0;
    m=mod(m,n);assert(m>0 && gcd(m,n)==1);
    I z=n*n+m*m+1-3*m*n-n*ded(n%m,m);
    assert(z%m==0);return z/m;
}
bool clean(const Q&r,I n){
    I sum=0;for(I x:r){if(gcd(x,n)!=1)return false;sum+=x;}
    return mod(sum,n)==0;
}
I countk(Q r,I n){
    assert(clean(r,n));for(I&x:r)x=mod(x,n);
    Q inv;for(int i=0;i<4;++i)inv[i]=inverse(r[i],n);
    I z=2*ded(1,n);
    for(int i=0;i<4;++i)for(int j=i+1;j<4;++j)z+=ded(mod(r[i]*inv[j],n),n);
    assert(z>=0 && z%(12*n)==0);return z/(12*n);
}
bool isduong(Q r,I n){
    if(n%12!=8)return false;
    for(I&x:r)x=mod(x,n);sort(r.begin(),r.end());
    Q target={1,3+n/2,-1+n/2,-3};
    // Check projective equality allowing arbitrary reorder and unit scaling.
    for(I x:r){
        Q z=target;for(I&y:z)y=mod(x*y,n);sort(z.begin(),z.end());
        if(z==r)return true;
    }return false;
}
long long finite_cases=0,finite_eq=0;
void finite_check(Q r,I n,const vector<I>&tab,const vector<I>&inv){
    if(!clean(r,n))return;
    for(I&x:r)x=mod(x,n);
    I z=2*tab[1];
    for(int i=0;i<4;++i)for(int j=i+1;j<4;++j)z+=tab[mod(r[i]*inv[r[j]],n)];
    assert(z>=0 && z%(12*n)==0);
    I k=z/(12*n);if(!k)return;++finite_cases;
    if(n>12*k+8){cerr<<"FINITE BAD "<<n<<" "<<k<<endl;abort();}
    if(n==12*k+8){++finite_eq;assert(isduong(r,n));}
}
void finite_all(){
    for(I n=2;n<CUT;++n){
        vector<I> tab(n),inv(n);I mx=0;
        for(I q=1;q<n;++q)if(gcd(q,n)==1){
            tab[q]=ded(q,n);inv[q]=inverse(q,n);
            if(q!=n-1)mx=max(mx,-tab[q]);
        }
        vector<I> good;
        for(I q=1;q<n-1;++q)if(gcd(q,n)==1 && tab[q]<0 && 5*(-tab[q])>n*n-mx)good.push_back(q);
        // Adjacent pair of negative edges sharing first coordinate.
        for(I a:good)for(I b:good)finite_check({1,a,b,mod(-1-a-b,n)},n,tab,inv);
        // Disjoint pair: sum condition (1+b)x=-1-a mod n.
        for(I a:good)for(I b:good){
            I A=1+b,B=mod(-1-a,n),g=gcd(A,n);
            if(B%g)continue;
            I m=n/g;assert(m>1);
            I x0=mod(inverse(A/g,m)*(B/g),m);
            for(I x=x0;x<n;x+=m)finite_check({1,a,x,mod(b*x,n)},n,tab,inv);
        }
    }
    cout<<"finite candidate visits "<<finite_cases<<", equality visits "<<finite_eq<<"\n";
}
using Row=array<I,4>;
I det3(const array<array<I,3>,3>&a){
    return a[0][0]*(a[1][1]*a[2][2]-a[1][2]*a[2][1])
          -a[0][1]*(a[1][0]*a[2][2]-a[1][2]*a[2][0])
          +a[0][2]*(a[1][0]*a[2][1]-a[1][1]*a[2][0]);
}
Q cofactors(const array<Row,3>&A){
    Q v;for(int x=0;x<4;++x){array<array<I,3>,3>B;for(int r=0;r<3;++r){int c=0;for(int i=0;i<4;++i)if(i!=x)B[r][c++]=A[r][i];}
        v[x]=(x%2?-1:1)*det3(B);}
    return v;
}
bool duong_identity(Q u,Q j,I D){
    // For all N in a fixed even progression, seek permutation satisfying
    // chi4=-3chi1, chi3=-chi1+N/2, chi2=3chi1+N/2.
    array<int,4> p={0,1,2,3};
    do{
        auto [a,b,c,d]=p;
        if(u[d]+3*u[a]!=0 || mod(j[d]+3*j[a],D)!=0)continue;
        if(u[c]+u[a]!=0 || mod(2*(j[c]+j[a])-D,2*D)!=0)continue;
        if(u[b]-3*u[a]!=0 || mod(2*(j[b]-3*j[a])-D,2*D)!=0)continue;
        return true;
    }while(next_permutation(p.begin(),p.end()));
    return false;
}
long long fams=0, skipped=0, torsion_choices=0, progressions=0, zero=0, eqcount=0, tested=0;
I max_period=0, max_D=0;
void family(array<Row,3>A){
    Q v=cofactors(A);
    if(find(v.begin(),v.end(),0)!=v.end()){++skipped;return;}
    ++fams;
    int idx=0;for(int i=1;i<4;++i)if(abs(v[i])<abs(v[idx]))idx=i;
    swap(v[0],v[idx]);for(auto &r:A)swap(r[0],r[idx]);
    if(v[0]<0)for(I&z:v)z=-z;
    I D=v[0];Q u=v;max_D=max(max_D,D);
    // First residue (u0+j0*N)/D is identically 1.
    assert(D>0);for(auto r:A){I z=0;for(int i=0;i<4;++i)z+=r[i]*u[i];assert(z==0);}
    I P=D*lcm(lcm(abs(u[1]),abs(u[2])),abs(u[3]));max_period=max(max_period,P);
    for(I j1=0;j1<D;++j1)for(I j2=0;j2<D;++j2)for(I j3=0;j3<D;++j3){
        Q j={0,j1,j2,j3};bool ok=true;
        for(auto r:A){I z=0;for(int i=0;i<4;++i)z+=r[i]*j[i];if(z%D!=0)ok=false;}
        if(!ok)continue;
        ++torsion_choices;
        for(I h=0;h<D;++h){
            ok=true;for(int i=0;i<4;++i)if((u[i]+j[i]*h)%D!=0)ok=false;
            if(!ok)continue;
            for(I rr=h;rr<P;rr+=D){
                I n=CUT+mod(rr-CUT,P);Q r;
                for(int i=0;i<4;++i)r[i]=(u[i]+j[i]*n)/D;
                if(!clean(r,n))continue;
                ++progressions;
                Q r2;for(int i=0;i<4;++i)r2[i]=r[i]+j[i]*(P/D);
                assert(clean(r2,n+P));
                I k=countk(r,n),k2=countk(r2,n+P),dk=k2-k;
                assert(dk>=0);
                if(k==0&&dk==0){++zero;continue;}
                if(12*dk<P){cerr<<"SLOPE BAD "<<n<<" "<<P<<" "<<k<<" "<<k2<<endl;abort();}
                // First positive member of this progression.
                if(k==0){n+=P;r=r2;k=k2;}
                assert(k>0);++tested;
                if(n>12*k+8){cerr<<"FAMILY BAD "<<n<<" "<<k<<endl;abort();}
                if(n==12*k+8){
                    ++eqcount;assert(isduong(r,n));
                    if(12*dk==P)assert(duong_identity(u,j,D));
                }
            }
        }
    }
}
void infinite_all(){
    vector<array<I,2>> pairs,half;
    for(I a=1;a<=12;++a)for(I b=1;b<=12;++b)if(2<=a*b && a*b<=12){
        pairs.push_back({a,b});if(a<=b)half.push_back({a,b});
    }
    for(int i=0;i<(int)pairs.size();++i)for(int j=i;j<(int)pairs.size();++j){
        auto p=pairs[i],q=pairs[j];
        family({Row{p[0],p[1],0,0},Row{q[0],0,q[1],0},Row{1,1,1,1}});
    }
    for(int i=0;i<(int)half.size();++i)for(int j=i;j<(int)half.size();++j){
        auto p=half[i],q=half[j];
        family({Row{p[0],p[1],0,0},Row{0,0,q[0],q[1]},Row{1,1,1,1}});
    }
    cout<<"nonzero-minor families "<<fams<<", skipped "<<skipped<<", max D "<<max_D<<", max period "<<max_period<<"\n";
    cout<<"torsion choices "<<torsion_choices<<", clean progressions "<<progressions<<", always empty "<<zero<<", positive checked "<<tested<<", equality progressions "<<eqcount<<"\n";
}
int main(){
    finite_all();
    infinite_all();
    cout<<"PASS\n";
}
