
const D=10n**18n;
function fl(a,b){if(b<0n){a=-a;b=-b}return a>=0n?a/b:-((-a+b-1n)/b)}
function ce(a,b){return -fl(-a,b)}
function exact(s){let t=String(s), neg=t.startsWith("-");if(neg)t=t.slice(1);let [a,b=""]=t.split(".");let v=BigInt(a)*D+BigInt((b+"0".repeat(18)).slice(0,18));v=neg?-v:v;return [v,v]}
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
function mul(a,b){let p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];let lo=p.reduce((a,b)=>a<b?a:b),hi=p.reduce((a,b)=>a>b?a:b);return [fl(lo,D),ce(hi,D)]}
function div(a,b){if(b[0]<=0n&&b[1]>=0n)throw Error("zero");let p=[a[0],a[1]].flatMap(x=>[b[0],b[1]].map(y=>[x*D,y]));let lo=p.map(([a,b])=>fl(a,b)).reduce((a,b)=>a<b?a:b),hi=p.map(([a,b])=>ce(a,b)).reduce((a,b)=>a>b?a:b);return [lo,hi]}
const one=exact("1"),two=exact("2"),zero=exact("0");
function trig(x,cos){const xx=mul(x,x);let term=cos?one:x,sum=term; for(let j=1;j<=14;j++){let n=cos?2*j:2*j+1;term=div(neg(mul(term,xx)),exact(n*(n-1)));sum=add(sum,term)}
 let n=cos?30:31;let rem=div(neg(mul(term,xx)),exact(n*(n-1)));let v=add(sum,rem);return [sum[0]<v[0]?sum[0]:v[0],sum[1]>v[1]?sum[1]:v[1]]}
function absup(a){let lo=a[0]<0n?-a[0]:a[0],hi=a[1]<0n?-a[1]:a[1],v=lo>hi?lo:hi;return [0n,v]}
function posup(a){return [0n,a[1]>0n?a[1]:0n]}
function tangent(t,b,a,l){let st=trig(t,false),ct=trig(t,true),sb=trig(b,false),cb=trig(b,true),cot=div(ct,st),u=mul(cot,cot),v=add(one,u),tan=div(sb,cb);let g=mul(sub(one,div(mul(sb,sb),mul(st,st))),tan);let dt=mul(mul(two,mul(cot,v)),div(mul(mul(sb,sb),sb),cb)),db=sub(mul(v,sub(mul(cb,cb),mul(sb,sb))),div(u,mul(cb,cb)));
 return add(sub(sub(g,mul(dt,t)),mul(db,b)),mul(exact("1.571"),add(absup(sub(dt,a)),absup(sub(db,l)))))}
function origin(q,a,l){let q2=mul(q,q),q3=mul(q2,q),dt=mul(two,q3),db=sub(one,mul(exact("3"),q2));
return mul(exact("1.571"),add(posup(sub(dt,a)),posup(sub(db,l))))}
function fmt(x){return Number(x)/Number(D)}
function dedup(f){return [...new Set(f.flatMap(t=>[[t[0],t[1]],[t[0],t[2]],[t[1],t[2]]].map(a=>a.sort((a,b)=>a-b).join(','))))].map(x=>x.split(',').map(Number))}
function run(f,params,pts){
 let x=params.map(exact),pi=[314159n*10n**13n,314160n*10n**13n],lam=x[7];
 let d=mul(pi,x.slice(0,7).reduce(add,zero));d=add(d,mul(mul(exact("2.5"),pi),lam));let cs=[];
 let E=dedup(f);
 for(let [i,j] of E){let a=add(x[i],x[j]),z=pts[cs.length];let cv=z[0]==="o"?origin(exact(z[1]),a,lam):tangent(exact(z[0]),exact(z[1]),a,lam);d=add(d,cv);cs.push(fmt(cv[1]));}
 return {upper:mul(two,d)[1].toString(),cs};
}
const data=[{"f":[[0,1,2],[0,1,3],[0,2,3],[1,2,4],[1,3,4],[2,3,5],[2,4,5],[3,4,6],[3,5,6],[4,5,6]],"params":["0.3024520","0.3514491","0.3600683","0.3693905","0.3600683","0.3514491","0.3024520","-0.5238154"],"pts":[["1.0756523","0.7693959"],["1.0493014","0.7503438"],["0.7558915","0.5392554"],["1.0166390","0.7267445"],["0.5541574","0.3950606"],["o","0.7126980"],["0.7558915","0.5392554"],["0.5805083","0.4138706"],["o","0.7126980"],["0.7558915","0.5392554"],["0.5541574","0.3950606"],["0.7558915","0.5392554"],["1.0166390","0.7267445"],["1.0493014","0.7503438"],["1.0756523","0.7693959"]]},{"f":[[0,1,2],[0,1,3],[0,2,3],[1,2,4],[1,3,4],[2,4,5],[3,4,5],[2,3,6],[2,5,6],[3,5,6]],"params":["0.2734428","0.3126333","0.4094197","0.4094197","0.3123202","0.3126333","0.2734428","-0.5221104"],"pts":[["1.2126740","0.8677836"],["0.9644593","0.6886901"],["0.3926991","0.2797394"],["0.9644593","0.6886901"],["0.3926991","0.2797394"],["o","0.7122992"],["1.1435205","0.8179692"],["0.4272758","0.3043790"],["0.4272758","0.3043790"],["0.3926991","0.2797394"],["1.1435205","0.8179692"],["0.3926991","0.2797394"],["0.9644593","0.6886901"],["0.9644593","0.6886901"],["1.2126740","0.8677836"]]},{"f":[[0,1,2],[0,1,3],[0,2,3],[1,2,4],[2,3,5],[2,4,5],[3,4,5],[1,3,6],[1,4,6],[3,4,6]],"params":["0.3008511","0.3601374","0.3601374","0.3625248","0.3601374","0.3008510","0.3008510","-0.5219188"],"pts":[["1.0498260","0.7502240"],["1.0498260","0.7502240"],["0.5183418","0.3692720"],["1.0419406","0.7445297"],["o","0.7122544"],["o","0.7122544"],["0.5183418","0.3692720"],["0.5183418","0.3692720"],["1.0498260","0.7502240"],["1.0419406","0.7445297"],["1.0498260","0.7502240"],["o","0.7122544"],["1.0498260","0.7502240"],["1.0419406","0.7445297"],["1.0498260","0.7502240"]]}];
const caps=[7546340000000000000n,7460030000000000000n,7496980000000000000n];
for(let i=0;i<3;i++){
 const r=run(data[i].f,data[i].params,data[i].pts);
 if(BigInt(r.upper)>=caps[i])throw Error("bad certificate");
 console.log(r.upper)
}
function rat(n,d){return {n,d}}
function ra(a,b){return rat(a.n*b.d+b.n*a.d,a.d*b.d)}
function rn(a){return rat(-a.n,a.d)}
function rs(a,b){return ra(a,rn(b))}
function rm(a,k){return rat(a.n*BigInt(k),a.d)}
function rlt(a,b){return a.n*b.d<b.n*a.d}
function atanBounds(q){let s=rat(0n,1n);for(let j=0;j<10;j++){let d=BigInt(2*j+1)*BigInt(q)**BigInt(2*j+1);s=ra(s,rat(j%2?-1n:1n,d))}return [s,ra(s,rat(1n,21n*BigInt(q)**21n))]}
const A=atanBounds(5),B=atanBounds(239),pilo=rs(rm(A[0],16),rm(B[1],4)),pihi=rs(rm(A[1],16),rm(B[0],4));
if(!rlt(rat(314159n,100000n),pilo)||!rlt(pihi,rat(314160n,100000n)))throw Error("pi bounds");
const sq5upper=rat(2236068n,1000000n);
if(!(sq5upper.n**2n>5n*sq5upper.d**2n))throw Error("sqrt5");
const tgt=rat(75605n*4n,10000n*5n),rhs=rs(rat(50n,1n),rm(sq5upper,6));
if(!rlt(rat(tgt.n*tgt.n,tgt.d*tgt.d),rhs))throw Error("pentagonal bipyramid lower bound");
console.log("Pi bracket and bipyramid lower bound exact");

const pi=[314159n*10n**13n,314160n*10n**13n];
const th=div(mul(exact("7"),pi),exact("22")),bb=div(mul(exact("5"),pi),exact("22"));
const st=trig(th,false),sb=trig(bb,false),cb=trig(bb,true);
const gj=mul(sub(one,div(mul(sb,sb),mul(st,st))),div(sb,cb));
let jensen=mul(exact("22"),gj);
if(jensen[1]>=7560500000000000000n)throw Error("Jensen cap failed");
console.log(jensen[1].toString());

function vertexBound(d,t,b,lam){
 const T=exact(t),B=exact(b),st=trig(T,false),ct=trig(T,true),sb=trig(B,false),cb=trig(B,true),cot=div(ct,st),u=mul(cot,cot),v=add(one,u),tan=div(sb,cb);
 const g=mul(sub(one,div(mul(sb,sb),mul(st,st))),tan);
 const dt=mul(mul(two,mul(cot,v)),div(mul(mul(sb,sb),sb),cb)),db=sub(mul(v,sub(mul(cb,cb),mul(sb,sb))),div(u,mul(cb,cb)));
 return mul(exact(String(d)),add(add(sub(sub(g,mul(dt,T)),mul(db,B)),mul(dt,div(pi,exact(String(d))))),mul(exact("1.571"),posup(sub(db,lam)))));
}
const lam=exact("-0.5233221"),V3=vertexBound(3,"1.0471976","0.7486938",lam),V4=vertexBound(4,"0.7853982","0.5603031",lam),term=mul(mul(exact("5"),pi),lam);
for(const [n3,n4] of [[6,1],[4,3]]){
 const upper=add(add(mul(exact(String(n3)),V3),mul(exact(String(n4)),V4)),term)[1];
 if(upper>=7560500000000000000n)throw Error("degree perspective cap failed");
 console.log(upper.toString());
}
