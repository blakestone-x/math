// Short arithmetic-return exclusions. C++20 with checked 128-bit operations.
// The last free denominator is handled by exact linear divisibility.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <stdexcept>
using namespace std;
using I=__int128_t;
using Counts=uint64_t;
constexpr int MAXP=23;
constexpr I MINR=65538;
void check(bool x){if(!x)throw logic_error("invariant");}
inline I mul(I x,I y){I v;if(__builtin_mul_overflow(x,y,&v))throw overflow_error("product");return v;}
inline I add(I x,I y){I v;if(__builtin_add_overflow(x,y,&v))throw overflow_error("sum");return v;}
inline I sub(I x,I y){I v;if(__builtin_sub_overflow(x,y,&v))throw overflow_error("difference");return v;}
I gcd128(I a,I b){
    while(b){I r=a%b;a=b;b=r;}
    return a;
}
string dec(I n){
    if(n<0)return "-"+dec(sub(0,n));
    return n<10?string(1,'0'+int(n)):dec(n/10)+string(1,'0'+int(n%10));
}

using Word=array<I,MAXP>;
Word g{};
int P;
bool odd[MAXP]{};
Counts tilings,states,leaves,profiles,parities,intercepts;
I maxTail;
inline I match(I m,int i){return add(m,(m&1)^odd[i]);}

// Empty slots m=0 represent infinity, after normalization by m.
// Evaluate det(I-P) times the product of the finite denominators.
I residual(const Word& w){
    I a=1,b=0,c=0,d=1,q=1;
    bool finite=true;
    for(int i=0;i<P;i++){
        I m=w[i],x=b,y=d;
        if(m){
            b=add(a,b);d=add(c,d);
            a=mul(m,x);c=mul(m,y);q=mul(q,m);
        }else{
            a=x;c=y;b=d=0;
            finite=false;
        }
    }
    return sub(sub(add(q,finite?(P%2?-1:1):0),a),d);
}
struct Coeff {I delta,K,V;};
Coeff formula(){
    I x=1,y=0,u=0,v=1,Q=1;
    for(int i=1;i<P;i++){
        I h=g[i];
        I e=add(x,y),f=add(u,v);
        x=mul(y,h);u=mul(v,h);y=e;v=f;
        Q=mul(Q,h);
    }
    g[0]=1;
    I R=residual(g);
    g[0]=0;
    I D=sub(Q,y);
    return {D,sub(D,R),v};
}
void test(I D,I K,I V){
    
    ++leaves;
    if(D<=0 || K/D<MINR || K%D || (K/D)%2 || V%D)return;
    I B=V/D,A=sub(K/D,B);
    if(A<1 || B<1 || A%2==0 || B%2==0 || gcd128(A,B)!=1)return;
    for(int i=1;i<P;i++)check(g[i]>0 && bool(g[i]%2)==odd[i]);
    ++profiles;
    I a=A,b=B;
    Word s{};
    s[0]=A;s[1]=B;

    g[0]=K/D;
    bool ok=true;
    for(int i=0;i<P;i++){
        I h=g[i],t=add(a,b);
        check(h>0);
        if(t%h || ((h%2==0)!=bool(a%2 && b%2))){ok=false;break;}
        I c=t/h;
        if(i==0)check(c==1);
        if(i+2<P)s[i+2]=c;
        a=b;b=c;
    }
    g[0]=0;
    if(!ok)return;
    check(a==A && b==B);
    ++parities;
    // Track (h_1 ... h_{i-1}) z_i modulo a fixed integer.
    // At each substitution the products of two reduced residues fit int64.
    // A failure to exclude the word is a hard error.
    auto excluded=[&](int64_t m){
        int64_t q=1,w=int64_t(B%m)*int64_t((K/D)%m)%m;
        for(int i=1;i<P;i++){
            int64_t h=g[i]%m;
            int64_t y=s[(i+1)%P]%m;
            q=q*h%m;
            w=(q*h%m*y%m+m-w)%m;
        }
        return w!=0;
    };
    if(excluded(2147483647) || excluded(1000000007))return;
    ++intercepts;
    cerr<<"unresolved "<<P<<" "<<dec(A)<<" "<<dec(B)<<endl;
    throw logic_error("possible return");
}
// If alpha and beta are coprime, the two congruences
// alpha*q = -c and beta*q = -e (mod a) specify at most one class.
I congruence(I a,I alpha,I beta,I c,I e){
    if(a==1)return 0;
    I x=c%a,y=e%a;
    while(beta){
        I r=alpha%beta;
        I v=sub(x,mul((alpha/beta)%a,y))%a;
        x=y;y=v;
        alpha=beta;beta=r;
    }
    check(alpha==1);
    return x<=0?-x:a-x;
}
void finalSlot(int j,I lower){
    g[j]=1;auto [d1,k1,v1]=formula();
    g[j]=2;auto [d2,k2,v2]=formula();
    g[j]=0;
    I a=sub(d2,d1),b=sub(a,d1);
    I c=sub(k2,k1),d=sub(k1,c);
    I e=sub(v2,v1),f=sub(v1,e);
    check(a>0 && b>0 && c>0 && d>0 && e>=0 && f>=0);
    I L=match(max(lower,add(b/a,1)),j);
    I D=sub(mul(a,L),b);
    check(D>0);
    I K=add(mul(c,L),d);
    if(K/D<MINR)return;
    I V=add(mul(e,L),f);
    I F=add(mul(a,d),mul(b,c)),G=add(mul(a,f),mul(b,e));
    I C=gcd128(F,G);
    check(C>0);
    if(D>C)return;
    I step=mul(2,a);
    // D | C. Enumerate successive D and then complementary divisors
    // in a single congruence class, partitioning at the next untested D.
    I q=C/D;
    for(;;){
        if(D/step>q/a)break;
        if(C%D==0){
            g[j]=add(D,b)/a;
            test(D,K,V);
            g[j]=0;
        }
        D=add(D,step);
        if(D>C)return;
        K=add(K,mul(c,2));
        if(K/D<MINR)return;
        V=add(V,mul(e,2));
        q=C/D;
    }
    if(q/a>maxTail)maxTail=q/a;
    I r=congruence(a,F/C,G/C,c,e);
    I delta=q%a-r;
    if(delta<0)delta=add(delta,a);
    q=sub(q,delta);
    for(;q>0;q-=a)if(C%q==0){
        I z=C/q;
        if((z-D)%step)continue;
        I h=add(z,b)/a;
        g[j]=h;
        test(z,add(mul(c,h),d),add(mul(e,h),f));
        g[j]=0;
    }
}
bool can(unsigned mask,I m,int index){
    Word v=g;v[0]=MINR;
    while(mask){
        int i=countr_zero(mask);
        mask&=mask-1;
        v[i]=match(add(m,i>index?1:0),i);
    }
    if(residual(v)>0)return false;
    // At a large lower bound the positive slopes also give a finite cutoff.
    if(m<MINR)return true;
    v[0]=0;
    I D=residual(v);
    if(D<=0)return true;
    v[0]=1;
    I K=sub(D,residual(v));
    I a=sub(K/D,1),b=1;
    for(int j=1;j<P;++j){
        I c=add(a,b)/v[j];
        if(!c)return false;
        a=b;b=c;
    }
    return true;
}
void search(unsigned mask,I least,int prev){
    ++states;
    I y=residual(g);
    if(y<=0 || !can(mask,least,prev))return;
    if(has_single_bit(mask)){
        int j=countr_zero(mask);
        finalSlot(j,add(least,j>prev?1:0));
        return;
    }
    for(auto bits=mask;bits;bits&=bits-1){
        int j=countr_zero(bits);
        g[j]=1;I t=residual(g);g[j]=0;
        // At h, residual with all other missing slots infinite is y*h-(y-t).
        I h=match(max(add(least,j>prev?1:0),add(sub(y,t)/y,1)),j);
        for(;can(mask,h,j);h=add(h,2)){
            g[j]=h;
            search(mask^(1u<<j),h,j);
            g[j]=0;
        }
    }
}
void tile(int i){
    if(i==P){
        ++tilings;
        search((1u<<P)-2,1,P);
        return;
    }
    odd[i]=false;tile(i+1);
    if(i+3<=P){
        odd[i+1]=true;odd[i+2]=true;
        tile(i+3);
    }
}
int main(int argc,char**argv){
    int first=argc>1?stoi(argv[1]):3,last=argc>2?stoi(argv[2]):15;
    check(3<=first && first<=last && last<=MAXP);
    for(P=first;P<=last;P++){
        tilings=states=leaves=profiles=parities=intercepts=maxTail=0;
        tile(1);
        cout<<P<<" "<<tilings<<" "<<states<<" "<<leaves<<" "<<profiles<<" "<<parities<<" "<<intercepts<<" "<<dec(maxTail)<<endl;
    }
}
