// Independent exact finite algebra diagnostic Q(sqrt2,sqrt3,i), no floating point.
// Exhaust admissible eighth-root V and unit ordinary coordinate factors for d=1,2;
// this verifies low-rank substitutions, while the separate analytic audit proves exhaustion.
"use strict";
const z=(...a)=>({a:Array.from({length:8},(_,i)=>BigInt(a[i]??0)),d:1n});
const add=(x,y)=>({a:x.a.map((v,i)=>v*y.d+y.a[i]*x.d),d:x.d*y.d});
const mul=(x,y)=>{const a=Array(8).fill(0n);for(let i=0;i<8;i++)for(let j=0;j<8;j++){let b=i&j;let c=(b&1?2n:1n)*(b&2?3n:1n)*(b&4?-1n:1n);a[i^j]+=x.a[i]*y.a[j]*c;}return {a,d:x.d*y.d};};
const neg=x=>({a:x.a.map(v=>-v),d:x.d});
const div2=x=>({a:x.a,d:x.d*2n});
const eq=(x,y)=>x.a.every((v,i)=>v*y.d===y.a[i]*x.d);
const isGaussianInteger=x=>x.a.every((v,i)=>i===0||i===4?v%x.d===0n:v===0n);
const one=z(1),r=z(0,1),r6=z(0,0,0,1),i=z(0,0,0,0,1);
const omega=div2(add(r,mul(i,r)));
const v=[one];for(let j=1;j<8;j++)v.push(mul(v[j-1],omega));
const unit=[v[0],v[2],v[4],v[6]];
const unitInv=[v[0],v[6],v[4],v[2]];
let candidates=0,valid=0,cases=0;
for(let d=1;d<=2;d++){
 const N=1<<d,s=d===1?r:z(2);
 const as=d===1?[div2(add(r,r6)),div2(add(r,neg(r6)))]:[add(one,r),add(one,neg(r))];
 for(let f=0;f<(d===1?2:8);f++){
   const M=d===1?[[f]]:[[f&1,(f>>1)&1],[(f>>1)&1,(f>>2)&1]];
   const B=(x,y)=>{let b=0;for(let a=0;a<d;a++)for(let c=0;c<d;c++)b^=((x>>a)&1)*((y>>c)&1)*M[a][c];return b?-1:1};
   const nd=Array.from({length:N-1},(_,j)=>j+1).every(x=>Array.from({length:N},(_,y)=>y).some(y=>B(x,y)===-1));
   const alt=Array.from({length:N},(_,x)=>x).every(x=>B(x,x)===1);
   for(let g=1;g<N;g++)for(const a of as){
      cases++;let found=0;const h=d===1?-1:Array.from({length:N},(_,x)=>x).find(x=>x!==0&&x!==g);
      for(let k=0;k<8;k++)for(let u=0;u<(d===1?1:4);u++){
       candidates++;
       const X=Array(N);X[0]=mul(a,v[(8-k)%8]);X[g]=mul(a,v[k]);
       if(d===2){X[h]=mul(unit[u],v[(8-k)%8]);X[h^g]=mul(unitInv[u],v[k]);}
       const good=Array.from({length:N},(_,x)=>x).every(x=>{
         let S=z(0);for(let y=0;y<N;y++)S=add(S,B(x,y)===1?X[y]:neg(X[y]));
         return eq(S,mul(s,mul(v[(8-k)%8],X[x^g])));
       });
       if(good){found++;valid++;}
      }
      const expect=nd&&(d===1||!alt)?2:0;
      if(found!==expect)throw Error(JSON.stringify({d,f,g,found,expect}));
   }
 }
}
let n32Checks=0;
for(const a of [add(z(0,2),z(3)),add(z(0,2),z(-3))]){
 for(let k=0;k<8;k++){
 const inv=v[(8-k)%8], c=add(add(mul(z(0,4),inv),z(-1)),neg(mul(inv,inv)));
 if(isGaussianInteger(mul(a,c)))throw Error("N32 nondegenerate obstruction failed");
 n32Checks++;
 }
 for(const V of [1,-1]){
 const c=add(z(0,4),z(-2*V));
 if(isGaussianInteger(mul(a,c)))throw Error("N32 degenerate obstruction failed");
 n32Checks++;
 }
}
console.log(JSON.stringify({cases,candidates,valid,n32Checks,failures:0}));

