"use strict";
// Exact rational certificates for scalar constants only. No geometry or native job is replayed.
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b];}return a<0n?-a:a;};
class Q{
  constructor(a,b=1n){
    a=BigInt(a);b=BigInt(b);
    if(!b)throw Error("zero rational denominator");
    const g=gcd(a,b)*(b<0n?-1n:1n);this.a=a/g;this.b=b/g;
  }
  plus(y){y=q(y);return new Q(this.a*y.b+y.a*this.b,this.b*y.b);}
  minus(y){y=q(y);return new Q(this.a*y.b-y.a*this.b,this.b*y.b);}
  times(y){y=q(y);return new Q(this.a*y.a,this.b*y.b);}
  over(y){y=q(y);return new Q(this.a*y.b,this.b*y.a);}
  pow(n){n=BigInt(n);return new Q(this.a**n,this.b**n);}
  lt(y){y=q(y);return this.a*y.b<y.a*this.b;}
}
function q(s){
  if(s instanceof Q)return s;
  s=String(s);
  if(!s.includes("."))return new Q(s);
  const [a,b]=s.split(".");
  return new Q(a+b,10n**BigInt(b.length));
}
const chk=(ok,s)=>{if(!ok)throw Error("failed: "+s);};
const fac=(k)=>{let r=1n;for(let j=2n;j<=BigInt(k);j++)r*=j;return r;};
function taylor(x,last,odd,upper){
  x=q(x);
  chk(!x.lt(0)&&x.lt(1.1),"positive argument and decreasing alternating terms");
  chk(last%2===(upper?0:1),"Taylor tail sign");
  let val=q(0);
  for(let j=0;j<=last;j++){const k=2*j+odd,t=x.pow(k).over(fac(k));val=j%2?val.minus(t):val.plus(t);}
  return val;
}
const cl=x=>taylor(x,3,0,false), cu=x=>taylor(x,2,0,true);
const sl=x=>taylor(x,3,1,false);
const lp=new Q(22n,7n);
const twice=x=>q(x).times(2);
const dd=c=>twice(c).minus(1);
const inv=x=>q(1).over(x);
const lowerD=q("1.10858"), upperD=q("1.143"), upperM=q(".154");
chk(q(2).over(13).lt(upperM),"m ceiling");
chk(dd(cu(".356")).lt(inv(upperD)),"theta upper");
chk(q(".984").lt(cl(".178")),"cos z floor");
chk(q(".10858").lt(q(".984").over(9).minus(upperM.times(".178").pow(2))),"D floor");
chk(inv(dd(cl(".314"))).lt(lowerD),"theta floor");
chk(q(".979").pow(2).lt(q(1).minus(upperD.times(".143").over(4))),"near radial c0");
chk(inv(upperD).times(-1).plus(1).lt(".126"),"wrap X cap");
chk(q(".554").lt(lowerD.over(2))&&upperD.over(twice(".984")).lt(".581"),"R bounds");
chk(q(".394").lt(q(".554").minus(upperM))&&q(".581").minus(q(1).over(9)).lt(".481"),"r bounds");
chk(q(".718").lt(q(1).minus(upperM.over(".554"))),"r/R lower");
chk(twice(upperM).lt(inv(".581")),"d9 monotonicity");
chk(q(1).minus(inv(q(9).times(".581"))).plus(inv(81)).lt(q(".907").pow(2)),"d9 upper");
chk(q(".154").times(".178").lt(sl(".028")),"eta upper");
chk(q(0).lt(q(".06").minus(q("1.18").pow(2).over(q(4).times("9.06"))).minus(q(".126").pow(3).times(6))),"wrap polynomial strictly positive");
chk(cu("1.087").lt(".47"),"cosine cutoff");
chk(q("1.087").minus(".628").lt(".49"),"p bound");
chk(twice("1.143").times(".245").lt(sl(".597")),"T below d5");
chk(q(".8087").lt(sl(".942"))&&cu(".157").lt(".9878"),"equal-wrap trig");
chk(q(".907").lt(lowerD.times(".8087").over(".9878")),"equal-wrap B0 above d9");
chk(q(".907").lt(q(1).minus(twice(".028"))),"close shrink remaining above d9");
chk(lp.over(9).lt(".35"),"central theta");
chk(inv(dd(cl(lp.over(9)))).lt("1.138"),"central D");
chk(q(".138").over(".979").lt(".141"),"central m");
chk(q("1.138").over(twice(".984")).lt(".579"),"central R");
chk(q(".428").lt(q("1.138").over(2).minus(q(".138").over(".979"))),"central r");
chk(q(".854").pow(2).lt(q(1).minus(q(".141").over(".554")).times(q(1).minus(q(".141").pow(2)))),"central d8");
chk(lp.over(3).minus(q(".314").times(3)).lt(".106"),"epsilon");
chk(lp.over(3).minus(".628").lt(".420"),"central p");
chk(q(".878").lt(inv("1.138"))&&q(".420").times(".35").lt(".878"),"central decreasing T");
chk(inv(dd(cl(".314"))).lt("1.109"),"central D at .314");
chk(q("1.109").times(lp.over(3).minus(".628")).lt(".466"),"central T");
chk(q(".587").lt(sl(".628"))&&q(".650").lt(twice(".554").times(".587")),"central d6");
chk(q(".764").lt(cl(".7"))&&q(".579").minus(q(".428").times(".764")).lt(".253"),"G bound");
const nMin=q(".428").times(".587").times(q(1).minus(q(".053").pow(2).over(2))).minus(q(".253").times(".053")).times(2);
chk(q(".474").lt(nMin)&&q(".466").lt(".474"),"N rank");
chk(twice("1.138").times(lp.over(6).minus(".157")).lt(".835")&&q(".835").lt(".854"),"V rank");
chk(q(".35").times(3).plus(twice(".420")).over(2).lt(1.5),"V derivative angle");
console.log("PASS exact scalar and strict rank guards");
