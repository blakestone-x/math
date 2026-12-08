'use strict';
// Exact replay for the odd, exactly-three-prime case of A245212.
// Node.js 18+. No floating-point decisions are used.
function abs(x){return x<0n?-x:x;}
function gcd(a,b){a=abs(a);b=abs(b);while(b){let r=a%b;a=b;b=r;}return a;}
function Q(a,b=1n){if(b<=0n)throw Error('denominator');const g=gcd(a,b);return [a/g,b/g];}
const one=Q(1n),two=Q(2n);
function add([a,b],[c,d]){return Q(a*d+c*b,b*d);}
function mul([a,b],[c,d]){return Q(a*c,b*d);}
function sign([a,b],[c,d]){const x=a*d-c*b;return x<0n?-1:x>0n?1:0;}
function loc(p,e){
 let x=1n,H=1n,S=1n;
 for(let i=1n;i<=e;i++){x*=p;H+=(i+1n)*x;S+=x;}
 return [H,S,(e+1n)*x];
}
function box(fH,fS,J,E){
 const top=J.map(p=>{const [H,S,U]=loc(p,E);return [Q(H,U),Q(S,U)];});
 let plus=0,minus=0,valTop;
 for(let mask=0;mask<1<<J.length;mask++){
   let H=fH,S=fS;
   for(let i=0;i<J.length;i++){
     if(mask&(1<<i)){H=mul(H,top[i][0]);S=mul(S,top[i][1]);}
     else{H=mul(H,Q(J[i],J[i]-1n));S=Q(0n);}
   }
   const z=sign(add(H,S),two);
   if(z>0)plus++;if(z<0)minus++;
   if(mask===(1<<J.length)-1)valTop=z;
 }
 return valTop>0&&!minus||valTop<0&&!plus;
}
const stats=[];
function visit(H,S,U,J,s){
 s.nodes++;
 if(J.length===1){
  let p=J[0],Z=abs((p-1n)*S-H);
  s.rays++;
  if(!Z)throw Error('zero ray bracket');
  for(let e=1n,power=p;power<=Z;power*=p,e++){
   if(Z%power)break;
   const [Hp,Sp,Up]=loc(p,e);
   s.checked++;
   if(H*Hp+S*Sp===2n*U*Up)throw Error('odd solution');
  }
  return;
 }
 let E=1n;
 const HH=Q(H,U),SS=Q(S,U);
 while(!box(HH,SS,J,E)){E*=2n;if(E>16384n)throw Error('unexpected threshold');}
 s.maxE=Math.max(s.maxE,Number(E));
 for(let i=0;i<J.length;i++){
  let p=J[i],rest=J.filter((v,j)=>j!==i);
  for(let e=1n;e<E;e++){
   const [Hp,Sp,Up]=loc(p,e);
   visit(H*Hp,S*Sp,U*Up,rest,s);
  }
 }
}
for(const last of [7n,11n,13n]){
 const s={last:Number(last),nodes:0,rays:0,checked:0,maxE:0};
 visit(1n,1n,1n,[3n,5n,last],s);stats.push(s);console.log(JSON.stringify(s));
}

if(JSON.stringify(stats.map(s=>Object.values(s)))!==JSON.stringify(
  [[7,2734,2688,1402,256],[11,8852,8758,3754,512],[13,36136,35946,17252,2048]]))
 throw Error('coverage counters');
// Mixed-freeze finite exceptions: if u|e+1 then e>=u-1, and v^e|G.
// For min(u,v) in {3,5}, G<=9217 and e>=2, so v<=96 and
// 3^(u-1)<=9217 implies u<=9. Check a deliberate superset.
function prime(p){for(let d=2n;d*d<=p;d++)if(p%d===0n)return false;return p>=2n;}
const retained=[];
for(let u=3n;u<=11n;u+=2n)for(let v=3n;v<=97n;v+=2n){
 if(u===v||!prime(u)||!prime(v))continue;
 const w=u<v?u:v;if(w!==3n&&w!==5n)continue;
 for(let A=1n;A<=2n*w;A++){
  const t=1n<<A,G=(A-1n)*t+1n;
  for(let e=u-1n,Y=v**e;Y<=G;Y*=v,e++){
   if((e+1n)%u||G%Y)continue;
   const [H]=loc(v,e),L=t*A*(e+1n)*(u-1n)*Y,R=G*u*H;
   if(L===R)throw Error('mixed freeze exception');
   retained.push([u,v,e,A,L,R].map(Number));
  }
 }
}
if(JSON.stringify(retained)!=='[[3,7,2,4,18816,23814]]')throw Error('mixed case coverage');
// Check vertex behavior on the known dyadic equality: both constants normalized
// from m=1 equal one; at v=2, H(2^e)/U(2^e)+sigma(2^e)/U(2^e)=2.
// The degenerate box must not be rejected.
for(const e of [1n,2n,16n,64n]){
 const [H,S,U]=loc(2n,e);if(H+S!==2n*U||box(one,one,[2n],e))throw Error('dyadic control');
}
console.log(JSON.stringify({mixedExceptionalTuples:retained,oddEqualities:0}));
