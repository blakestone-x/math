"use strict";
// Exact rational implications used in the atom-budget proof. No native cover.
class Q {
  constructor(a,b=1n){this.a=BigInt(a);this.b=BigInt(b);if(this.b<=0n)throw Error("denominator");}
  add(y){y=q(y);return new Q(this.a*y.b+y.a*this.b,this.b*y.b);}
  sub(y){y=q(y);return new Q(this.a*y.b-y.a*this.b,this.b*y.b);}
  mul(y){y=q(y);return new Q(this.a*y.a,this.b*y.b);}
  div(y){y=q(y);return new Q(this.a*y.b,this.b*y.a);}
  sq(){return this.mul(this);}
  lt(y){y=q(y);return this.a*y.b<y.a*this.b;}
}
function q(x){
  if(x instanceof Q)return x;
  const [a,b]=String(x).split(".");
  return b===undefined?new Q(a):new Q(a+b,10n**BigInt(b.length));
}
function check(ok,msg){if(!ok)throw Error(msg);}
const one=q(1), low=q(".298"), aa=low.sq(), cap=q("2.294"), mn=q(1).div(9);
check(q("1.732").sq().lt(3),"sqrt3 lower");
const lowerD2=one.add(mn.sq()).add(mn.mul("1.732"));
check(one.div(one.sub(aa)).sq().lt(lowerD2),"rho lower");
check(q("2.828").sq().lt(8),"2sqrt2 lower");
const t=q(22).div(7).sub(q("2.828").mul(low).mul(one.add(aa.div(12))));
check(t.lt(cap),"turn budget");
check(cap.sq().mul(2).lt(low.mul(11).sq()),
      "theta<sqrt2*rho");
check(cap.div(6).lt(".383") && cap.div(5).lt(".459"),"theta caps");
check(q(".459").lt(".471") && q(".459").div(2).lt(".25"),"chart angle domain");
const pMin=x=>aa.mul(x).div(q(x).sq().sub(aa));
check(q(".922").lt(pMin(".350"))
      && cap.lt(low.mul(5).add(".922")),"first adjacent two-mark obstruction");
check(q(".587").lt(pMin(".383")) && cap.lt(q(".350").mul(5).add(".587")),
      "second adjacent two-mark obstruction");
console.log("PASS exact original-atom angular guards");
