// Compute exact rows, retaining a requested number of unpaired letters.
#include <gmp.h>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
using namespace std;
using limb = mp_limb_t;
using ptr = limb*;
int main(int argc,char** argv) {
    assert(argc==4 && GMP_NUMB_BITS==64);
    int K=atoi(argv[1]), R=atoi(argv[2]), B=atoi(argv[3]); // bits
    assert(K>0 && R>0 && B>0 && B%64==0);
    mpz_t z;
    mpz_init(z);
    mpz_bin_uiui(z,3*K,min(3*K/2,R+1));
    mpz_mul_ui(z,z,K+1);
    assert((int)mpz_sizeinbase(z,2)<B);
    int d=B/64, n=(R/2+1)*d;
    vector<ptr> F((K+1)*(K+2)/2);
    auto S=[&](int b,int c){return F[b*(b+1)/2+c];};
    auto makecell=[&](){return (ptr)calloc(n+d,sizeof(limb))+d;};
    vector<ptr> H(K+1);
    for(auto& p:H)p=makecell();
    F[0]=makecell(); F[0][0]=1;
    ptr Z=makecell(),v=makecell(),w=makecell(),a1=makecell(),a2=makecell();
    for(int a=1;a<=K;++a){
        for(int c=0;c<=a;++c) F[a*(a+1)/2+c]=makecell();
        for(int b=0;b<=a;++b){
            int num=n;
            ptr left=b?S(b-1,0):Z,diag=Z,prev= b ? S(b-1,0) : Z;
            // c=0 uses the OLD S[b-1,0], saved separately in a1.
            if(b)prev=a1;
            for(int c=0;c<=b;++c){
                int sh=((a+b+c)%2 ? 0:d);
                ptr cur=S(b,c),upper=(b>c?H[c]:Z);
                if(c==0)memcpy(a2,cur,num*8);
                if(b<a){
                    mpn_add_n(w,cur-sh,prev,num);
                    mpn_sub_n(w,w,prev-d,num);
                }else memset(w,0,num*8);
                mpn_add_n(v,w,left-sh,num);
                swap(v,F[b*(b+1)/2+c]);
                if(c>0)mpn_add_n(w,w,H[c-1]-sh,num);
                if(b>c){
                    mpn_add_n(w,w,upper-sh,num);
                    if(c>0){
                        mpn_add_n(w,w,diag,num);
                        mpn_sub_n(w,w,diag-d,num);
                    }
                }
                // rotate pointers to retain old S and old H for one more step
                if(c>0)swap(prev,v); else {prev=v;v=makecell();}
                if(c>0)swap(diag,w);else {diag=w;w=makecell();}
                swap(diag,H[c]);
                left=S(b,c);
            }
            free(prev-d);
            free(diag-d);
            swap(a1,a2);
        }
        printf("%d",a);
        for(int i=0;i<n && i/d<=(3*a)/2;i+=d){
            mpz_import(z,d,-1,8,0,0,H[a]+i);
            gmp_printf(" %Zx",z);
        }
        puts("");fflush(stdout);
        if(a%25==0)fprintf(stderr,"%d %.2f\n",a,double(clock())/CLOCKS_PER_SEC);
    }
}
