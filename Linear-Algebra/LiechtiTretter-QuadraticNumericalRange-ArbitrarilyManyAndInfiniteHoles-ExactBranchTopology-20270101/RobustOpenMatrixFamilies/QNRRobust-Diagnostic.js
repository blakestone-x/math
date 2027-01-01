"use strict";
const f=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero den");if(d<0n){n=-n;d=-d}let a=n<0n?-n:n,b=d;while(b){let r=a%b;a=b;b=r}return[n/a,d/a]};
const add=(a,b)=>f(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>f(-a[0],a[1]),sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>f(a[0]*b[0],a[1]*b[1]),div=(a,b)=>f(a[0]*b[1],a[1]*b[0]),sq=a=>mul(a,a),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],lt=(a,b)=>a[0]*b[1]<b[0]*a[1],str=a=>a.map(String).join("/");
const z=f(0),one=f(1),two=f(2),four=f(4),d=f(1,1000);
const cp=(r,i)=>[r,i],ca=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],cs=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])],cm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],sc=(a,b)=>a.map(x=>mul(x,b)),ce=(a,b)=>eq(a[0],b[0])&&eq(a[1],b[1]),det=(a,b)=>sub(mul(a[0],b[1]),mul(a[1],b[0]));
let checks=0;const ok=(x,s)=>{checks++;if(!x)throw Error(s)};
function pt(r){let t=sq(r),den=sub(one,t);return{r,t,w:cp(neg(div(t,den)),div(mul(two,r),den))}}
let jacobians=[];
for(let rs of [[f(1,2),f(3,4)],[f(1,2),f(5,8),f(3,4)]]){
 let pts=rs.map(pt),m=pts.length,c=sc(pts.reduce((s,p)=>ca(s,p.w),cp(z,z)),f(1,m)),
  ws=pts.map(p=>ca(c,sc(cs(p.w,c),add(one,d))));
 for(let j=0;j<m;j++){
  let p=pts[j],weights=Array(m).fill(div(d,mul(add(one,d),f(m))));weights[j]=add(weights[j],div(one,add(one,d)));
  let w=ws.reduce((s,u,i)=>ca(s,sc(u,weights[i])),cp(z,z));
  ok(ce(w,p.w)&&weights.every(x=>lt(z,x)),"positive expansion barycentric rep");
  let Z=ca(cp(p.t,z),sc(w,sub(one,p.t)));
  ok(ce(Z,cp(z,mul(two,p.r))),"branch z");
  let J1,J2;
  if(m===2){
    J1=ca(cm(sc(Z,two),cs(cp(one,z),w)),cp(four,z));
    J2=cm(sc(Z,mul(two,sub(one,p.t))),cs(ws[1],ws[0]));
  }else{
    J1=cm(sc(Z,mul(two,sub(one,p.t))),cs(ws[1],ws[0]));
    J2=cm(sc(Z,mul(two,sub(one,p.t))),cs(ws[2],ws[0]));
  }
  let detJ=det(J1,J2);ok(!eq(detJ,z),"real transverse determinant");jacobians.push({m,j,det:str(detJ)});
 }
 for(let j=0;j+1<m;j++){
  let gap=sub(pts[j+1].r,pts[j].r);
  for(let k=0;k<=100;k++){
   let s=f(k,100),h=add(pts[j].r,mul(s,gap)),t=add(mul(sub(one,s),pts[j].t),mul(s,pts[j+1].t)),
    actual=sub(mul(four,t),mul(four,sq(h))),expected=mul(four,mul(sq(gap),mul(s,sub(one,s))));
   ok(eq(actual,expected),"base discriminant");
   if(k>0&&k<100)ok(lt(z,actual),"positive interior");
  }
 }
}
console.log(JSON.stringify({status:"PASS",checks,jacobians},null,2));