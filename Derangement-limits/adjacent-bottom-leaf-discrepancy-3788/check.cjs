// node check.cjs. Finite exhaustive tests of the exact edge ledger including adjacent BB columns.
const limit=6,s=3;
function perms(n,visit){
 const p=[],r=Array.from({length:n},(_,i)=>i+1);
 function go(i){if(i===n){visit(p);return}for(let j=i;j<n;j++){[r[i],r[j]]=[r[j],r[i]];p.push(r[i]);go(i+1);p.pop();[r[i],r[j]]=[r[j],r[i]]}}
 go(0);
}
function templates(s,d){
 const out=[];function go(a,b,w){if(!a&&!b){out.push(w);return;}if(a)go(a-1,b,w+'S');if(b)go(a,b-1,w+'B');}
 go(s,d,'');return out;
}
function cut(n,k,b,row,f){if(k===1)f([...row,n]);else for(let e=b;e<=n;e++)cut(n,k-1,e,[...row,e],f)}
function calc(n,s,d){
 const out=new Map(templates(s,d).map(w=>[w,{N:0,P:0,E:Array(w.length-1).fill(0)}]));let W=0,WBB=0,A=0;
 const broad='B'.repeat(d-1)+'S'.repeat(s);
 const allcuts=[];cut(n,s+d,0,[0],c=>allcuts.push(c));
 const basecuts=[];cut(n,s+d-1,0,[0],c=>basecuts.push(c));
 perms(n,p=>{
  const seg=Array.from({length:n+1},()=>Array.from({length:n+1},()=>[0,0]));
  for(let h=0;h<=n;h++)for(let l=0;l<=n;l++){
   let b=0,t=n+1,bot=true;const bit=1<<h;
   seg[l][l][0]|=bit;seg[l][l][1]|=bit;
   for(let r=l;r<n;r++){const x=p[r];if(x<=h){if(x<=b)break;b=x}else{if(x>=t)break;t=x;bot=false}
    seg[l][r+1][0]|=bit;if(bot)seg[l][r+1][1]|=bit}
  }
  function heights(c,w){let mask=(1<<(n+1))-1;for(let j=0;j<w.length&&mask;j++)mask&=seg[c[j]][c[j+1]][+(w[j]==='B')];return mask;}
  for(const c of basecuts){const hs=heights(c,broad);for(let h=0;h<=n;h++)if(hs&(1<<h)){let j=n-1;while(j>=c[broad.length-1]&&p[j]<=h)j--;W+=n-1-j;WBB+=c[1];A++;}}
  for(const [w,v] of out){
   const m=new Map();
   for(const c of allcuts){const h=heights(c,w);if(h)m.set(c.join(','),{h,c});}
   if(m.size)v.N++;v.P+=m.size;
   for(const {h,c} of m.values())for(let i=1;i<w.length;i++){
    if((w[i]==='S'&&w[i-1]==='S')||c[i]===c[i+1])continue;
    const d=[...c];d[i]++;const f=m.get(d.join(','));if(f&&(h&f.h))v.E[i-1]++;
   }
  }
 });
 return {n,s,d,A,W,WBB,out};
}
for(let d=2;d<=s;d++){
 let prev=0,prevBB=0;
 for(let n=0;n<=limit;n++){
  const a=calc(n,s,d),eR=a.W-(s-1)*prev,eL=a.W-s*prev,eBB=a.WBB-s*prevBB;prev=a.W;prevBB=a.WBB;
  const P=[...a.out.values()][0].P;
  for(const [w,v] of a.out){
   if(v.P!==P)throw Error('position ledger');
   for(let i=0;i<v.E.length;i++){
    const expect=w.slice(i,i+2)==='SB'?eR:w.slice(i,i+2)==='BS'?eL:w.slice(i,i+2)==='BB'?eBB:0;
    if(v.E[i]!==expect)throw Error(JSON.stringify({n,s,d,w,i,expect,got:v.E[i]}));
   }
  }
  if(n===limit)console.log(JSON.stringify({...a,out:Object.fromEntries(a.out)}));
 }
}