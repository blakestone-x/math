// Independent exact Burnside count for sparse affine-basis semigroup family.
function perms(a){if(!a.length)return [[]];let out=[];for(let i=0;i<a.length;i++)for(let p of perms(a.filter((_,j)=>j!==i)))out.push([a[i],...p]);return out}
function parity(n){let p=0;while(n){n&=n-1;p^=1}return p}
function makeH(r){let H=[];for(let a=1;a<2**r;a++)for(let b=a+1;b<2**r;b++){let c=a^b;if(c>b)H.push([a,b,c])}return H}
function cycleCount(p){let seen=new Set(),c=0;for(let i=0;i<p.length;i++)if(!seen.has(i)){c++;let j=i;do{seen.add(j);j=p[j]}while(j!==i)}return c}
let numPerm=0,numImages=0,totOrbits=0;
for(let r=2;r<=6;r++){
 let H=makeH(r),M=H.length,D=[0,...Array.from({length:r},(_,i)=>2**i)],index=new Map(H.map((h,i)=>[h.join(','),i]));
 if(M!==(2**r-1)*(2**r-2)/6)throw Error("H count");
 let sum=0n,ps=[],hist={};
 for(let pi of perms(D)){
   let psi=pi.slice(1).map(g=>g^pi[0]),mapdual=Array.from({length:2**r},(_,f)=>psi.reduce((a,g,i)=>a|parity(f&g)*(2**i),0));
   let p=H.map(h=>index.get(h.map(f=>mapdual[f]).sort((a,b)=>a-b).join(',')));
   if(new Set(p).size!==M||p.some(x=>x===undefined))throw Error("not permutation");
   let c=cycleCount(p);hist[c]=(hist[c]||0)+1;sum+=1n<<BigInt(c);numPerm++;numImages+=M;
   if(r<=3)ps.push(p);
 }
 let fact=1n;for(let i=2;i<=r+1;i++)fact*=BigInt(i);
 if(sum%fact!==0n)throw Error("fractional orbit count");let count=sum/fact;
 if(r<=3){let reps=new Set();for(let j=0;j<2**M;j++){let min=j;for(let p of ps){let z=0;for(let i=0;i<M;i++)if(j>>i&1)z|=1<<p[i];min=Math.min(min,z)}reps.add(min);totOrbits++}if(BigInt(reps.size)!==count)throw Error("orbit mismatch")}
 let N=(3*r+5)*6*M+2*r+3,bound=((1n<<BigInt(M))+fact-1n)/fact;
 console.log(JSON.stringify({r,M,N,minimum:bound.toString(),exact:count.toString(),hist}));
}
console.log(JSON.stringify({numPerm,numImages,totOrbits}));