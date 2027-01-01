// Exact BigInt certificate; run with Node.js. No floating-point decisions.
const assert = (b,msg) => {if (!b) throw Error(msg)};
const period=w=>[...[...w].reverse().join("")+w].map(c=>c+c).join("");
function checkUpper(){
 const c=period("AABAB"), D=c.length, Q=10n**9n;
 let u=Array.from({length:D},()=>Array(D).fill(0n));
 for(let step=1;step<=79;step++){
  const v=Array.from({length:D},()=>Array(D).fill(0n)); let equal=true;
  for(let i=0;i<D;i++)for(let j=i%2;j<D;j+=2){
   let S=0n;for(let k=1-i%2;k<D;k+=2)if(c[k]===c[i])
     S+=u[(i+1)%D][k]*u[(k+1)%D][j];
   v[i][j]=(i===j?Q:0n)+(S+3n*Q-1n)/(3n*Q);
   if(v[i][j]!==u[i][j])equal=false;
  }
  if(step===79)assert(equal,"step 79 must equal step 78");
  u=v;
 }
 let max=0n;
 for(let i=0;i<D;i++)for(let j=0;j<D;j++){
  if(i%2!==j%2){assert(u[i][j]===0n,"opposite parity");continue}
  let S=0n;for(let k=0;k<D;k++)if(k%2!==i%2&&c[k]===c[i])
    S+=u[(i+1)%D][k]*u[(k+1)%D][j];
  assert(3n*Q*(u[i][j]-(i===j?Q:0n))>=S,"supersolution");
  if(u[i][j]>max)max=u[i][j];
 }
 assert(max===1013720515n,"maximum certificate entry");
 return max;
}
function checkLower(){
 const c=period("AAABB"),D=c.length,N=210;
 const f=Array.from({length:D},()=>Array(N+1).fill(0n));
 for(let i=0;i<D;i++)f[i][0]=1n;
 for(let l=1;l<=N;l++)for(let i=0;i<D;i++){
  let v=0n;for(let r=0;r<l;r++)if(c[i]===c[(i+2*r+1)%D])
     v+=f[(i+1)%D][r]*f[(i+2*r+2)%D][l-r-1];
  f[i][l]=v;
 }
 const moment=f[0][N], threshold=3n**210n;
 assert(moment===20927671918986957306637390658424708728489764015236205627316529953253160919984536218461344445444915200n,"grouped moment");
 assert(threshold===15684240429131529254685698284890751184639406145730291592802676915731672495230992603635422093849215049n,"threshold");
 assert(moment>threshold,"strict lower bound");
 return {moment,threshold};
}
const U=checkUpper(),L=checkLower();
console.log("PASS",U.toString(),L.moment.toString(),L.threshold.toString());

 // Complete short-word comparisons, all lengths 3..7, excluding the two grouped orders.
 // z values are exact rationals with denominator 10000; moment length m=40.
 const table=[
 [3,1,3476,1,105],
 [4,1,3254,1,124],[4,2,3404,3,88],
 [5,1,3108,2,122],[5,2,3275,5,88],
 [6,1,3008,2,139],[6,2,3165,8,95],[6,3,3211,9,86],
 [7,1,2936,3,145],[7,2,3078,11,134],[7,3,3138,18,90]];
 const reverse=w=>[...w].reverse().join("");
 function moment(w,m){
   const c=period(w),D=c.length,N=2*w.length*m;
   const f=Array.from({length:D},()=>Array(N+1).fill(0n));
   for(let i=0;i<D;i++)f[i][0]=1n;
   for(let l=1;l<=N;l++)for(let i=0;i<D;i++){
     let v=0n;for(let r=0;r<l;r++)if(c[i]===c[(i+2*r+1)%D])
       v+=f[(i+1)%D][r]*f[(i+2*r+2)%D][l-r-1];
     f[i][l]=v;
   }
   return f[0][N];
 }
 function upperAt(w,num,den){
   const c=period(w),D=c.length,Q=10n**10n,div=den*Q;
   let u=Array.from({length:D},()=>Array(D).fill(0n));
   for(let step=1;step<=200;step++){
     const v=Array.from({length:D},()=>Array(D).fill(0n));let equal=true;
     for(let i=0;i<D;i++)for(let j=i%2;j<D;j+=2){
       let S=0n;for(let k=1-i%2;k<D;k+=2)if(c[i]===c[k])
          S+=u[(i+1)%D][k]*u[(k+1)%D][j];
       v[i][j]=(i===j?Q:0n)+(num*S+div-1n)/div;
       if(v[i][j]!==u[i][j])equal=false;
     }
     u=v;
     if(!equal)continue;
     for(let i=0;i<D;i++)for(let j=0;j<D;j++){
       if(i%2!==j%2){assert(u[i][j]===0n,"parity");continue}
       let S=0n;for(let k=0;k<D;k++)if(i%2!==k%2&&c[i]===c[k])
         S+=u[(i+1)%D][k]*u[(k+1)%D][j];
       assert(div*(u[i][j]-(i===j?Q:0n))>=num*S,"short supersolution");
     }
     return step;
   }
   throw Error("no exact upper certificate: "+w);
 }
 let total=0;
 for(const [d,p,z,numCases,maxSteps] of table){
   const q=d-p, grouped="A".repeat(p)+"B".repeat(q),den=10000n,num=BigInt(z);
   const m=40,pairCount=BigInt(2*d*m);
   const v=moment(grouped,m);
   assert(v*num**pairCount>den**pairCount,"short grouped moment");
   let cases=0,max=0;
   for(let mask=0;mask<2**d;mask++){
     const w=Array.from({length:d},(_,i)=>(mask>>i)&1?"A":"B").join("");
     if(w.split("A").length-1!==p||w===grouped||w===reverse(grouped)||w>reverse(w))continue;
     cases++;max=Math.max(max,upperAt(w,num,den));
   }
   assert(cases===numCases&&max===maxSteps,"short case count/step maximum");
   total+=cases;
   console.log("PASS short",d,p,z,cases,max);
 }
 assert(total===63,"total representative short words");
 console.log("PASS all 63 nongrouped representatives");
