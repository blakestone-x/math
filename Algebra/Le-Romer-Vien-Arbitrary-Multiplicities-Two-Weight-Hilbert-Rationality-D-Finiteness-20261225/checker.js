// Exhaustive regression for one-orbit symmetric monoids with 2 distinct weights and multiplicities.
function compositions(n,m){if(n===1)return [[m]];const out=[];for(let k=0;k<=m;k++)for(const v of compositions(n-1,m-k))out.push([k,...v]);return out;}
function gcd(a,b){return b?gcd(b,a%b):a;}
function vectors(n,a,b,p,q){const out=[];function rec(i,x,p,q){if(p<0||q<0||p+q>n-i)return;if(i===n){out.push(x);return}rec(i+1,[...x,0],p,q);if(p)rec(i+1,[...x,a],p-1,q);if(q)rec(i+1,[...x,b],p,q-1);}rec(0,[],p,q);return out;}
function cert(x,a,b,p,q,r){
 const g=gcd(a,b);if(x.some(y=>y%g))return false;
 a/=g;b/=g;x=x.map(y=>y/g);
 let U=0,up=0;
 for(const y of x){
 let u=0,w=0;for(;u<b;u++)if((y-a*u)%b===0)break;
 for(;w<a;w++)if((y-b*w)%a===0)break;
 const D=(y-a*u-b*w)/(a*b);
 if(!Number.isInteger(D)||D<0)return false;
 const d=Math.min(D,Math.floor((r-u-w-a*D)/(b-a)));
 if(d<0)return false;U+=u;up+=d;
 }
 const K=(p*r-U)/b;return Number.isInteger(K)&&K>=0&&K<=up;
}
let tests=0;
for(let a=1;a<=2;a++)for(let b=a+1;b<=4;b++)for(let p=1;p<=3;p++)for(let q=1;q<=3;q++){
 if(p+q>4)continue;
 for(let n=1;n<=4;n++){
 let f=new Set([Array(n).fill(0).join(',')]);const gens=vectors(n,a,b,p,q);
 for(let r=0;r<=3;r++){
  for(const x of compositions(n,(a*p+b*q)*r)){
   if(cert(x,a,b,p,q,r)!==f.has(x.join(',')))throw Error(JSON.stringify({a,b,p,q,n,r,x}));
   tests++;
  }
  const f2=new Set;for(const key of f){const x=key.split(',').map(Number);for(const y of gens)f2.add(x.map((z,i)=>z+y[i]).join(','));}f=f2;
 }
 }}
console.log({tests,status:'PASS'});