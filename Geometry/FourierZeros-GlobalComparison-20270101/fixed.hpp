// Closed intervals on the lattice 10^(-16) Z. Requires GCC or Clang
// with signed 128-bit integers and checked arithmetic builtins.
#pragma once
#ifdef NDEBUG
#error Leave assertions enabled
#endif
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
using Z=__int128_t;
using L=long long;
constexpr Z scale=10000000000000000LL;
inline Z times(Z a,Z b){
    Z v;
    if(__builtin_mul_overflow(a,b,&v)) std::abort();
    return v;
}
inline Z flo(Z x,Z d){
    assert(d>0);
    return x/d-(x%d<0);
}
inline Z cei(Z x,Z d){
    assert(d>0);
    return x/d+(x%d>0);
}
inline Z rootInt(Z x){
    assert(x>=0);
    // The estimate only affects speed. Verify both integer inequalities.
    Z s=Z(std::sqrt((long double)x));
    while(times(s,s)>x)--s;
    while(times(s+1,s+1)<=x)++s;
    assert(s>=0 && times(s,s)<=x && times(s+1,s+1)>x);
    return s;
}
struct I{
    Z l,h;
    I(L a=0):l(Z(a)*scale),h(l){check();}
    I(Z a,Z b):l(a),h(b){check();}
    void check()const{
        // Leaves ample room for negation, addition and subtraction.
        assert(l<=h && l>-(Z(1)<<100) && h<(Z(1)<<100));
    }
};
inline I operator+(I x,I y){return {x.l+y.l,x.h+y.h};}
inline I operator-(I x,I y){return {x.l-y.h,x.h-y.l};}
inline I operator-(I x){return {-x.h,-x.l};}
inline I operator*(I x,I y){
    if(x.l>=0 && y.l>=0)return {flo(times(x.l,y.l),scale),cei(times(x.h,y.h),scale)};
    Z a=times(x.l,y.l),b=times(x.l,y.h),c=times(x.h,y.l),d=times(x.h,y.h);
    return {flo(std::min({a,b,c,d}),scale),cei(std::max({a,b,c,d}),scale)};
}
inline I operator*(I x,L n){
    Z a=times(x.l,n),b=times(x.h,n);
    return n>=0?I(a,b):I(b,a);
}
inline I operator*(L n,I x){return x*n;}
inline I operator/(I x,L n){
    assert(n>0);
    return {flo(x.l,n),cei(x.h,n)};
}
inline I operator/(I x,I y){
    assert(y.l>0);
    return {flo(times(x.l,scale),x.l>=0?y.h:y.l),cei(times(x.h,scale),x.h>=0?y.l:y.h)};
}
inline I& operator+=(I& x,I y){return x=x+y;}
inline I& operator-=(I& x,I y){return x=x-y;}
inline I sq(I x){
    if(x.l>=0 || x.h<=0)return x*x;
    return {0,(x*x).h};
}
inline I rt(I x){
    assert(x.l>=0);
    return {rootInt(times(x.l,scale)),rootInt(times(x.h,scale))+1};
}
inline I upper(I x){return {x.h,x.h};}
inline I lower(I x){return {x.l,x.l};}
inline I mn(I x,I y){return {std::min(x.l,y.l),std::min(x.h,y.h)};}
inline I mx(I x,I y){return {std::max(x.l,y.l),std::max(x.h,y.h)};}
inline I pos(I x){return mx(0,x);}
inline I mag(I x){return upper(mx(x,-x));}
inline I cap(I x,I y){return upper(mn(x,y));}
inline I frac(L n,L d){return I(n)/d;}
inline I micro(L n){return frac(n,1000000);}
inline I nano(L n){return frac(n,1000000000);}
inline I pico(L n){return frac(n,1000000000000LL);}
inline I interval(L a,L b){return {micro(a).l,micro(b).h};}
inline std::ostream& operator<<(std::ostream& s,I x){
    return s<<'['<<double(x.l)/double(scale)<<','<<double(x.h)/double(scale)<<']';
}
