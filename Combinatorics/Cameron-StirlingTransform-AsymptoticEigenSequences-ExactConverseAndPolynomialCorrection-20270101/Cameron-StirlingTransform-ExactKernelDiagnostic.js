// Exact bound and low-offset identities, then approximate asymptotic sanity check.
let rows=[[1n]],a=[0n,1n],fac=[1n],cases=0;let assert=(q,m)=>{if(!q)throw Error(m)};
for(let n=1;n<=300;n++){let prev=rows[n-1],cur=Array(n+1).fill(0n);for(let k=1;k<=n;k++)cur[k]=(prev[k-1]||0n)+BigInt(k)*(prev[k]||0n);rows.push(cur);fac.push(fac[n-1]*BigInt(n));if(n>=2)a.push(cur.slice(1,n).reduce((t,v,i)=>t+v*a[i+1],0n));}
for(let n=2;n<=75;n++)for(let j=1;j<n;j++){let falling=fac[n]/fac[n-j];assert(rows[n][n-j]*(2n**BigInt(j))*fac[j]<=falling*falling,'kernel bound');cases++}
for(let n=2;n<=75;n++){assert(rows[n][n-1]===BigInt(n*(n-1)/2),'one merge');if(n>=4)assert(rows[n][n-2]===fac[n]/fac[n-4]/8n+fac[n]/fac[n-3]/6n,'pairs/triple')}
let logbig=x=>{let s=x.toString(),k=Math.min(15,s.length);return Math.log(Number(s.slice(0,k)))+(s.length-k)*Math.LN10},lambda=Math.LN2,g=-1-lambda/3;
let logx=n=>logbig(a[n])+n*Math.log(2*lambda)-2*logbig(fac[n]);
let approximate=[100,200,300].map(n=>({n,ratio:Math.exp(logx(n)-logx(n-1)),logAmplitude:logx(n)-g*Math.log(n)}));
console.log('PASS exact kernel cases='+cases+'; exact c=2 recurrence numerical diagnostic=',JSON.stringify(approximate));
