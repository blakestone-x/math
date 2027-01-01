// Exact certificate for the small a=1,b=2 example.
// Run using Node.js; no external packages.
const H=[[0,2],[2,1],[0,3],[3,4],[4,1],[0,5],[5,6],[6,1]];
const cuts=[];
function check(ok,msg){if(!ok)throw new Error(msg)}
function popcount(x){let n=0;while(x){x&=x-1;n++}return n}
for(let bits=0;bits<64;bits++){
  const sign=i=>i===0?0:(bits>>(i-1))&1;
  let cut=0;
  for(let e=0;e<H.length;e++)if(sign(H[e][0])!==sign(H[e][1]))cut|=1<<e;
  cuts.push(cut);
}
check(new Set(cuts).size===64,'faithful cut group');
const hist=Array(9).fill(0);
for(const cut of cuts)hist[popcount(cut)]++;
check(hist.join(',')==='1,0,7,18,15,12,9,2,0','cut weight histogram');
const scaled=d=>hist.reduce((sum,n,w)=>sum+BigInt(n)*(-d)**BigInt(w),0n);
check(scaled(3n)===64n && scaled(4n)===-5391n,'exact root bracket signs');
function fixedCount(c){return (2n**BigInt(c)+2n*(-1n)**BigInt(c))/3n}
const burnside=cuts.reduce((sum,c)=>sum+fixedCount(16-popcount(c)),0n);
check(burnside===141312n && burnside/64n===2208n,'odd-order Burnside count');
// Independent direct orbits of nowhere-zero Z/3Z path assignments.
// Bit mask m encodes entries 1 (bit 0) and 2 (bit 1).
let brute=0;
for(let m=0;m<65536;m++){
  if((16+popcount(m))%3!==0)continue;
  let smallest=m;
  for(const cut of cuts){
    let t=m;
    for(let e=0;e<8;e++)if((cut>>e)&1){
      const d=((t>>(2*e))^(t>>(2*e+1)))&1;
      t^=(d<<(2*e))|(d<<(2*e+1));
    }
    smallest=Math.min(smallest,t);
  }
  if(smallest===m)brute++;
}
check(brute===2208,'independent explicit flow orbits');
console.log('PASS: cut histogram',hist.join(','),'root bracket signs 64,-5391; Z3 direct/Burnside orbits',brute);
