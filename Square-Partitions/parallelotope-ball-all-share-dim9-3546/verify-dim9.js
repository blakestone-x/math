"use strict";
const rat=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}let a=n<0n?-n:n,b=d;while(b){[a,b]=[b,a%b]}return [n/a,d/a]};
const add=([a,b],[c,d])=>rat(a*d+b*c,b*d),sub=([a,b],[c,d])=>rat(a*d-b*c,b*d);
const mul=([a,b],[c,d])=>rat(a*c,b*d),div=([a,b],[c,d])=>rat(a*d,b*c);
const pow=([a,b],p)=>p<0?pow([b,a],-p):rat(a**BigInt(p),b**BigInt(p));
const gt=([a,b],[c,d])=>a*d>b*c;
const ONE=rat(1),pl=rat(31415926,10000000),pu=rat(31415927,10000000),rho=rat(999,1000);
function atanInv(m,n){let s=rat(0);for(let k=0;k<n;k++)s=add(s,rat(k%2?-1:1,BigInt(2*k+1)*BigInt(m)**BigInt(2*k+1)));return s}
function check(x){if(!x)throw Error("failed")}
check(gt(sub(mul(rat(16),atanInv(5,12)),mul(rat(4),atanInv(239,5))),pl));
check(gt(pu,sub(mul(rat(16),atanInv(5,13)),mul(rat(4),atanInv(239,4)))));

const d=9,T=100000n,ds=BigInt(d),mRat=rat(1000000);
const vals=[null,null,[1,1,1],[9,2,1],[8,1,2],[625,12,2],[243,2,3],[823543,840,3],[65536,24,4],[387420489,15120,4]];
function C(k){let [a,b,e]=vals[k];return mul(rat(a,b),pow(pu,e))}
function integral(u,p){let sum=rat(0),b=1;for(let a=0;a<=p;a++){if(a)b=b*(p+1-a)/a;sum=add(sum,mul(rat((-1)**a*b,2*a+1),sub(ONE,pow(u,2*a+1))))}return sum;}
function anchor(i,U,V){let q=rat(i,T),x=div(sub(ONE,pow(q,2)),add(ONE,pow(q,2))),z=div(mul(rat(2),q),add(ONE,pow(q,2))),r=div(z,x);
 const c=mul(rat(315,256),add(integral(x,4),mul(pow(r,9),integral(z,4))));
 const b9=mul(mul(pow(rat(1,3),9),pow(rat(945,32),8)),mul(pow(pl,4),mul(pow(r,72),pow(integral(z,3),9))));
 check(gt(U,c));check(gt(b9,pow(V,9)));
}
function spectral(U,h,j){
 const A=k=>mul(C(k),pow(U,k-1));
 const t=[null,null];
 for(let k=2;k<=d;k++){const m=div(pow(h,d),A(k)); if(gt(m,ONE))return 0;t[k]=mul(div(pu,rat(2)),sub(ONE,m));}
 const ell=[];
 for(let i=1;i<=d;i++){
  const s=d-i+1;let best=rat(-100);
  for(let k=2;k<=d;k++){const scale=s>k?rat(s-1,k-1):ONE;
   const v=sub(sub(ONE,mul(scale,t[k])),mul(rat(s-1,6),pow(t[k],3)));
   if(gt(v,best))best=v;}
  check(gt(best,rat(0)));
  ell.push(best[0]*T/best[1]-1n);
 }
 check(ell.every(l=>l>0n));
 check(ell.reduce((a,b)=>a+b,0n)<ds*T);
 const goal=pow(div(pow(h,j),A(j)),2*d);
 let count=0;
 for(let mask=0;mask<(1<<d)-1;mask++){
  let f=0, chosen=[], L=ds*T, max=0n, P=1n;
  for(let i=0;i<d;i++){let l=ell[i];if(mask>>i&1){chosen.push(l);L-=l;P*=l;}else{f++;if(l>max)max=l;}}
  if(L<BigInt(f)*max)continue;
  const F=BigInt(f), K=chosen.reduce((a,l)=>a+P/l,0n);
  const numerator=(K*L+F*F*P)**ds;
  const denominator=ds**ds*F**F*P**(ds-1n)*L**(ds-F);
  check(goal[0]*denominator**BigInt(d-j)>goal[1]*numerator**BigInt(d-j));count++;
 }
 check(count>0);
 return count;
}
const table=[[60000,82093,569437,9],[60953,88553,600381,-6],[61731,94039,625853,-6],[62355,98574,646387,-6],[62850,102257,662726,-6],[63237,105189,675523,-6],[63546,107562,685750,-6],[63799,109526,694129,-6],[64011,111188,701152,-6],[64193,112624,707182,-6],[64349,113863,712351,-6],[64484,114942,716824,-6],[64602,115889,720733,-6],[64705,116719,724145,-6],[64794,117438,727093,-6],[64871,118063,729643,-5],[64938,118607,731861,-5],[64997,119088,733815,-5],[65055,119562,735735,-5],[65111,120020,737588,-5],[65166,120471,739408,-5],[65219,120906,741162,-5],[65271,121334,742883,-5],[65322,121755,744570,-5],[65371,122159,746191,-5],[65419,122557,747778,-5],[65465,122938,749299,-5],[65510,123311,750787,-5],[65553,123669,752208,-5],[65595,124018,753596,-5],[65636,124360,754951,-5],[65676,124694,756273,-5],[65715,125020,757561,-5],[65753,125338,758816,-5],[65790,125648,760038,-5],[65827,125959,761260,-5],[65863,126261,762448,-5],[65898,126556,763603,-5],[65932,126842,764725,-5],[65965,127120,765814,-5],[65997,127390,766870,-5],[66028,127652,767893,-5],[66058,127906,768882,-5],[66087,128152,769838,-5],[66115,128389,770762,-5],[66142,128618,771652,-5],[66168,128839,772509,-5],[66193,129051,773333,-5],[66217,129255,774124,-5],[66240,129451,774881,-5],[66263,129647,775639,-5],[66285,129835,776364,-5],[66307,130022,777089,-5],[66332,130236,777912,-5],[66360,130475,778834,-5],[66391,130740,779854,-5],[66426,131040,781006,-5],[66466,131383,782323,-5],[66511,131769,783803,-5],[66562,132207,785480,-5],[66619,132698,787354,-5],[66683,133250,789458,-5],[66755,133873,791823,-5],[66835,134567,794449,-5],[66925,135349,797402,-5],[67025,136221,800681,-5],[67137,137201,804350,-5],[67263,138307,808474,-5],[67403,139542,813051,-5],[67559,140923,818144,-5],[67732,142463,823784,-5],[67928,144218,830162,-4],[68199,146660,838959,-4],[68571,150045,850992,-4],[69080,154734,867369,-4],[69774,161233,889515,-4],[70955,172565,926647,-4],[73362,196646,999684,-3],[75000,213719,1046950,2]];
let prev,pi=0,cases=0,edges=0;
for(const [i,u,v,k] of table){
 check(i>pi&&BigInt(i)<T); pi=i;
 const U=rat(u,1000000),V=rat(v,1000000);
 anchor(i,U,V);
 if(prev===undefined)check(k===9&&gt(pow(mul(rho,V),d),mul(C(d),pow(U,d-1))));
 else if(k>0)check(gt(pow(mul(rho,prev),d),mul(C(k),pow(U,k-1))));
 else {cases+=spectral(U,mul(rho,prev),-k);edges++;}
 prev=V;
}
check(gt(mul(rho,prev),ONE));
console.log("PASS dimension nine: "+table.length+" exact anchors, "+edges+" spectral intervals, "+cases+" feasible spectral masks.");
