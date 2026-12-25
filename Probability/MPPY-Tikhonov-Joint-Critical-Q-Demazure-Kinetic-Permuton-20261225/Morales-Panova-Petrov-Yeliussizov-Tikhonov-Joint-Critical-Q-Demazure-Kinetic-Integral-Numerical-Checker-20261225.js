/* Supplemental deterministic numerical check, no exact proof or certified rounding. Run node checker.js. */
const result = (function(){
// Deterministic numerical sanity check, not proof or exact verification.
// Compare the polynomial pair scheme with the explicit integral-series solution.
function euler(n,a,b,x,y) {
 const f=Array.from({length:n+1},(_,i)=>+(i/n<=x));
 for(let i=2;i<=n;i++) for(let j=1;j<i;j++) {
  const h=f[i],v=f[j],d=(a*(1-h)*v-b*h*(1-v))/n;
  f[i]+=d; f[j]-=d;
 }
 let z=0; for(let j=1;j<=Math.floor(n*y+1e-8);j++) z+=f[j];
 return z/n;
}
function exact(a,eta,x,y) {
 const b=a+eta,g=z=>Math.exp(a*z)*(eta===0?Math.min(z,x):Math.expm1(eta*Math.min(z,x)));
 function J(k,s) {
  if(!k)return g(s); if(s===0)return 0;
  let f=0;for(let j=2;j<k;j++)f+=Math.log(j);
  const integrand=z=>Math.pow(s-z,k-1)*g(z)*Math.exp(-f);
  let out=0;
  for(const [lo,hi] of [[0,Math.min(s,x)],[Math.min(s,x),s]]) {
    const m=1000,h=(hi-lo)/m;
    if(h>0) {let v=integrand(lo)+integrand(hi);for(let j=1;j<m;j++)v+=(j%2?4:2)*integrand(lo+j*h);out+=v*h/3;}
  }
  return out;
 }
 let w=0, fac=1,pow=1;
 for(let k=0;k<60;k++){if(k){fac*=k;pow*=a*b;}
   w+=pow*(Math.pow(y,k)*J(k,1)-J(k,y))/fac;
   if(k>Math.max(10,2*Math.sqrt(a*b))&&Math.abs(pow/fac/fac)<1e-14)break;
 }
 const z=Math.exp(-a-b*y)*w;
 return x-(eta===0?z:Math.log1p(z)/eta);
}
const out=[];
for(const [a,eta] of [[0,0],[0,3],[.5,0],[1.5,0],[1.5,.2],[1.5,2],[1.5,10],[3,3],[6,8]]){
 let es=[0,0,0], nset=[100,400,1600];
 for(let x of [.2,.5,.8])for(let y of [.1,.4,.7,.9]){
   const v=exact(a,eta,x,y);
   if(!Number.isFinite(v)||v<Math.max(0,x+y-1)-1e-6||v>Math.min(x,y)+1e-6)throw Error("CDF bound "+[a,eta,x,y,v]);
   for(let i=0;i<nset.length;i++) es[i]=Math.max(es[i],Math.abs(v-euler(nset[i],a,a+eta,x,y)));
 }
 if(es[2]>0.01||es[1]>es[0]*1.01+1e-9||es[2]>es[1]*1.01+1e-9)throw Error("convergence "+[a,eta,es]);
 out.push({a,eta,error:es});
}
return out;
})();
console.log(JSON.stringify(result,null,2));
