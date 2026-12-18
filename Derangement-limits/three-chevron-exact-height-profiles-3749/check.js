function solve(d,ys){
let seen=new Set(),all=(1<<d)-1,p=[];
function dfs(mask,a,b,x,z,L,H,gs){
let key=[mask,a,b,x,z,L,H,...gs].join(',');if(seen.has(key))return null;seen.add(key);
if(mask===all&&gs.every(t=>t===300))return p.slice();
for(let c=a;c<3;c++)for(let e=b;e<3;e++)for(let s=0;s<=d+1;s++){
let M=mask;if(s>0&&s<=d){let bit=1<<(s-1);if(mask&bit)continue;M|=bit}
let X=c===a?x:-1,Z=e===b?z:-1;
if(s>0){if(X>=0&&X<s)continue;X=s}
if(s<=d){if(Z>=0&&Z>s)continue;Z=s}
let pos=3*c+e,E=s===0?L:s===d+1?H:-1,ext=E>=0&&c>Math.floor(E/3)&&e>E%3;
let G=gs.map((v,j)=>{
if(v===300)return 300;
let k=Math.floor(v/100),r=Math.floor(v/10)%10,t=v%10,bot=s<=ys[j],old=bot?r:t;
let bad=old&&((s===0||s===d+1)&&old===s+1?ext:bot?old>s+1:old<s+1);
if(bad){if(++k===3)return 300;r=t=0}
return k*100+(bot?10*(s+1)+t:r*10+s+1)
});
p.push([s,c,e]);let w=dfs(M,c,e,X,Z,s===0?pos:L,s===d+1?pos:H,G);if(w)return w;p.pop();
}
return null;
}
let w=dfs(0,0,0,-1,-1,-1,-1,ys.map(()=>0));return {d,ys,states:seen.size,w}}

for(let d=3;d<=5;d++) for(let i=1;i<d;i++) for(let j=i+1;j<d;j++) {
  const r=solve(d,[i,j]); if(r.w!==null) throw Error(JSON.stringify(r));
  console.log(r);
}
for (const i of [1,4]) {
  const r=solve(5,[i]); if(r.w!==null) throw Error(JSON.stringify(r));
  console.log(r);
}
const witnesses={"1":"2146753","11":"1","101":"2467531","111":"12","1011":"421356","1101":"356421","1111":"123","10111":"245631","11011":"243156","11101":"532146","11111":"1243","110111":"34521","111011":"32145","111111":"12543","":"2143657"};
function greedy(p,y){
  let cuts=0,l=0,h=p.length+1;
  for(const v of p){
    if(v<=y?v<l:v>h){if(++cuts===3) return 0;l=0;h=p.length+1}
    if(v<=y)l=v;else h=v
  }
  return 1;
}
for(const [want,str] of Object.entries(witnesses)){
  const p=Array.from(str,Number);
  const got=Array.from({length:p.length+1},(_,i)=>greedy(p,i)).join('').replace(/^0+|0+$/g,'');
  if(want!==got)throw Error(JSON.stringify({want,got,p}));
}
