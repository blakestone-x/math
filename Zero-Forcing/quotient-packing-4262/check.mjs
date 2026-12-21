/* Exact replay of the prescribed-port matching count. No packages. */
const expected=769601;
let cases=0;
for(let n=1;n<=5;n++){
 const choices=[];for(let i=0;i<n;i++){choices.push([i]);for(let j=i+1;j<n;j++)choices.push([i,j]);}
 const ds=Array(n);
 function count(i,used){
  if(i===n)return 1;
  let t=0;for(const j of ds[i])if(!(used>>j&1))t+=count(i+1,used|1<<j);
  return t;
 }
 function formula(){
  const p=Array.from({length:n},(_,i)=>i);
  function root(i){while(i!==p[i])i=p[i];return i;}
  for(const d of ds)if(d.length===2)p[root(d[0])]=root(d[1]);
  const v=Array(n).fill(0),e=v.slice(),s=v.slice();
  for(let i=0;i<n;i++)v[root(i)]++;
  for(const d of ds)(d.length===2?e:s)[root(d[0])]++;
  let z=1;
  for(let i=0;i<n;i++)if(v[i]){
    if(e[i]===v[i]&&s[i]===0)z*=2;
    else if(e[i]!==v[i]-1||s[i]!==1)return 0;
  }
  return z;
 }
 function visit(i){
  if(i===n){if(formula()!==count(0,0))throw Error('matching count differs');cases++;return;}
  for(const d of choices){ds[i]=d;visit(i+1);}
 }
 visit(0);
}
if(cases!==expected)throw Error('incomplete count');
console.log(`PASS ${cases} donor choice lists`);
