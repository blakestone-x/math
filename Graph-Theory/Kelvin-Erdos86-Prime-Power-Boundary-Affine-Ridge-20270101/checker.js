// Node 20+, no dependencies. All arithmetic exact small integers.
function run(p,k,e) {
 const N=p**k,D=e*(p-1),M=p**e;
 const pos=(x,i)=>Math.floor(x/p**i)%p;
 const shift=(x,i)=>x+(pos(x,i)===p-1?1-p:1)*p**i;
 const dirs=Array.from({length:k},(_,i)=>Array.from({length:N},(_,x)=>shift(x,i)));
 const multis=[]; function rec(a,s){ if(a.length===k-1){multis.push([...a,s]);return;} for(let j=0;j<=s;j++)rec([...a,j],s-j);}
 rec([],D+1);
 let valid=0,stripes=0;
 function isStripe(F){const add=(x,y)=>{let z=0;for(let i=0;i<k;i++)z+=((pos(x,i)+pos(y,i))%p)*p**i;return z;};let stabilizer=0;for(let y=0;y<N;y++){let ok=true;for(let x=0;x<N;x++)if(F[x]!==F[add(x,y)]){ok=false;break;}if(ok)stabilizer++;}return stabilizer>=N/p;}
 function degreeAtMost(F){for(const a of multis){let G=F.slice();for(let i=0;i<k;i++)for(let j=0;j<a[i];j++)G=G.map((v,x)=>(G[dirs[i][x]]-v+M)%M);if(G.some(v=>v))return false;}return true;}
 for(let mask=0;mask<2**N;mask++){
 const F=Array.from({length:N},(_,x)=>(mask>>>x)&1);
 const a=degreeAtMost(F),b=isStripe(F);
 if(a!==b)throw Error(JSON.stringify({p,k,e,mask,a,b}));
 valid+=a;stripes+=b;
 }
 const pred=2+((N-1)/(p-1))*(2**p-2);
 if(valid!==pred)throw Error("count mismatch");
 console.log({p,k,e,N,D,tables:2**N,valid,stripes,pred});
}
for(const [p,k,e] of [[2,4,1],[2,3,1],[2,3,2],[2,3,3],[2,3,4],[3,2,1],[3,2,2],[3,2,3],[3,2,4]])run(p,k,e);

