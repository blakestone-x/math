
function value(q,b,n){let m=b.length-1,L=Math.max(...b)+q,prev=Array.from({length:m+2},(_,k)=>Array.from({length:L+1},(_,a)=>k<=m&&a>=b[k]?1n:0n));let scale=1n;
 for(let t=1;t<=n;t++){scale*=BigInt(q);let next=Array.from({length:m+2},()=>Array(L+1).fill(0n));for(let k=0;k<=m;k++)for(let a=L;a>=0;a--){if(a>=b[k]){next[k][a]=scale;continue;}
 let best=0n;for(let p=0;p<=q;p++){let z=Math.min(L,a+p),v=BigInt(q-p)*prev[k][z]+BigInt(p)*prev[k+1][z];if(v>best)best=v;}next[k][a]=best;}
 prev=next;
 }return prev[0][0];}
let base=0,reduce=0,seed=192882n;
function rand(k){seed=(1664525n*seed+1013904223n)&4294967295n;return Number(seed%BigInt(k));}
for(let q=2;q<=8;q++)for(let n=1;n<=10;n++)for(let h=1;h<=q;h++){let x=n*h;if(value(q,[x],n)!==BigInt(q-h)**BigInt(n))throw Error("base");base++;}
for(let z=0;z<300;z++){let q=2+rand(5),m=1+rand(4),n=1+rand(7),b=Array.from({length:m+1},(_,j)=>j*q+1+rand(4*q)),c=b.map((_,k)=>k*q+Math.min(...b.slice(k).map((v,j)=>v-(j+k)*q)));
 let a=value(q,b,n),d=value(q,c,n),e=value(q,b,n+m);
 if(a>d||d*BigInt(q)**BigInt(m)>e)throw Error("reduce");reduce+=2;}
console.log({base,reduce});


