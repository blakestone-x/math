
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
 let x=params.map(exact),pi=[314159n*10n**13n,314160n*10n**13n],lam=x[8];
 let d=mul(pi,x.slice(0,8).reduce(add,zero));d=add(d,mul(mul(exact("3"),pi),lam));let cs=[];
 let E=f;
 for(let [i,j] of E){let a=add(x[i],x[j]),z=pts[cs.length];let cv=z[0]==="o"?origin(exact(z[1]),a,lam):tangent(exact(z[0]),exact(z[1]),a,lam);d=add(d,cv);cs.push(fmt(cv[1]));}
 return {upper:mul(two,d)[1].toString(),cs};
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

const data=[{"key":"1000011000101110111101110111","edges":[[0,4],[0,6],[0,7],[1,2],[1,3],[1,6],[1,7],[2,3],[2,5],[2,7],[3,5],[3,6],[4,5],[4,7],[5,6],[5,7],[6,7]],"params":["0.36887159","0.40430376","0.40430372","0.41002055","0.36887147","0.41522776","0.41522764","0.42626893","-0.67542446"],"pts":[["1.14916952","0.86695753"],["1.01996989","0.76658566"],["0.97245324","0.73010588"],["0.89458869","0.67071427"],["0.85001209","0.63688975"],["0.79864980","0.59804365"],["0.59834207","0.44741925"],["0.85001075","0.63688879"],["0.79864950","0.59804332"],["0.59834372","0.44742049"],["0.72078512","0.53935777"],["0.72078470","0.53935745"],["1.01996978","0.76658563"],["0.97245335","0.73010587"],["0.60218813","0.45030245"],["o","0.74731172"],["o","0.74731172"]]},{"key":"1000011000101110111101110101","edges":[[0,4],[0,6],[0,7],[1,2],[1,3],[1,6],[1,7],[2,3],[2,5],[2,7],[3,5],[3,6],[4,5],[4,7],[5,6],[6,7]],"params":["0.36887134","0.40430370","0.40430361","0.41002040","0.36887141","0.41522795","0.41522771","0.42626910","-0.67542452"],"pts":[["1.14916968","0.86695763"],["1.01996965","0.76658549"],["0.97245332","0.73010585"],["0.89458881","0.67071437"],["0.85001153","0.63688939"],["0.79864943","0.59804326"],["0.59834289","0.44741988"],["0.85001173","0.63688943"],["0.79864920","0.59804312"],["0.59834292","0.44741990"],["0.72078492","0.53935763"],["0.72078448","0.53935738"],["1.01996958","0.76658543"],["0.97245339","0.73010594"],["0.60218896","0.45030316"],["o","0.74731173"]]},{"key":"1000011000101110111101110100","edges":[[0,4],[0,6],[0,7],[1,2],[1,3],[1,6],[1,7],[2,3],[2,5],[2,7],[3,5],[3,6],[4,5],[4,7],[5,6]],"params":["0.36887154","0.40430373","0.40430373","0.41002057","0.36887144","0.41522778","0.41522775","0.42626899","-0.67542452"],"pts":[["1.14916961","0.86695758"],["1.01996972","0.76658553"],["0.97245332","0.73010588"],["0.89458857","0.67071417"],["0.85001150","0.63688939"],["0.79864975","0.59804352"],["0.59834283","0.44741983"],["0.85001125","0.63688913"],["0.79864990","0.59804364"],["0.59834294","0.44741992"],["0.72078500","0.53935769"],["0.72078490","0.53935761"],["1.01996948","0.76658533"],["0.97245356","0.73010605"],["0.60218828","0.45030268"]]}];
const target=8122230000000000000n;for(const d of data){let r=run(d.edges,d.params,d.pts);if(BigInt(r.upper)>=target)throw Error("failed "+d.key);console.log(JSON.stringify({key:d.key,upper:r.upper}));}