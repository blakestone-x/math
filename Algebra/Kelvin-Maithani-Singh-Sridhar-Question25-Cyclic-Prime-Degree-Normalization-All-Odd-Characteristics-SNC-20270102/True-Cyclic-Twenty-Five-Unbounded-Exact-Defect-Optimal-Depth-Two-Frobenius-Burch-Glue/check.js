// Exact F25 diagnostic, no external dependencies; not a substitute for proof.
const mod=x=>((x%5)+5)%5;
const add=(a,b)=>mod(a%5+b%5)+5*mod(Math.floor(a/5)+Math.floor(b/5));
const neg=a=>mod(-a%5)+5*mod(-Math.floor(a/5));
const sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>{let x=a%5,y=Math.floor(a/5),u=b%5,v=Math.floor(b/5);return mod(x*u+2*y*v)+5*mod(x*v+y*u)};
function pow(a,n){let r=1;while(n){if(n&1)r=mul(r,a);a=mul(a,a);n>>=1}return r}
const inv=a=>{if(!a)throw Error("zero");return pow(a,23)};
const div=(a,b)=>mul(a,inv(b));
const N=4;
function pmul(a,b){let c=Array(N).fill(0);for(let i=0;i<N;i++)for(let j=0;i+j<N;j++)c[i+j]=add(c[i+j],mul(a[i],b[j]));return c}
function pinv(a){let b=Array(N).fill(0);b[0]=inv(a[0]);for(let i=1;i<N;i++){let s=0;for(let j=1;j<=i;j++)s=add(s,mul(a[j],b[i-j]));b[i]=neg(mul(b[0],s))}return b}
function A(u,v){const r2=[1,mul(2,u),u,0],r4=[1,mul(4,u),u,mul(4,u)];return pmul(pinv(pmul(r2,r4)),[1,0,0,mul(3,v)])}
function P(u){return add(add(pow(u,3),pow(u,2)),mul(3,u))}
let checkJet=0,checkElim=0;
for(let u=0;u<25;u++)for(let v=0;v<25;v++){
  const H=pmul(A(u,v),pinv(A(pow(u,5),pow(v,5))));
  const l=sub(pow(u,5),u),w=add(sub(P(u),P(pow(u,5))),mul(3,sub(v,pow(v,5))));
  const exp=[1,l,div(mul(l,sub(l,1)),2),add(mul(mul(l,sub(l,1)),sub(l,2)),w)];
  if(H.some((x,i)=>x!==exp[i]))throw Error("jet mismatch "+JSON.stringify({u,v,H,exp}));checkJet++;
}
for(let f=0;f<25;f++)for(let g=0;g<25;g++)for(let t=1;t<25;t++){
  let s=10,k=22,u=div(f,pow(t,s)),v=add(mul(2,pow(u,3)),div(g,pow(t,k)));
  let l=sub(pow(u,5),u),w=add(sub(P(u),P(pow(u,5))),mul(3,sub(v,pow(v,5))));
  let R=sub(w,div(mul(l,sub(pow(l,2),1)),2));
  let B=add(add(sub(sub(mul(4,pow(f,11)),mul(pow(f,10),pow(t,s))),mul(3,pow(g,5))),mul(pow(f,7),pow(t,4*s))),add(mul(pow(f,2),pow(t,9*s)),mul(mul(3,g),pow(t,11*s-k))));
  if(mul(pow(t,11*s),R)!==B)throw Error("R B mismatch");checkElim++;
}
console.log(JSON.stringify({domain:"F25 exact integer pairs",jet_checks:checkJet,elimination_checks:checkElim,pass:true}));
