'use strict';
const F=(n,d=1)=>[BigInt(n),BigInt(d)],add=(a,b)=>[a[0]*b[1]+b[0]*a[1],a[1]*b[1]],neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>[a[0]*b[0],a[1]*b[1]],sq=a=>mul(a,a),lt=(a,b)=>a[0]*b[1]<b[0]*a[1];
let checks=0;function assert(a){if(!a)throw Error("exact rational bound");checks++}
let eps=F(1,1000),T=F(999,1000),Slo=F(14,11),Shi=F(200,157),mlo=mul(sub(Slo,F(1)),F(1,2)),mhi=mul(sub(Shi,F(1)),F(1,2)),aTail2=sub(F(1),sq(T));
assert(lt(mlo,mhi));assert(lt(F(0),mlo));
assert(lt(mul(F(4),aTail2),sq(F(9,100)))); // 2 sqrt(1-T²) < .09
assert(lt(F(45,1000),sub(mlo,F(9,100))));
assert(lt(add(add(mhi,mul(eps,F(1,2))),F(9,100)),F(228,1000)));
assert(lt(mul(F(17),sq(F(228,1000))),F(1))); // |f'| < 1/4
assert(lt(add(mul(eps,F(1,2)),F(9,100)),F(91,1000)));
assert(lt(F(3),sub(sub(F(4),F(91,1000)),sq(F(91,1000))))); // discriminant below bound
assert(lt(F(275,1000),F(1)));assert(lt(sub(Shi,T),F(275,1000)));
assert(lt(sq(F(96,100)),sub(F(1),sq(F(275,1000)))));
assert(lt(sq(F(4,100)),aTail2));
assert(lt(sq(F(637,1000)),F(1)));assert(lt(mul(Shi,F(1,2)),F(637,1000)));
assert(lt(sq(F(77,100)),sub(F(1),sq(F(637,1000)))));
assert(lt(mul(F(8,9),mul(sq(eps),eps)),sq(F(3,100000))));
assert(lt(F(1,80),mlo));
assert(lt(mul(F(40),F(45,1000)),mul(F(2),T))); // endpoint derivative >40
assert(lt(aTail2,sq(F(45,1000))));
assert(lt(F(999,3000),mul(Slo,F(1,3))));
console.log({checks});
