// Exact finite fixed-domain-point count versus bridge/gap distribution.
function C(n,k){if(k<0||n<k)return 0n;let z=1n;for(let j=1;j<=k;j++)z=z*BigInt(n-j+1)/BigInt(j);return z}
function pop(x){let c=0;for(;x;x&=x-1)c++;return c}
let cases=0,pairs=0,coeffs=0;
for(let N=1;N<=8;N++)for(let m=0;m<=N;m++){
 let subs=[];for(let u=0;u<(1<<N);u++)if(pop(u)===m){let a=[];for(let j=0;j<N;j++)if(u>>j&1)a.push(j);subs.push(a)}
 let obs=new Array(m+1).fill(0n),pred=new Array(m+1).fill(0n);
 for(let u of subs)for(let v of subs){let f=0;for(let j=0;j<m;j++)f+=+(u[j]===v[j]);obs[f]++;pairs++}
 for(let c=0;c<=m;c++){let a=m-c,g=2*a+1;if(2*a+c>N)continue;
   let unions=C(N,2*a+c);
   if(a===0){pred[c]+=unions;continue}
   for(let r=1;r<=a;r++){
     let z=r+1,bridge=BigInt(r)*(1n<<BigInt(r))*C(2*a-r-1,a-r)/BigInt(a);
     for(let f=0;f<=c;f++){
       let w=z===g?(f===c?1n:0n):C(f+z-1,z-1)*C(c-f+g-z-1,g-z-1);
       pred[f]+=unions*bridge*w;
     }
   }
 }
 for(let f=0;f<=m;f++){if(obs[f]!==pred[f])throw Error(JSON.stringify({N,m,f,obs:String(obs[f]),pred:String(pred[f])}));coeffs++}
 cases++;
}
console.log("PASS",cases,"(N,m) cases;",pairs,"ordered subset pairs;",coeffs,"fixed-count coefficients");