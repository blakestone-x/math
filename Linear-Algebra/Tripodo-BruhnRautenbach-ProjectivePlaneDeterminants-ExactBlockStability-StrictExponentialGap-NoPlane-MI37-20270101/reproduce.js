
// Exact rational sign checks extending modified degree scalar proof to r=7,...,14.
const gcd=(a,b)=>b?gcd(b,a%b):(a<0n?-a:a);
class Q{constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero");if(b<0n){a=-a;b=-b}let g=gcd(a,b);this.a=a/g;this.b=b/g;}add(y){y=q(y);return new Q(this.a*y.b+y.a*this.b,this.b*y.b)}neg(){return new Q(-this.a,this.b)}sub(y){return this.add(q(y).neg())}mul(y){y=q(y);return new Q(this.a*y.a,this.b*y.b)}div(y){y=q(y);return new Q(this.a*y.b,this.b*y.a)}pow(k){return new Q(this.a**BigInt(k),this.b**BigInt(k))}lt(y){y=q(y);return this.a*y.b<y.a*this.b}flt(){return Number(this.a)/Number(this.b)}}
const q=x=>x instanceof Q?x:new Q(x);
function Lunit(z){let w=z.sub(1).div(z.add(1)),x=q(0),N=22;for(let j=0;j<N;j++)x=x.add(w.pow(2*j+1).mul(2).div(2*j+1));let rem=w.pow(2*N+1).mul(2).div(q(2*N+1).mul(q(1).sub(w.pow(2))));return [x,x.add(rem)]}
function Log(z){let h=0;while(q(2).lt(z)){z=z.div(2);h++}let [x,y]=Lunit(z),[a,b]=Lunit(q(2));return [x.add(a.mul(h)),y.add(b.mul(h))]}
let rows=[];
for(let r=7;r<=14;r++){
 let t=r-1,R=r*r,v=R-t,[lnL,lnU]=Log(new Q(R,t)),glo=new Q(v,t).sub(lnU).div(v*v),ghi=new Q(v,t).sub(lnL).div(v*v);
 function vals(g){let b=new Q(1,t).add(g.mul(2*t)),a=new Q(1,r).sub(new Q(1,2*t)).add(g.mul(new Q(2*r-1,2)));
 return [
 b.mul(R).div(2).sub(g.mul(4*R*R).div(t)), // cross bracket
 q(t).sub(b.mul(R)).add(g.mul(6*R*R*(t-1)).div(t*t)), // H(t)
 q(1).sub(g.mul(6*R*R*(t-2)).div(t*t*t)), // H' lower
 b.mul(t).sub(g.mul(4*R)), // bt−4γR
 new Q(1,2*t).sub(a).sub(g.mul(R*R).div(t**4)) // low derivative margin
 ]}
 let A=vals(glo),B=vals(ghi),mins=A.map((x,j)=>x.lt(B[j])?x:B[j]);if(mins.some(x=>x.a<=0n))throw Error("failed r="+r);rows.push({r,margins:mins.map(x=>x.flt())});
}
console.log(JSON.stringify({status:"PASS",exactScalarChecks:40,rows}));

