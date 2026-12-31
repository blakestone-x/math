function parts(n,min=1){if(n===0)return [[]];return Array.from({length:n-min+1},(_,i)=>i+min).flatMap(x=>parts(n-x,x).map(p=>[x,...p]))}
const rank=(v,d)=>{const piv=Array(d).fill(0);let r=0;for(let x of v){while(x){const j=31-Math.clz32(x);if(piv[j])x^=piv[j];else{piv[j]=x;r++;break}}}return r};
let sc=0,cb=0,orders=0,cases=0;
for(let d=1;d<=16;d++)for(const p0 of parts(d)){
 const p=[...p0]; const non=p.findIndex(x=>x>1);const first=p.includes(2)?2:p.some(x=>x>=4)?Math.max(...p):non>=0?3:1;const j=p.indexOf(first);p.splice(j,1);p.unshift(first);if(first===3&&p.includes(3)){p.splice(p.indexOf(3),1);p.splice(1,0,3);}
 const t=[];let k=0;for(const m of p)for(let i=0;i<m;i++,k++)t.push((1<<k)^(i?1<<(k-1):0));
 const test=(b,n)=>[b,b.map((x,j)=>x^(1<<j)),b.map((x,j)=>x^t[j]),b.map((x,j)=>x^t[j]^(1<<j))].slice(0,n).every(a=>rank(a,d)===d);
 let a=0,b=0;for(let c=0;c<1<<d;c++){const x=Array.from({length:d},(_,j)=>j<d-1?1<<(j+1):c);if(!a&&test(x,3))a=1;if(!b&&test(x,4))b=1;if(a&&b)break;}if(d===4&&p[0]===4)b=+test([11,7,3,1],4);
 const esc=d>=3||d===2&&p[0]===1,ecb=d>=4||d===3&&p[0]!==2||d===2&&p[0]===1;if(a!==+esc||b!==+ecb)throw new Error(JSON.stringify({d,p,a,b,esc,ecb}));
 sc+=a;cb+=b;cases++;orders+=d;
}
let transvectionCB=0,transvectionSCM=0,count=0;function scan(p,m){if(p.length===8){count++;const t=x=>x^((x&2)?1:0);const bij=f=>new Set(p.map((x,j)=>f(j,x))).size===8;if(bij((j,x)=>j^x)&&bij((j,x)=>j^t(x))){transvectionSCM++;if(bij((j,x)=>j^t(x)^x))transvectionCB++}return}for(let j=0;j<8;j++)if(!(m>>j&1))scan([...p,j],m|1<<j)}scan([],0);
if(count!==40320||transvectionCB!==0||transvectionSCM!==128)throw new Error("transvection permutation check failed");
console.log({partitions:cases,totalRank:orders,sc,cb,count,transvectionSCM,transvectionCB});