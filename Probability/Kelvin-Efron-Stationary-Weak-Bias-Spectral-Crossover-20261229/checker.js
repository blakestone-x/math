// Efron exact rational survival/catalan and finite convolution energy identities.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let r=a%b;a=b;b=r}return a||1n}
class Q{constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero");if(b<0n){a=-a;b=-b}let g=gcd(a,b);this.a=a/g;this.b=b/g}add(v){return new Q(this.a*v.b+v.a*this.b,this.b*v.b)}sub(v){return new Q(this.a*v.b-v.a*this.b,this.b*v.b)}mul(v){return new Q(this.a*v.a,this.b*v.b)}div(v){return new Q(this.a*v.b,this.b*v.a)}eq(v){return this.a===v.a&&this.b===v.b}pow(n){return new Q(this.a**BigInt(n),this.b**BigInt(n))}}
const Z=new Q(0),O=new Q(1),T=new Q(2),q=(n)=>new Q(n);
function cat(n){let c=1n;for(let i=0;i<n;i++)c=c*BigInt(2*(2*i+1))/BigInt(i+2);return c}
let survival=0,seconds=0,energy=0;
for(let b=3;b<=20;b++)for(let a=Math.floor(b/2)+1;a<b;a++){
 const p=new Q(a,b),r=O.sub(p),d=p.mul(T).sub(O),rr=r.div(p),pi0=d.div(p.mul(T)),nmax=23;
 const ds=[d.pow(2)];
 // independently calculate killed-walk survival from stationary |D_1|>0.
 for(let j=1;j<=nmax;j++){
   let memo=new Map;
   function surv(s,n){if(!s)return Z;if(!n||s>n)return O;let key=s+','+n;if(memo.has(key))return memo.get(key);let v=p.mul(surv(s-1,n-1)).add(r.mul(surv(s+1,n-1)));memo.set(key,v);return v}
   let sum=pi0.div(p).mul(rr.pow(j-1)).div(O.sub(rr));
   for(let s=1;s<j;s++)sum=sum.add(pi0.div(p).mul(rr.pow(s-1)).mul(surv(s,j-1)));
   ds.push(d.pow(2).mul(sum));survival++;
 }
 function w(k){return d.pow(3).mul(new Q(cat(k-1),2n)).mul(p.mul(r).pow(k-1))}
 for(let j=1;j<nmax;j++){let got=ds[j-1].sub(ds[j].mul(T)).add(ds[j+1]);let want=j%2?Z:w(j/2);if(!got.eq(want))throw Error('Catalan second difference');seconds++}
 // Compare exact gap form (all lags d_j) against independently convolved integer vectors plus tail identity.
 for(let m=1;m<=15;m++)for(let trial=0;trial<7;trial++){
   let x=Array.from({length:m},(_,i)=>BigInt(((i+1)*(trial+3)*13+(a+b)*(i+trial+2))%11-5));
   let lhs=Z,S=0n,A=0n;
   for(let i=0;i<m;i++){S+=x[i];for(let j=0;j<m;j++){let prod=x[i]*x[j];lhs=lhs.add(ds[Math.abs(i-j)].mul(new Q(prod)));A+=BigInt(Math.abs(i-j))*prod}}
   let rhs=Z,sumW=Z,sumNW=Z,K=Math.ceil(m/2);
   for(let k=1;k<K;k++){
     let conv=Array(m+2*k-1).fill(0n);for(let i=0;i<m;i++)for(let j=0;j<2*k;j++)conv[i+j]+=x[i];
     let norm=conv.reduce((u,v)=>u+v*v,0n),wk=w(k);
     rhs=rhs.add(wk.mul(new Q(norm)));sumW=sumW.add(wk);sumNW=sumNW.add(wk.mul(q(2*k)));
   }
   let tailW=d.pow(3).div(p.mul(T)).sub(sumW),tailNW=d.pow(2).sub(sumNW);
   rhs=rhs.add(tailNW.mul(new Q(S*S))).sub(tailW.mul(new Q(A)));
   if(!lhs.eq(rhs))throw Error('energy');energy++;
 }
}
console.log({survival,seconds,energy});
