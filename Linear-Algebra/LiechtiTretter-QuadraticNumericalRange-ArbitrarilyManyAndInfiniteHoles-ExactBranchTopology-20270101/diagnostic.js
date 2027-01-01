"use strict";
const as=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero den");if(d<0n){n=-n;d=-d}let a=n<0n?-n:n,b=d;while(b){let r=a%b;a=b;b=r}return[n/a,d/a]};
const add=(a,b)=>as(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>as(-a[0],a[1]),sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>as(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>as(a[0]*b[1],a[1]*b[0]);
const sq=a=>mul(a,a),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],lt=(a,b)=>a[0]*b[1]<b[0]*a[1];
const z=as(0),one=as(1),two=as(2),four=as(4);
let checks=0;
const ok=(x,s)=>{checks++;if(!x)throw Error(s)};
const point=r=>{let t=sq(r),den=sub(one,t);return{r,t,q:div(t,den),Y:div(mul(two,r),den)}};
const rs=[as(1,2),as(5,8),as(3,4)];
let ps=rs.map(point);
for(let p of ps){
 ok(eq(sq(p.Y),mul(four,mul(p.q,add(one,p.q)))),"curve identity");
 ok(eq(mul(sub(one,p.t),p.Y),mul(two,p.r)),"double root imag");
 ok(eq(sub(p.t,mul(sub(one,p.t),p.q)),z),"double root real");
}
let mids=[];
for(let j=0;j+1<ps.length;j++){
 let p=ps[j],q=ps[j+1],d=sub(q.r,p.r),mid=div(add(p.r,q.r),two);
 mids.push(mid.map(String).join("/"));
 for(let k=0;k<=100;k++){
  let s=as(k,100),h=add(mul(sub(one,s),p.r),mul(s,q.r)),
      X2=mul(sq(d),mul(s,sub(one,s))),
      t=add(mul(sub(one,s),p.t),mul(s,q.t));
  // polynomial lambda^2 - 2 i h lambda - t vanishes for lambda=±sqrt(X2)+i h.
  ok(eq(add(X2,sq(h)),t),"quadratic root");
  ok(eq(add(X2,sq(sub(h,mid))),sq(div(d,two))),"circle identity");
 }
 for(let v of ps){
  // AM-GM strict slack at a midpoint against every selected vertex:
  // y*(2r-y)-r^2 = -(y-r)^2 <0.
  let expr=sub(mul(mid,sub(mul(two,v.r),mid)),v.t);
  ok(eq(expr,neg(sq(sub(mid,v.r))))&&lt(expr,z),"excluded midpoint at all vertices");
 }
}
// Uniform padding inequalities with c=1/54, R<=6, Y<=4.
let a=as(1,2),b=as(3,4),L=as(32),e=as(1,100000000),c=as(1,54),
  delta=div(sub(mul(two,a),b),two),
  C0=div(mul(four,sq(b)),mul(sq(L),c));
ok(lt(div(one,L),div(delta,two)),"L margin");
ok(lt(e,div(c,two)),"real displacement");
ok(lt(div(mul(four,e),sq(c)),delta),"imag margin");
ok(lt(mul(C0,sq(e)),div(delta,two)),"strict quadratic error");
console.log(JSON.stringify({status:"PASS",checks,fixture_radii:["1/16","1/16"],midpoints:mids,padding:{L:"32",epsilon:"1/100000000",c:"1/54",delta:"1/8"}},null,2));