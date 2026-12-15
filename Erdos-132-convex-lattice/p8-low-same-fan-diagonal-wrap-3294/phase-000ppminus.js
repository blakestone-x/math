// Exact rational certificate for the 000++- same-fan diagonal profile.
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a||1n};
class Q{
 constructor(n,d=1n){n=BigInt(n);d=BigInt(d);if(!d)throw Error("divide by zero");if(d<0n){n=-n;d=-d}const g=gcd(n,d);this.n=n/g;this.d=d/g}
 plus(b){return new Q(this.n*b.d+b.n*this.d,this.d*b.d)}
 minus(b){return this.plus(b.neg())}
 neg(){return new Q(-this.n,this.d)}
 times(b){return new Q(this.n*b.n,this.d*b.d)}
 over(b){return new Q(this.n*b.d,this.d*b.n)}
 lt(b){return this.n*b.d<b.n*this.d}
}
const q=(n,d=1)=>new Q(n,d);
class I{
 constructor(a,b=a){this.a=a;this.b=b;if(b.lt(a))throw Error("empty")}
 plus(B){return new I(this.a.plus(B.a),this.b.plus(B.b))}
 minus(B){return this.plus(B.neg())}
 neg(){return new I(this.b.neg(),this.a.neg())}
 times(B){const v=[this.a.times(B.a),this.a.times(B.b),this.b.times(B.a),this.b.times(B.b)];return new I(v.reduce((a,b)=>a.lt(b)?a:b),v.reduce((a,b)=>a.lt(b)?b:a))}
 over(B){if(!q(0).lt(B.a)&&!B.b.lt(q(0)))throw Error("division by interval containing zero");return this.times(new I(q(1).over(B.b),q(1).over(B.a)))}
}
const i=(n,d=1)=>new I(q(n,d));
const add=(a,b)=>[a[0].plus(b[0]),a[1].plus(b[1])];
const neg=a=>[a[0].neg(),a[1].neg()];
const conj=a=>[a[0],a[1].neg()];
const mul=(a,b)=>[a[0].times(b[0]).minus(a[1].times(b[1])),a[0].times(b[1]).plus(a[1].times(b[0]))];
const div=(a,b)=>{const z=mul(a,conj(b)),norm=b[0].times(b[0]).plus(b[1].times(b[1]));return z.map(v=>v.over(norm))};
const scl=(a,b)=>a.map(v=>v.times(b));
const assert=(pred,msg)=>{if(!pred)throw Error(msg)};
// x is in [0,1]. Alternating odd/even truncations bound sin/cos.
function trig(x,odd){
 let t=odd?x:q(1),sum=t,s5;
 for(let j=1;j<=6;j++){
   const k=2*j+Number(odd);
   t=t.times(x).times(x).over(q(k*(k-1))).neg();
   sum=sum.plus(t);if(j===5)s5=sum;
 }
 return new I(s5,sum);
}
const sqrt3=new I(q(1732050,1000000),q(1732051,1000000));
assert(sqrt3.a.times(sqrt3.a).lt(q(3))&&q(3).lt(sqrt3.b.times(sqrt3.b)),"sqrt3 enclosure");
const c0=q(5,16), k=trig(c0,false).times(i(2)).minus(i(1));
const twice=[trig(q(5,8),false),trig(q(5,8),true)], sqrt3half=sqrt3.times(i(1,2));
const Epsi=mul(twice,[i(-1,2),sqrt3half]), Eshift=mul(twice,[i(1,2),sqrt3half]);
assert(Epsi[0].plus(k).b.lt(q(0)),"cos psi + k < 0 at c0");
const one=[i(1),i(0)], S=add(one,scl(Epsi,k)), EPhi=div(S,conj(S));
const Ebeta=mul(EPhi,conj(Eshift)), Z=add(one,neg(scl(Ebeta,k)));
const Eb=mul(mul(Ebeta,div(conj(Z),Z)),conj(Epsi));
assert(q(0).lt(Eb[0].a)&&q(0).lt(Eb[1].a)&&Eb[1].b.lt(q(9,100)),"endpoint b phase");
assert(q(9,100).lt(q(8,81).minus(q(8,81).times(q(8,81)).times(q(8,81)).over(q(6)))),"compare b with 8/81");
const Dcap=q(256,231), matecap=Dcap.times(c0);
assert(q(98,100).times(q(98,100)).lt(q(1).minus(matecap.times(matecap).over(q(4)))),"mate radical lower");
assert(Dcap.times(Dcap).lt(q(1).plus(q(1,81)).plus(q(2,9).times(q(98,100)))),"m >= 1/9 forces c>5/16");
console.log("PASS exact 000++- diagonal endpoint phase and lower-scale guards");