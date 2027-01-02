// SP61 independent finite diagnostic. Exact BigInt piecewise-constant
// transfer recurrence across rational jumps; numeric smooth mixed jumps.
function pow(a,n){return a**BigInt(n)}
function exact(){
 let pass=0;
 for(let n=3;n<=100;n++)for(let q=2;q<=9;q++)for(let p=1;p<q;p++)for(let g of [0,1,2]){
   // gamma=g/2, compare integer scaled sample arguments at a=p/q.
   let j0=0;while(j0<n&&q*(2*j0+g)<2*n*p)j0++;
   if(j0===0||j0===n)continue;
   let d=(q*(2*j0+g-1)<2*n*p)?9n:16n;
   let a=1n,b=10n; // D_0, D_1 (left sample)
   for(let i=1;i<n;i++){
     let bi=i<j0?10n:17n,ci=i<j0?9n:(i===j0?d:16n);
     [a,b]=[b,bi*b-ci*a];
   }
   let DL=(pow(9n,j0+1)-1n)/8n,DLprev=(pow(9n,j0)-1n)/8n;
   let Dcross=17n*DL-d*DLprev,Rcnt=n-j0;
   // Multiply by 15 to avoid rational intermediate coefficients.
   let closed=(Dcross-DL)*pow(16n,Rcnt)+(16n*DL-Dcross);
   if(15n*b!==closed)throw Error("exact interface mismatch");
   pass++;
 }
 return pass
}
function numeric(n,gamma){
 let jumps=[0.25,Math.SQRT2/2], e=[0,...jumps,1],
   L0=[4,5,4.5], slopes=[0.15,-.10,.05], bet=[.04,.09,.0625], bi=[.01,-.02,.01];
 let pars=(x,side=0)=>{
   let j=0;while(j<jumps.length&&(x>jumps[j]||x===jumps[j]&&side>=0))j++;
   let t=x-e[j],L=L0[j]*Math.exp(slopes[j]*t),B=bet[j]+bi[j]*t;
   return {L,B,b:L*(1+B),c:L*Math.sqrt(B)}
 };
 let cur=0,tot=0;
 for(let i=0;i<n;i++){
   let p=pars((i+gamma)/n);
   // Form midpoint directly instead of subtracting from rounded x_i.
   cur=i===0?p.b:p.b-pars((i+gamma-.5)/n).c**2/cur;tot+=Math.log(cur);
 }
 let integ=0;
 for(let j=0;j<3;j++){let w=e[j+1]-e[j];integ+=Math.log(L0[j])*w+slopes[j]*w*w/2}
 let a=pars(0),z=pars(1),constant=(gamma-.5)*Math.log(z.L/a.L)-.5*Math.log((1-a.B)*(1-z.B));
 for(let t of jumps){
   let p=pars(t,-1),q=pars(t,1),theta=Math.ceil(n*t-gamma)-(n*t-gamma);
   let Dc=(theta<.5?p.c:q.c)**2;
   constant+=(.5-theta)*Math.log(q.L/p.L)+Math.log1p(-Dc/(p.L*q.L))-.5*Math.log((1-p.B)*(1-q.B));
 }
 return Math.abs(tot-n*integ-constant)
}
let exactCount=exact(),maxErr=0,lastErr=0;
for(let n of [1000,2000,4000,8000])for(let gamma of [0,.5,1]){
 let err=numeric(n,gamma);if(err>2e-5)throw Error("numeric drift");maxErr=Math.max(maxErr,err);if(n===8000)lastErr=Math.max(lastErr,err)
}
console.log(JSON.stringify({exactCount,numericCases:12,maxErr,lastErr}));
