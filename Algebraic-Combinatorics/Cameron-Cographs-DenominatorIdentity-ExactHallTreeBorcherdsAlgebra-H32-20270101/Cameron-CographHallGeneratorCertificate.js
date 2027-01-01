// Exact cograph Hall generator enumeration, n <= 12.
const N = 12;
const T = Array.from({length:N+1},()=>[]);
T[1] = [{code:"*",w:1,g:true,id:0}];
let all=[...T[1]];
for(let n=2;n<=N;n++){
  const rows=[];
  function rec(rem,min,children){
    if(rem===0){
      if(children.length<2)return;
      const [a,b]=children;
      const bracket=children.length===2 && a.id<b.id && (b.g || b.left<=a.id);
      const childCodes=children.map(x=>x.code).sort();
      rows.push({code:"("+childCodes.join(",")+")",w:n,g:!bracket,left:bracket?a.id:null});
      return;
    }
    for(let i=min;i<all.length;i++){
      const u=all[i];
      if(u.w>rem)break;
      rec(rem-u.w,i,[...children,u]);
    }
  }
  rec(n,0,[]);
  rows.sort((a,b)=>a.code<b.code?-1:a.code>b.code?1:0);
  if(new Set(rows.map(r=>r.code)).size!==rows.length)throw Error("duplicate tree");
  T[n]=rows;
  rows.forEach((r,i)=>r.id=all.length+i);
  all.push(...rows);
}
const c=T.map(x=>BigInt(x.length));
const g=T.map(x=>BigInt(x.filter(t=>t.g).length));
const A=c.map((v,n)=>n===0?1n:n===1?1n:2n*v);
const V=A.map(()=>0n);
for(let n=1;n<=N;n++){
  V[n]=A[n];
  for(let i=1;i<n;i++)V[n]-=V[i]*A[n-i];
}
if(!g.every((v,i)=>v===V[i]))throw Error("generator series mismatch");
console.log("PASS 12 positive degrees; "+all.length+" cotrees; c="+c.slice(1).join(",")+"; g="+g.slice(1).join(","));
