let counts={transitions:0, accepted:0, rejected:0, missingZero:0};let cohorts=[];
for(let [B,b,N] of [[2,[1,2],6],[2,[1,1,2],6],[2,[1,2,5],6],[3,[1,2],5],[3,[1,2,5],4],[4,[1,2],4],[4,[1,3,4],3]]){
 let Ds=Array.from({length:2**B-1},(_,m)=>Array.from({length:B},(_,i)=>i).filter(i=>((m+1)>>i)&1)); let local=Ds.map(D=>{let A=[0];for(let bi of b)A=A.flatMap(a=>D.map(d=>a+bi*d));return{A,delta:[...new Set(A.flatMap((x,i)=>A.map((y,j)=>`${x-y},${+(i!==j)}`)))].map(s=>s.split(",").map(Number))}})
 let start=counts.transitions;
 function dfs(word,Q){if(word.length===N)return;
 for(let i=0;i<Ds.length;i++){
  let next=new Set(["0,0"]); for(let s of Q){let[c,f]=s.split(",").map(Number);for(let[d,g]of local[i].delta)if((c+d)%B===0)next.add(`${(c+d)/B},${f|g}`)}
  let pred=!next.has("0,1"), w=word.concat(i), actual=true;
  for(let l=0;l<w.length;l++){let vals=[0],P=1; for(let j=l;j<w.length;j++){let arr=local[w[j]].A;vals=vals.flatMap(v=>arr.map(z=>v+P*z)); if(new Set(vals).size!==vals.length){actual=false;break} P*=B} if(!actual)break}
  counts.transitions++;counts[pred?"accepted":"rejected"]++; if(!Ds[i].includes(0))counts.missingZero++;if(pred!==actual)throw Error(JSON.stringify({B,b,w,pred,actual}));if(pred)dfs(w,next)
 }}
 dfs([],new Set(["0,0"]));cohorts.push({B,b,N,transitions:counts.transitions-start})
}
console.log(JSON.stringify({counts,cohorts}));
