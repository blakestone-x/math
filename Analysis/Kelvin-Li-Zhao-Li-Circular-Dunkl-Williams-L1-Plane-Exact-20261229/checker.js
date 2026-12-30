console.log((function(){
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a}
class F{constructor(n,d=1n){n=BigInt(n);d=BigInt(d);if(d===0n)throw Error("zero");if(d<0n){n=-n;d=-d}let g=gcd(n,d);this.n=n/g;this.d=d/g}
 add(b){b=b instanceof F?b:new F(b);return new F(this.n*b.d+this.d*b.n,this.d*b.d)}
 sub(b){b=b instanceof F?b:new F(b);return new F(this.n*b.d-this.d*b.n,this.d*b.d)}
 mul(b){b=b instanceof F?b:new F(b);return new F(this.n*b.n,this.d*b.d)}
 div(b){b=b instanceof F?b:new F(b);return new F(this.n*b.d,this.d*b.n)}
 sq(){return this.mul(this)} cmp(b){b=b instanceof F?b:new F(b);let t=this.n*b.d-b.n*this.d;return t===0n?0:t>0n?1:-1}}
let one=new F(1),cnt=0,derivatives=0,branchChecks=0;
function M2(s,a){let h=one.sub(a.sq());return s.mul(a).cmp(h)<=0&&h.cmp(0)>0?one.add(s.sq().div(h)):s.add(a).sq();}
for(let i=0;i<=120;i++)for(let j=0;j<=120;j++){let a=new F(i,120),r=new F(j,120),h=one.sub(a.sq());
let x=one.add(r).sq().mul(M2(one,a)).div(M2(r,a));
let y=x.mul(32).sub(71);if(y.cmp(0)>0&&y.sq().cmp(17**3)>=0)throw Error("global exact bound");cnt++;
if(h.cmp(0)>0 && a.cmp(0)>0){let sc=h.div(a);if(sc.cmp(one)<=0){if(one.add(sc.sq().div(h)).cmp(sc.add(a).sq())!==0)throw Error("branch");branchChecks++;}}
}
for(let i=1;i<=8;i++)for(let j=1;j<=8;j++)for(let k=1;k<=20;k++){
let eta=new F(i,9),lam=new F(j,9),mu=new F(10+k,10),nu=mu.add(new F(1,10));
let f=t=>one.sub(eta).div(one.sub(lam)).mul(t.sub(eta)).div(t.sub(1));if(f(mu).cmp(f(nu))!==1)throw Error("ratio");derivatives++;
}
return {perpendicularRationalPairs:cnt,branchIdentities:branchChecks,stationarityRatioChecks:derivatives};
})());