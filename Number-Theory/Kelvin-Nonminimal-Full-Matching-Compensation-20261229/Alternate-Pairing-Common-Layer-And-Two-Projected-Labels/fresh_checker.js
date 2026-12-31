let intervals=0, parity=0;
for(let M=2;M<=96;M++)for(let d=1;d<=M-2;d++)for(let k=0;k<M;k++){
let R=new Set(Array.from({length:d},(_,j)=>((j+1)*k)%M));
if(R.size===d&&[...R].every(x=>x>=1&&x<=d)&&k!==1)throw Error("interval");
intervals++;
}
const pop=x=>{let z=0;while(x){z+=x&1;x>>=1}return z};
for(let N=8;N<=120;N+=2)for(let n=0;n<16;n++)if(pop(n)===2)for(let k=3;k<=N/2;k++)for(let e=0;e<16;e++)if(pop(e)%2===k%2){
let ok=x=>pop(x)+2<=k&&k<=N-pop(n^x)-2;
if(!ok(e)&&!ok(e^15))throw Error("parity");
parity++;
}
console.log({intervals,parity})