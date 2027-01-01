
// Exact rational identity replay and non-proof floating stress tests for MI37.
const gcd=(a,b)=>b?gcd(b,a%b):(a<0n?-a:a);
class Q{constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(b===0n)throw Error("zero denominator");if(b<0n){a=-a;b=-b;}let g=gcd(a,b);this.a=a/g;this.b=b/g;}add(y){y=q(y);return new Q(this.a*y.b+y.a*this.b,this.b*y.b)}neg(){return new Q(-this.a,this.b)}sub(y){return this.add(q(y).neg())}mul(y){y=q(y);return new Q(this.a*y.a,this.b*y.b)}div(y){y=q(y);return new Q(this.a*y.b,this.b*y.a)}pow(k){return new Q(this.a**BigInt(k),this.b**BigInt(k))}eq(y){y=q(y);return this.a===y.a&&this.b===y.b}}
const q=x=>x instanceof Q?x:new Q(x),sum=(...a)=>a.reduce((x,y)=>x.add(y),q(0));
function exact(r,d,c){let t=r-1,R=q(r*r),D=d>=t?q(d):new Q(d+t,2),C=c>=t?q(c):new Q(c+t,2),x=q(1).div(D),y=q(1).div(C),ud=q(d).mul(x.pow(2)),uc=q(c).mul(y.pow(2));
// Arbitrary rational values for scalar coefficients and logarithms, so these checks verify algebra, not log evaluation.
let gam=new Q(13,27+r),B=new Q(17,29+r),alpha=new Q(5,37+r),beta=new Q(-3,31+r),F=new Q(23,11+r),ld=new Q(d+1,d+7),lc=new Q(c+2,c+9),G=gam.mul(R.pow(2)),Ld=F.add(alpha.mul(d-r)).sub(ld),Lc=F.add(alpha.mul(c-r)).sub(lc);
function gg(k,X,m,u,L){let s=q(k).mul(X),Bb=B.mul(R).div(2).add(G.mul(X.pow(2)).div(2));let zz=L.sub(beta.mul(s)).add(beta.mul(m).sub(Bb).mul(u)).add(G.mul(u.pow(2))),du=beta.mul(m).sub(Bb).add(G.mul(2).mul(u));return zz.sub(du.mul(u)).div(k).add(du.mul(x).mul(y))}
let lhs=gg(d,x,D,ud,Ld).add(gg(c,y,C,uc,Lc)).add(G.mul(x).mul(y).mul(x.sub(y).pow(2)).div(2));
let t24=Ld.div(d).add(Lc.div(c)).sub(B.mul(R).mul(x).mul(y)).add(G.mul(sum(x.mul(y).mul(ud.add(uc)).mul(2),q(d).mul(x.pow(4)).neg(),q(c).mul(y.pow(4)).neg(),x.pow(2).mul(y.pow(2)).neg())));
function P(k,X,L){return L.sub(B.mul(R).mul(k).mul(X.pow(2)).div(2)).add(G.mul(k).mul(2*k-1).mul(X.pow(4)).div(2))}
let rem=P(d,x,Ld).div(d).add(P(c,y,Lc).div(c)).add(B.mul(R).mul(x.sub(y).pow(2)).div(2)).add(G.mul(sum(y.sub(x).mul(x.mul(ud).sub(y.mul(uc))).mul(2),x.pow(2).sub(y.pow(2)).pow(2).div(2))));
if(!lhs.eq(t24)||!lhs.eq(rem))throw Error("exact edge identity failed");}
let count=0;for(let r of [15,16,17,23,31,50,101,1000])for(let d of [1,2,3,r-2,r-1,r,r+1,2*r,100*r])for(let c of [1,2,3,r-2,r-1,r,r+1,2*r,100*r]){exact(r,d,c);count++}
function stress(r){let t=r-1,R=r*r,v=R-t,g=(v/t-Math.log(R/t))/(v*v),a=1/r-1/(2*t)+(r-.5)*g,b=1/t+2*g*t,F=b*r/2-g*(R-r/2),min=Infinity,arg=0;let ds=new Set([1,2,3,r-3,r-2,r-1,r+1,r+2,r+3,2*r,4*r,10*r,100*r]);for(let j=1;j<=Math.min(4*r,500);j++)if(j!==r)ds.add(j);for(let d of ds){if(d===r)continue;let D=Math.max(d,(d+t)/2),p=F+a*(d-r)-Math.log(D/r)-b*R*d/(2*D**2)+g*R*R*d*(2*d-1)/(2*D**4);if(p<min){min=p;arg=d}}if(!(min>0))throw Error("floating stress found negative");return [r,min,arg]}
let rr=Array.from({length:186},(_,i)=>i+15).concat([300,500,1000,2000,5000]);let rows=rr.map(stress);
console.log(JSON.stringify({exactPairs:count,scalarStressRows:rows.length,largeExamples:rows.slice(-5),status:"PASS",scope:"exact algebra checks only; floating stress not used in analytic proof"}));

