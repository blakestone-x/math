// Independent exhaustive Prüfer-word check. No Kruskal implementation or floating point lengths.
const P=[[1,0],[3,1],[5,4],[1,4],[0,2],[2,2]];
const sq=(i,j)=>BigInt((P[i][0]-P[j][0])**2+(P[i][1]-P[j][1])**2);
const floor=n=>{let a=0n,b=n+1n;while(b-a>1n){let c=(a+b)/2n;if(c*c<=n)a=c;else b=c}return a};
const bounds=(i,j)=>{let x=sq(i,j)*1000000n,k=floor(x);return[k,k+(k*k===x?0n:1n)]};
function cost(S){if(S.length===1)return[0n,0n,1];const n=S.length;let lo=1000000n,hi=1000000n,c=0;
function rec(seq){if(seq.length<n-2){for(let i of S)rec([...seq,i]);return}
let d=new Map(S.map(v=>[v,1]));for(let i of seq)d.set(i,d.get(i)+1);
let l=0n,u=0n;for(let j of seq){let i=S.find(v=>d.get(v)===1);let [a,b]=bounds(i,j);l+=a;u+=b;d.set(i,0);d.set(j,d.get(j)-1)}
let ends=S.filter(v=>d.get(v)===1);let [a,b]=bounds(...ends);l+=a;u+=b;if(l<lo)lo=l;if(u<hi)hi=u;c++}
rec([]);return[lo,hi,c]}
let full=cost([0,1,2,3,4,5]),mx=0n,winners=[],checks=full[2];
for(let m=1;m<63;m+=2){let A=[0,1,2,3,4,5].filter(i=>(m>>i)&1),B=[0,1,2,3,4,5].filter(i=>!((m>>i)&1));let l=cost(A),r=cost(B);checks+=l[2]+r[2];let ub=l[1]+r[1];if(ub>mx){mx=ub;winners=[m]}else if(ub===mx)winners.push(m);if(ub>=full[0])throw Error("bad split")}
console.log({full:[String(full[0]),String(full[1])],maxUpper:String(mx),winners,trees:checks});
if(full[0]!==11491n||full[1]!==11495n||mx!==11449n||String(winners)!=="11,15,49,53"||checks!==2367)throw Error("certificate mismatch");
