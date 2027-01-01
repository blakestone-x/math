// Exact BigInt diagnostic: independently compare cut-state prefix formula and Euler product.
const out=[];let totalStates=0;
for(let j=0;j<=20;j++){
 const W=j+1;let states=new Map([[0,1n]]);
 for(let n=1;n<=j;n++){
  const next=new Map();const add=(c,d,v)=>{let k=c*W+d;next.set(k,(next.get(k)||0n)+v)};
  for(const [key,v] of states){
   const c=Math.floor(key/W),d=key%W;
   add(c|(1<<(n-1)),d,v); // minimum
   add(0,d,v); // maximum
   for(let ell=1;ell<n;ell++)if((c&(1<<(ell-1)))&&d+ell<=j)add(c&((1<<ell)-1),d+ell,v);
  }
  states=next;totalStates+=states.size;
 }
 let a=0n;
 for(const [key,v] of states){
  const c=Math.floor(key/W),d=key%W,r=j-d;const f=Array(r+1).fill(0n);f[0]=1n;
  for(let ell=1;ell<=r;ell++)if(c&(1<<(ell-1)))for(let h=ell;h<=r;h++)f[h]+=f[h-ell];
  a+=v*f[r];
 }
 // Multiply the first j factors by 2; coefficient is scaled by 2^(j+1).
 let p=Array(j+1).fill(0n);p[0]=1n;
 for(let ell=1;ell<=j;ell++){let q=p.map(v=>2n*v);for(let k=ell;k<=j;k+=ell)for(let h=k;h<=j;h++)q[h]+=p[h-k];p=q;}
 if(a!==p[j])throw Error("mismatch j="+j);
 let den=1n<<BigInt(j+1);while(a%2n===0n&&den>1n){a/=2n;den/=2n;}out.push(j+":"+a+"/"+den);
}
console.log(out.join(" "));console.log("PASS 21 coefficients; total cut-state layer entries "+totalStates);

// Exact full numerator for I=0 at small j, via finite prefix-product formula.
function pAdd(a,b){let c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+(b[i]||0n);return c;}
function pMul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let k=0;k<b.length;k++)c[i+k]+=a[i]*b[k];return c;}
function pPow(a,n){let p=[1n];while(n--)p=pMul(p,a);return p;}
const nums=[];
for(let j=0;j<=8;j++){
 let states=new Map([[0,1n]]),W=j+1,short=Array(j+1).fill(0n);
 for(let n=1;n<=j;n++){
  const next=new Map();const add=(c,d,v)=>{let key=c*W+d;next.set(key,(next.get(key)||0n)+v)};
  for(let [key,v] of states){let c=Math.floor(key/W),d=key%W;if(d===j)short[n]+=v;add(c|(1<<(n-1)),d,v);add(0,d,v);for(let ell=1;ell<n;ell++)if((c&(1<<(ell-1)))&&d+ell<=j)add(c&((1<<ell)-1),d+ell,v);}
  states=next;
 }
 let num=pMul(short,pMul([1n,-2n],pPow([1n,-1n],j)));
 for(let [key,v] of states){
  let c=Math.floor(key/W),d=key%W,R=j-d;
  let f=Array.from({length:R+1},()=>Array(R+1).fill(0n));f[0][0]=1n;
  for(let ell=1;ell<=R;ell++)if(c&(1<<(ell-1)))for(let r=ell;r<=R;r++)for(let m=1;m<=R;m++)f[r][m]+=f[r-ell][m-1];
  for(let m=0;m<=R;m++)if(f[R][m]){let term=Array(j+1+m).fill(0n).concat(pPow([1n,-1n],j-m).map(a=>a*v*f[R][m]));num=pAdd(num,term);}
 }
 while(num.length>1&&num.at(-1)===0n)num.pop();
 nums.push(num.map(String).join(","));
}
if(nums[3]!=="0,0,0,0,0,6,-9,4"||nums[4]!=="0,0,0,0,0,3,4,-22,24,-8")throw Error("numerators");
console.log("Numerator coefficient arrays j0..8 (positive denominator conventions):");
for(let j=0;j<=8;j++)console.log(j+":"+nums[j]);

