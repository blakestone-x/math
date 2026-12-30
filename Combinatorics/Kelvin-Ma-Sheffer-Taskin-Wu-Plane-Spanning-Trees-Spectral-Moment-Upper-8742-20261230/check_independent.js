// Independent exact rational comparison certificate (no root bisection).
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a<0n?-a:a}
class F{
 constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0){a=-a;b=-b}let g=gcd(a,b);this.a=a/g;this.b=b/g}
 add(y){return new F(this.a*y.b+y.a*this.b,this.b*y.b)}
 sub(y){return new F(this.a*y.b-y.a*this.b,this.b*y.b)}
 mul(y){return new F(this.a*y.a,this.b*y.b)}
 div(y){return new F(this.a*y.b,this.b*y.a)}
 pow(n){return new F(this.a**BigInt(n),this.b**BigInt(n))}
 lt(y){return this.a*y.b<y.a*this.b}
 num(){return Number(this.a)/Number(this.b)}
}
const f=(a,b)=>new F(a,b),one=f(1),D=f(37,4),mu=f(53793,10000);
function exp(t){
 if(t.lt(f(0))||!t.lt(f(52)))throw Error("outside tail-bound range");
 let term=one,sum=one;
 for(let j=1;j<=50;j++){term=term.mul(t).div(f(j));sum=sum.add(term)}
 let tail=term.mul(t).div(f(51)).div(one.sub(t.div(f(52))));
 return [sum,sum.add(tail)];
}
const x=one.add(f(335,16416)).sub(f(2).div(D)),[el,eu]=exp(x),
 slo=f(9128709,10000000),shi=f(9128710,10000000),
 Llo=f(377829,100000),Lhi=f(377830,100000),p=f(168558,10000);
const flags=[slo.pow(2).lt(f(5,6)),f(5,6).lt(shi.pow(2)),
 Llo.lt(D.mul(slo).div(eu)),D.mul(shi).div(el).lt(Lhi),
 p.pow(8).lt(Llo.pow(17)),mu.lt(p)];
const [,ex]=exp(f(68).div(D));
const upper=ex.mul(Lhi.pow(17)).mul(f(300,11).pow(13)).div(one.sub(mu.div(p)).pow(8));
flags.push(upper.lt(f(4371,50).pow(17)));
if(flags.some(x=>!x))throw Error("FAIL");
console.log("PASS",flags);
console.log({Llo:Llo.num(),Lhi:Lhi.num(),p:p.num(),
 upper_over_target_approx:Math.exp(Math.log(ex.num())+17*Math.log(Lhi.num())+13*Math.log(300/11)-8*Math.log(1-mu.num()/p.num())-17*Math.log(87.42))});

