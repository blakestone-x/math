// Exact Paley Hadamard parity-profile checker for all odd crowns k>=7.
// No symmetry or approximation. Enumerates every odd subset at n=12,20, and exact DP.
function pc(x){x=x>>>0;x=x-((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0x0f0f0f0f)*0x01010101)>>>24}
function profiles(q){
 const n=q+1,Q=new Set();for(let j=1;j<q;j++)Q.add(j*j%q);
 const H=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===0?1:j===0?-1:i===j?1:Q.has((i-j+q)%q)?1:-1));
 const m=H.map(row=>row.reduce((s,v,i)=>s|(v===-1?1<<i:0),0));
 for(let i=0;i<n;i++)for(let j=0;j<=i;j++)if(n-2*pc(m[i]^m[j])!==(i===j?n:0))throw Error("not orthogonal");
 const masks=new Uint32Array(1<<n),prof=new Map();let nonzero=0;
 for(let R=1;R<1<<n;R++){
   const b=R&-R,i=31-Math.clz32(b);masks[R]=masks[R^b]^m[i];
   if(pc(R)%2===0)continue;
   let odd=[],even=[],sign=1,ok=true;
   for(let i=0;i<n;i++){let v=n-2*pc(masks[R]^m[i]),a=Math.abs(v);
     if(R>>i&1){if(!v){ok=false;break}if(v<0)sign=-sign;odd.push(a);}else even.push(a);
   }
   if(!ok)continue;nonzero++;
   odd.sort((a,b)=>a-b);even.sort((a,b)=>a-b);let key=odd.join(",")+"|"+even.join(",");
   prof.set(key,(prof.get(key)||0)+sign);
 }
 return {q,n,nonzero,profiles:[...prof].filter(([,c])=>c!==0)};
}
function values(r,kmax){
 const C=Array.from({length:kmax+1},()=>Array(kmax+1).fill(0n));
 for(let i=0;i<=kmax;i++){C[i][0]=1n;for(let j=1;j<=i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 const out=Array(kmax+1).fill(0n);
 for(let [key,sign] of r.profiles){
   const [o,e]=key.split("|").map(x=>x?x.split(",").map(Number):[]);
   let dp=Array(kmax+1).fill(0n);dp[0]=1n;
   for(let [a,p] of [...o.map(v=>[v,1]),...e.map(v=>[v,0])]){
     let nq=Array(kmax+1).fill(0n),pow=1n;
     for(let m=0;m<=kmax;m++){if(m%2===p&&pow!==0n)for(let k=0;k+m<=kmax;k++)if(dp[k])nq[k+m]+=C[k+m][m]*dp[k]*pow;pow*=BigInt(a);}
     dp=nq;
   }
   for(let k=0;k<=kmax;k++)out[k]+=BigInt(sign)*dp[k];
 }
 return out;
}
const a=profiles(11),b=profiles(19);
const expected=new Map([["12|"+Array(11).fill(0).join(","),12],["4,4,4,4,4|0,0,0,0,0,0,8",792],["4,4,4,4,4,4,4,4,4|0,0,0",-220]]);
if(a.profiles.length!==expected.size||a.profiles.some(([k,v])=>expected.get(k)!==v))throw Error("profile q11 mismatch");
const av=values(a,25),bv=values(b,13);
for(let k=1;k<=25;k+=2){let z=(-55n*9n**BigInt(k)+2079n*7n**BigInt(k)-9900n*5n**BigInt(k)+22812n*3n**BigInt(k)-30690n)*4n**BigInt(k);if(z!==64n*av[k])throw Error("hyperbolic expansion mismatch");}
if(2079n*7n**15n+22812n*3n**15n>=55n*9n**15n)throw Error("asymptotic inequality");
for(let k of [7,9,11,13])if(bv[k]>=0n)throw Error("q19 witness failed");
console.log(JSON.stringify({profiles12:a,profiles20:b,values20:[7,9,11,13].map(k=>[k,bv[k].toString()]),T12_k15:av[15].toString(),inequalityGap:(55n*9n**15n-2079n*7n**15n-22812n*3n**15n).toString()}));

