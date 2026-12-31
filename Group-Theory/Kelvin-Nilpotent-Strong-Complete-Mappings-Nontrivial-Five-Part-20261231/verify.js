// Fixed exact witnesses for D8 x C5 and Q8 x C5.
const maps={"D":[0,28,4,27,32,6,9,15,24,26,1,18,35,8,25,17,38,14,37,2,12,3,19,21,39,34,11,33,5,20,29,16,36,31,22,7,30,23,10,13],"Q":[0,24,31,21,7,27,9,8,16,30,25,14,5,37,4,1,18,33,3,26,39,19,13,20,2,35,36,22,11,17,12,38,15,23,6,28,10,29,34,32]};
const mod=(x,m)=>(x%m+m)%m;
let groups=0,inputs=0,checks=0;
for(const [typ,f] of Object.entries(maps)){
 const n=40,mul=(a,b)=>{const x=a%4,j=Math.floor(a/4)%2,t=Math.floor(a/8),y=b%4,l=Math.floor(b/4)%2,s=Math.floor(b/8);return mod(x+(j?-y:y)+(typ==="Q"?2*j*l:0),4)+4*(j^l)+8*mod(t+s,5)};
 const inv=a=>{for(let b=0;b<n;b++)if(mul(a,b)===0&&mul(b,a)===0)return b;throw Error("no inverse")};
 for(const arr of [f,f.map((y,x)=>mul(x,y)),f.map((y,x)=>mul(inv(x),y))]){
  if(arr.length!==n||new Set(arr).size!==n||arr.some(x=>!Number.isInteger(x)||x<0||x>=n))throw Error("not bijective "+typ);checks+=n;
 }
 inputs+=n;groups++;
}
console.log({groups,inputs,checks});
