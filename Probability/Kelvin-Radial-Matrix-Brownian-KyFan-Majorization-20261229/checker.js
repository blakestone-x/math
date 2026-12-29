// Exact rational Jacobian diagnostics, Node.js. No simulation or approximate arithmetic.
const gcd=(a,b)=>{a=a<0n?-a:a;while(b){[a,b]=[b,a%b]}return a};
const R=(n,d=1n)=>{if(d<0n){n=-n;d=-d}let g=gcd(n,d);return [n/g,d/g]};
const add=([a,b],[c,d])=>R(a*d+c*b,b*d), neg=([a,b])=>[-a,b], sub=(x,y)=>add(x,neg(y));
const inv2=x=>R(1n,x*x), half=([a,b])=>R(a,2n*b);
function grad(r,k,a,kind){
 let p=r.length,g=[];
 for(let i=0;i<p;i++){let s=R(0n);
  if(i<k){
   if(kind==="wishart"){
    s=sub(s,R(a,2n*r[i]*r[i]));
    for(let j=0;j<k;j++)if(j!==i)s=sub(s,inv2(r[i]+r[j]));
    for(let j=k;j<p;j++)s=sub(s,half(add(inv2(r[i]-r[j]),inv2(r[i]+r[j]))));
   }else for(let j=k;j<p;j++)s=sub(s,inv2(r[i]-r[j]));
  }else{
   for(let j=0;j<k;j++)s=add(s,kind==="wishart"?half(sub(inv2(r[j]-r[i]),inv2(r[j]+r[i]))):inv2(r[j]-r[i]));
  }g.push(s);
 }return g;
}
let fixtures=0,wishart=0,dyson=0,full=0;
function visit(r){
 fixtures++;let p=r.length;
 for(let k=1;k<=p;k++){
  for(let a of [1n,2n,3n]){
   let g=grad(r,k,a,"wishart");
   for(let j=1;j<=p;j++)if(j!==k){
    let d=j===p?g[j-1]:sub(g[j-1],g[j]);
    if(d[0]<=0n)throw Error("Wishart sign");wishart++;
   }
  }
  let g=grad(r,k,0n,"dyson");
  for(let j=1;j<=p;j++)if(j!==k){
   let d=j===p?g[j-1]:sub(g[j-1],g[j]);
   if(k===p){if(d[0]!==0n)throw Error("trace");full++;}
   else{if(d[0]<=0n)throw Error("Dyson sign");dyson++;}
  }
 }
}
function go(p,max,r=[]){if(r.length===p){visit(r);return}for(let i=max;i>=p-r.length;i--)go(p,i-1,[...r,BigInt(i)]);}
for(let p=2;p<=7;p++)go(p,12);
console.log({fixtures,wishart,dyson,full});
