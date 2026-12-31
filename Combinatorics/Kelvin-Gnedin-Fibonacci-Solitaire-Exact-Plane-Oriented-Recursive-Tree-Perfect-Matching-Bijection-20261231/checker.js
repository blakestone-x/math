// Independent exact finite excursion/PORT/matching bijection check, Node.js.
function df(n){
 let m=2*n,a=Array.from({length:m},(_,i)=>i+1),seen=new Set(),trees=new Set(),matchings=new Set(),cnt=0,all=0;
 function inspect(){
  all++;let st=[],nodes=[],pairs=[];
  for(let i=0;i<m;i++){let x=a[i];if(!st.length||x<st.at(-1).x){let v={x,children:[]};if(st.length)st.at(-1).children.push(v);nodes.push(v);st.push(v);}else{let v=st.pop();pairs.push([v.x,x]);if(!st.length&&i<m-1)return;}}
  if(st.length)return;cnt++;
  nodes.sort((a,b)=>b.x-a.x).forEach((v,i)=>v.label=i+1);
  const root=nodes[0];function enc(v){return v.label+'('+v.children.map(enc).join(',')+')';}
  let tk=enc(root),mk=pairs.sort((a,b)=>a[0]-b[0]).map(p=>p.join(',')).join(';'),k=tk+'|'+mk;
  if(seen.has(k))throw Error('collision '+n);seen.add(k);trees.add(tk);matchings.add(mk);
 }
 function rec(i){if(i==m){inspect();return;}for(let j=i;j<m;j++){[a[i],a[j]]=[a[j],a[i]];rec(i+1);[a[i],a[j]]=[a[j],a[i]];}}
 rec(0);let t=1,p=1;for(let j=1;j<n;j++)t*=2*j-1;for(let j=1;j<=n;j++)p*=2*j-1;
 if(trees.size!=t||matchings.size!=p||cnt!==t*p||seen.size!==cnt)throw Error('count '+n);
 console.log(n,all,cnt,trees.size,matchings.size);
}
for(let n=1;n<=5;n++)df(n);
console.log('PASS all first-return permutation pairs through ten cards');

