// Independent exact k=3 enumeration; membership masks, memoized cover recursion.
let fixtures=0,nodes=0,bad=0,hist={},forcedOnly=0;
function choose(n,k){let a=[];for(let x=0;x<(1<<n);x++){let c=0;for(let z=x;z;z&=z-1)c++;if(c===k)a.push(x)}return a}
const pop=x=>{let c=0;for(;x;x&=x-1)c++;return c};
for(let n=5;n<=9;n++)for(let ab=0;ab<=3;ab++)for(let ac=0;ac<=3;ac++)for(let bc=0;bc<=3;bc++){
 let count=[3-ab-ac,3-ab-bc,3-ac-bc,ab,ac,bc]; if(count.some(x=>x<0)||count.reduce((x,y)=>x+y,0)!==n)continue;
 let labels=[];for(let i=0;i<6;i++)for(let j=0;j<count[i];j++)labels.push([1,2,4,3,5,6][i]);
 let L=[0,1,2].map(i=>labels.flatMap((m,j)=>m>>i&1?[1<<j]:[]));
 for(let ext=0;ext<=3;ext++)for(let base of choose(n,3-ext)){
  let J=base|(((1<<ext)-1)<<n), U=new Set(),V=new Set();
  for(let z=J;z;z&=z-1){let j=z&-z;for(let a of L[0])for(let b of L[1])for(let c of L[2]){if((a|b|c)&j)continue;let R=a|b|c|j; if(pop(R)===3)U.add(R);else if(pop(R)===4)V.add(R);else throw Error("size")}}
  fixtures++;hist[U.size]=(hist[U.size]||0)+1;if(U.size>6){forcedOnly++;continue}
  let rem=[...V].filter(R=>![...U].some(B=>(R&B)===B)), C=new Map();
  for(let i=0;i<rem.length;i++){let R=rem[i];for(let z=R;z;z&=z-1){let B=R^(z&-z);C.set(B,(C.get(B)||0n)|(1n<<BigInt(i)))}}
  let opts=rem.map((R,i)=>[...C.values()].filter(mask=>mask&(1n<<BigInt(i))));let memo=new Set();
  function solve(A,k){nodes++;if(!A)return true;if(k<=0)return false;let key=A+":"+k;if(memo.has(key))return false;
   let bit=0;for(;!(A&(1n<<BigInt(bit)));bit++);for(let B of opts[bit])if(solve(A&~B,k-1))return true;memo.add(key);return false}
  if(solve((1n<<BigInt(rem.length))-1n,6-U.size))bad++;
 }
}
console.log(JSON.stringify({fixtures,nodes,bad,hist,forcedOnly}));
if(fixtures!==1291||nodes!==530004||bad!==0||forcedOnly!==1023)throw Error("unexpected output");
