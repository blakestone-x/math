// Binary64 interval arithmetic. Compile without fast math and with -ffp-contract=off.
#if defined(__FAST_MATH__) || defined(NDEBUG)
#error "Use strict arithmetic with assertions enabled."
#endif
#include <array>
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <cfenv>
using namespace std;
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53);
inline double low(double x){assert(std::isfinite(x));return x-(abs(x)+1e-200)*0x1p-49;}
inline double high(double x){assert(std::isfinite(x));return x+(abs(x)+1e-200)*0x1p-49;}
struct I{
    double l,h;
    I():l(0),h(0){}
    I(double x):l(x),h(x){}
    I(double x,double y):l(x),h(y){}
};
inline I operator+(I x,I y){return I(low(x.l+y.l),high(x.h+y.h));}
inline I operator-(I x){return I(-x.h,-x.l);}
inline I operator-(I x,I y){return x+(-y);}
inline I operator*(I x,I y){
    double a=x.l*y.l,b=x.h*y.l,c=x.l*y.h,d=x.h*y.h;
    return I(low(min(min(a,b),min(c,d))),high(max(max(a,b),max(c,d))));
}
inline I sq(I x){
    double a=x.l*x.l,b=x.h*x.h;
    return I(x.l<=0&&x.h>=0 ? 0.:low(min(a,b)),high(max(a,b)));
}
inline I inv(I x){assert(x.l>0);return I(low(1/x.h),high(1/x.l));}
inline I operator/(I x,I y){return x*inv(y);}
inline I root(I x){assert(x.h>=0); return I(low(sqrt(max(0.,x.l))),high(sqrt(x.h)));}
inline double radius(I x){return max(-x.l,x.h);}
inline I unite(I x,I y){return I(min(x.l,y.l),max(x.h,y.h));}
inline I sym(double r){return I(-r,r);}
struct C{
   I a,b;
   C():a(0),b(0){}
   C(I x,I y):a(x),b(y){}
};
inline C operator+(C x,C y){return C(x.a+y.a,x.b+y.b);}
inline C operator*(C x,C y){return C(x.a*y.a-x.b*y.b,x.a*y.b+x.b*y.a);}
inline C operator*(C x,I k){return C(x.a*k,x.b*k);}
inline C rev(C x){auto d=inv(sq(x.a)+sq(x.b));return C(x.a*d,-x.b*d);}
inline C square(C x){return C(sq(x.a)-sq(x.b),2*x.a*x.b);}
const I pi(3.141592653589792,3.141592653589794);
const I B2[]={I(1)/6, I(-1)/30, I(1)/42, I(-1)/30, I(5)/66,I(-691)/2730,I(7)/6};
