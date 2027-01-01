const text=x=>console.log(JSON.stringify(x));
function par(x){let z=0;while(x){z^=1;x&=x-1}return z}
function sp(u,v,d){let a=0;for(let i=0;i<d;i+=2)a^=((u>>i)&1)*((v>>(i+1))&1)^((u>>(i+1))&1)*((v>>i)&1);return a}
function burn(d){const N=1<<d,C=[],p=new Uint8Array(N),seen=new Uint8Array(N),hist=new Map;let n=0,S=0n;
 function visit(){for(let i=1;i<N;i++){let b=i&-i;p[i]=p[i^b]^C[31-Math.clz32(b)]}
 seen.fill(0);let c=0,f=0;for(let i=1;i<N;i++){if(p[i]===i)f++;if(!seen[i]){c++;let j=i;while(!seen[j]){seen[j]=1;j=p[j]}}}
 let k=Math.log2(f+1);if(!Number.isInteger(k))throw Error("fixed");let w=c-k;if(w<0)throw Error("weight");hist.set(w,(hist.get(w)||0)+1);S+=1n<<BigInt(w);n++}
 function recurse(U){if(C.length===d){visit();return}for(let a of U){if(!a)continue;for(let b of U){if(!sp(a,b,d))continue;const W=U.filter(x=>!sp(a,x,d)&&!sp(b,x,d));C.push(a,b);recurse(W);C.pop();C.pop()}}}
 recurse(Array.from({length:N},(_,i)=>i));let want=1n;for(let i=1;i<=d/2;i++)want*=BigInt(1<<(2*i-1))*BigInt((1<<(2*i))-1);if(BigInt(n)!==want||S%BigInt(n)!==0n)throw Error("count");text({d,n,orbits:(S/BigInt(n)).toString(),nonextendable:(S/BigInt(n)-1n).toString(),hist:[...hist].sort((a,b)=>a[0]-b[0])})}
for(let d of [2,4,6])burn(d)