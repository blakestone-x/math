// Independent exact finite diagnostic; no floating point decisions.
let total=0, valid=0, bip=0, mismatch=0, byM=[];
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b){[a,b]=[b,a%b]}return a;}
function R(a,b){if(b<0){a=-a;b=-b}let d=gcd(a,b);return [a/d,b/d]}
function cmp(a,b){return a[0]*b[1]-b[0]*a[1]}
function connected(s,m){let seen=new Set([0]), q=[0];for(let k=0;k<q.length;k++)for(let j=0;j<m;j++)if(s[q[k]][j]===-1&&!seen.has(j)){seen.add(j);q.push(j)}return seen.size===m}
function compute(m){const es=[];for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)es.push([i,j]);let t=0,v=0,b=0,c1=0,c2=0,c3=0;for(let code=0;code<3**es.length;code++){t++;const s=Array.from({length:m},()=>Array(m).fill(0));let k=code;for(const [i,j] of es){s[i][j]=s[j][i]=(k%3)-1;k=Math.floor(k/3)}
const pos=s.map(r=>r.filter(x=>x===1).length);if(pos.some(x=>x===0)||!connected(s,m))continue;v++;
const M=4*m*m*m;const G=s.map((r,i)=>r.map(x=>x<0?-M:x));for(let i=0;i<m;i++)G[i][i]=-G[i].reduce((a,b)=>a+b,0);
let I=false,II=false,III=false,exact=false;
for(let p=0;p<m;p++)for(let q=0;q<m;q++)if(p!==q){
 if(s[p][q]===1&&pos[p]===1&&pos[q]===1)I=true;
 if(s[p][q]===1&&pos[p]===1&&s.every((r,i)=>i===p||i===q||!(s[i][p]===0&&s[i][q]===-1)))II=true;
 if(s.every((r,i)=>i===p||i===q||s[i][p]===s[i][q]))III=true;
 const pc=[],nc=[];for(let i=0;i<m;i++){if(i!==p)pc.push([G[i][p],-G[i][q]]);if(i!==q)nc.push([-G[i][p],G[i][q]])}
 const po=s[p][q]===1&&pos[q]===1?[[G[p][q],-G[q][q]]]:null;
 const no=s[p][q]===1&&pos[p]===1?[[-G[p][p],G[p][q]]]:null;
 for(const a of [pc,po])for(const z of [nc,no])if(a&&z){
   let low=[0,1], high=null, ok=true; for(const [u,w] of a.concat(z)){
      if(w===0){if(u>0){ok=false;break}}else{const root=R(-u,w);if(w>0){if(high===null||cmp(root,high)<0)high=root;}else if(cmp(root,low)>0)low=root;}
   }
   if(ok&&(high===null||(cmp(high,[0,1])>0&&cmp(low,high)<=0)))exact=true;
 }
}
if(I)c1++;if(II)c2++;if(III)c3++;if(exact)b++;
if(exact!==(I||II||III))throw Error("mismatch m="+m+" code="+code);
}
return {m,patterns:t,admissible:v,exactBisectable:b,isolatedEdge:c1,compatibleLeaf:c2,signedTwins:c3};}
for(const m of [3,4,5])byM.push(compute(m)); console.log(JSON.stringify(byM,null,2));
