"use strict";
const independent=(rows)=>{
const D=9,B=100000n,M=1000000n;
const make=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(!b)throw Error("bad divisor");if(b<0n){a=-a;b=-b};let g=a<0n?-a:a,h=b;while(h)[g,h]=[h,g%h];return [a/g,b/g]};
const add=([a,b],[c,d])=>make(a*d+b*c,b*d), neg=([a,b])=>[-a,b],sub=(a,b)=>add(a,neg(b));
const mul=([a,b],[c,d])=>make(a*c,b*d),quot=([a,b],[c,d])=>make(a*d,b*c), power=([a,b],n)=>make(a**BigInt(n),b**BigInt(n));
const less=([a,b],[c,d])=>a*d<b*c;
const z0=make(0),z1=make(1),piL=make(15707963,5000000),piH=make(31415927,10000000),rhou=make(999,1000);
const omega=[z1,make(2)];for(let k=2;k<=D;k++)omega[k]=mul(omega[k-2],mul(make(2,k),piH));
const C=omega.map((x,k)=>mul(x,power(make(k,2),k)));
const poly=(u,c)=>c.reduce((sum,v,k)=>add(sum,mul(make(v,2*k+1),sub(z1,power(u,2*k+1)))),z0);
const dot=(xs)=>xs.reduce(add,z0), prod=(xs)=>xs.reduce(mul,z1);
const assert=(bool,where)=>{if(!bool)throw Error(where)};
let prev,tail, oldQ=0, masks=0,intervals=0;
for(const [raw,uv,vv,tag] of rows){assert(raw>oldQ&&BigInt(raw)<B,"order "+raw);oldQ=raw;
 const n=BigInt(raw),x=make(B*B-n*n,B*B+n*n),z=make(2n*B*n,B*B+n*n),R=quot(z,x),U=make(uv,M),V=make(vv,M);
 const H=u=>poly(u,[1,-4,6,-4,1]),J=u=>poly(u,[1,-3,3,-1]);
 const exactC=mul(make(315,256),add(H(x),mul(power(R,9),H(z))));
 const exactP9=prod([power(make(315,32),8),make(1,3),power(piL,4),power(R,72),power(J(z),9)]);
 assert(less(exactC,U)&&less(power(V,9),exactP9),"anchor "+raw);
 const h=mul(rhou,prev??V), h9=power(h,9), A=k=>mul(C[k],power(U,k-1));
 if(tag>0)assert(less(A(tag),h9),"direct "+raw);
 else {
   const t=Array.from({length:8},(_,j)=>mul(make(1,2),mul(piH,sub(z1,quot(h9,A(j+2))))));
   const ell=Array.from({length:9},(_,j)=>{let s=9-j, opts=t.map((v,k)=>sub(sub(z1,mul(make(Math.max(s-1,k+1),k+1),v)),mul(make(s-1,6),power(v,3))));const most=opts.reduce((a,b)=>less(a,b)?b:a);return make((most[0]*B/most[1])-1n,B)});
   assert(ell.every(x=>less(z0,x))&&less(dot(ell),make(9)),"floors "+raw);
   const j=-tag, goal=power(quot(power(h,j),A(j)),18);
   function recurse(i,fixed,free){
    if(i<9){recurse(i+1,[...fixed,ell[i]],free);recurse(i+1,fixed,[...free,ell[i]]);return;}
    if(!free.length)return;
    const y=quot(sub(make(9),dot(fixed)),make(free.length));
    if(free.some(l=>less(y,l)))return;
    const X=[...fixed,...free.map(()=>y)], V=mul(prod(X),power(quot(dot(X.map(x=>quot(z1,x))),make(9)),9));
    assert(less(power(V,9-j),goal),"spectrum "+raw);
    masks++;
   }
   recurse(0,[],[]);intervals++;
 }
 prev=V;
}
assert(less(z1,mul(rhou,prev)),"tail");
return {anchors:rows.length,intervals,masks};
};
const rows=[[60000,82093,569437,9],[60953,88553,600381,-6],[61731,94039,625853,-6],[62355,98574,646387,-6],[62850,102257,662726,-6],[63237,105189,675523,-6],[63546,107562,685750,-6],[63799,109526,694129,-6],[64011,111188,701152,-6],[64193,112624,707182,-6],[64349,113863,712351,-6],[64484,114942,716824,-6],[64602,115889,720733,-6],[64705,116719,724145,-6],[64794,117438,727093,-6],[64871,118063,729643,-5],[64938,118607,731861,-5],[64997,119088,733815,-5],[65055,119562,735735,-5],[65111,120020,737588,-5],[65166,120471,739408,-5],[65219,120906,741162,-5],[65271,121334,742883,-5],[65322,121755,744570,-5],[65371,122159,746191,-5],[65419,122557,747778,-5],[65465,122938,749299,-5],[65510,123311,750787,-5],[65553,123669,752208,-5],[65595,124018,753596,-5],[65636,124360,754951,-5],[65676,124694,756273,-5],[65715,125020,757561,-5],[65753,125338,758816,-5],[65790,125648,760038,-5],[65827,125959,761260,-5],[65863,126261,762448,-5],[65898,126556,763603,-5],[65932,126842,764725,-5],[65965,127120,765814,-5],[65997,127390,766870,-5],[66028,127652,767893,-5],[66058,127906,768882,-5],[66087,128152,769838,-5],[66115,128389,770762,-5],[66142,128618,771652,-5],[66168,128839,772509,-5],[66193,129051,773333,-5],[66217,129255,774124,-5],[66240,129451,774881,-5],[66263,129647,775639,-5],[66285,129835,776364,-5],[66307,130022,777089,-5],[66332,130236,777912,-5],[66360,130475,778834,-5],[66391,130740,779854,-5],[66426,131040,781006,-5],[66466,131383,782323,-5],[66511,131769,783803,-5],[66562,132207,785480,-5],[66619,132698,787354,-5],[66683,133250,789458,-5],[66755,133873,791823,-5],[66835,134567,794449,-5],[66925,135349,797402,-5],[67025,136221,800681,-5],[67137,137201,804350,-5],[67263,138307,808474,-5],[67403,139542,813051,-5],[67559,140923,818144,-5],[67732,142463,823784,-5],[67928,144218,830162,-4],[68199,146660,838959,-4],[68571,150045,850992,-4],[69080,154734,867369,-4],[69774,161233,889515,-4],[70955,172565,926647,-4],[73362,196646,999684,-3],[75000,213719,1046950,2]];
console.log(independent(rows));
