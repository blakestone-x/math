// Compare finite permutation invariant-pair moments to exact Poisson moments.
function F(n){let r=1n;for(let i=2;i<=n;i++)r*=BigInt(i);return r}
function C(n,k){if(k<0||n<k)return 0n;let z=1n;for(let j=1;j<=k;j++)z=z*BigInt(n-j+1)/BigInt(j);return z}
function delta(a,b,f){let r=0n;for(let u=0;u<=a;u++)for(let v=0;v<=b;v++)r+=(a+b-u-v)%2?-C(a,u)*C(b,v)*f(u,v):C(a,u)*C(b,v)*f(u,v);return r}
function permCounts(n,i){let p=Array.from({length:n},(_,i)=>i),sum=0n,c=0;
 function visit(j){if(j===n){let f=0,t=0;for(let u=0;u<n;u++)if(p[u]===u)f++;else if(p[p[u]]===u)t++;
   sum+=C(f*(f-1)/2+t/2,i);c++;return}
 for(let k=j;k<n;k++){[p[j],p[k]]=[p[k],p[j]];visit(j+1);[p[j],p[k]]=[p[k],p[j]]}}
 visit(0);return [sum,c]}
let total=0;
for(let i=0;i<=4;i++){let den=F(2*i)*F(i)*(1n<<BigInt(i)),num=0n;
 let f=(a,b)=>C(a*(a-1)/2+b,i);
 for(let a=0;a<=2*i;a++)for(let b=0;b<=i;b++)
   num+=delta(a,b,f)*(den/(F(a)*F(b)*(1n<<BigInt(b))));
 let [obs,n]=permCounts(2*i,i);if(num*BigInt(n)!==obs*den)throw Error("mismatch "+i);total+=n;
 console.log("i",i,"Poisson",String(num)+"/"+String(den),"finite n",2*i,"sum",String(obs),"perms",n)}
for(let n=0;n<=40;n++){let integ=0n;for(let j=0;j<=n;j++)integ+=(j%2?-1n:1n)*C(n,j);if(integ!==(n===0?1n:0n))throw Error("integral mismatch")}
console.log("PASS",total,"permutations; 5 exact coefficient identities; 41 Laguerre integral identities");