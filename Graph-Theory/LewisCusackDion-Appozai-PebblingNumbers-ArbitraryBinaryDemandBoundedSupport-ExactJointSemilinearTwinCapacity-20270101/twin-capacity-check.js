// Compare legal-move search to exact aggregate pair/odd capacity on random mixed twin templates.
let seed=48201911;function rnd(m){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%m;}
function perms(a){return !a.length?[[]]:a.flatMap((x,i)=>perms(a.filter((_,j)=>j!==i)).map(p=>[x,...p]));}
let checked=0,positive=0,cliquecases=0,capacitychecks=0;
for(let run=0;run<2500;run++){
 let q=1+rnd(3),n=0,types=[],ctype=[],parent=[];
 for(let i=0;i<q;i++){let size=1+rnd(2);types[i]=[];ctype[i]=rnd(2);for(let j=0;j<size;j++){parent[n]=i;types[i].push(n++);}}
 let Q=Array.from({length:q},()=>Array(q).fill(0));
 for(let i=1;i<q;i++){let j=rnd(i);Q[i][j]=Q[j][i]=1;}for(let i=0;i<q;i++)for(let j=i+1;j<q;j++)if(rnd(2))Q[i][j]=Q[j][i]=1;
 if(q===1&&n>1&&!ctype[0])continue;
 let A=Array.from({length:n},(_,u)=>Array.from({length:n},(_,v)=>u!==v&&(parent[u]===parent[v]?ctype[parent[u]]:Q[parent[u]][parent[v]])));
 let C=Array.from({length:n},()=>rnd(4)),D=Array(n).fill(0),k=1+rnd(Math.min(2,n));
 for(let j=0;j<k;j++){let v;do{v=rnd(n);}while(D[v]);D[v]=1+rnd(3);}
 let memo=new Map();function win(c){
  let key=c.join(',');if(memo.has(key))return memo.get(key);
  if(D.every((d,v)=>c[v]>=d)){memo.set(key,true);return true;}
  for(let u=0;u<n;u++)if(c[u]>=2)for(let v=0;v<n;v++)if(A[u][v]){
   let x=c.slice();x[u]-=2;x[v]++;if(win(x)){memo.set(key,true);return true;}
  } memo.set(key,false);return false;
 }
 let B=types.map(vs=>vs.filter(v=>!D[v])).filter(vs=>vs.length);for(let v=0;v<n;v++)if(D[v])B.push([v]);
 let m=B.length,adj=B.map((vs,i)=>B.map((ws,j)=>i!==j&&A[vs[0]][ws[0]]));
 let P=B.map(vs=>vs.reduce((s,v)=>s+Math.floor(C[v]/2),0)),O=B.map(vs=>vs.reduce((s,v)=>s+C[v]%2,0));
 if(B.some(vs=>vs.length>1&&A[vs[0]][vs[1]]))cliquecases++;
 function cert(){
  for(let order of perms([...Array(m).keys()])){let rank=[];order.forEach((x,i)=>rank[x]=i);let inb=Array(m).fill(0);
   function go(k){
    if(k===m)return true;
    let i=order[k],future=[...Array(m).keys()].filter(j=>rank[j]>k&&adj[i][j]),I=inb[i];
    let max=D[B[i][0]]?Math.floor((C[B[i][0]]+I-D[B[i][0]])/2):Math.min(P[i]+I,Math.floor((2*P[i]+O[i]+I)/2));
    if(max<0)return false;
    function split(j,l){if(j===future.length)return go(k+1);let v=future[j];for(let z=0;z<=l;z++){inb[v]+=z;let yes=split(j+1,l-z);inb[v]-=z;if(yes)return true;}return false;}
    return split(0,max);
   }if(go(0))return true;
  }return false;
 }
 let x=win(C),y=cert();checked++;positive+=+x;if(x!==y)throw Error(JSON.stringify({q,n,types,ctype,Q,C,D,x,y}));
}
for(let P=0;P<=8;P++)for(let O=0;O<=8;O++)for(let l=0;l<=12;l++){
 let g=(o,l)=>Math.min(l,Math.floor((l+o)/2)),V=P+g(O,l);
 if(P>0){if(P-1+g(O+1,l)>V)throw Error("internal even");capacitychecks++;}
 if(P>0&&O>0){if(P+g(O-1,l)>V)throw Error("internal odd");capacitychecks++;}
 if(l){if(P+g(O+1,l-1)>V)throw Error("external even");capacitychecks++;}
 if(l&&O){if(P+1+g(O-1,l-1)!==V)throw Error("external odd");capacitychecks++;}
}
console.log("PASS",{checked,positive,cliquecases,capacitychecks});
