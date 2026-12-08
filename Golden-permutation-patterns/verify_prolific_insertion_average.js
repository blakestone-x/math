"use strict";
// Run: node verify_prolific_insertion_average.js
const check=(b,msg)=>{if(!b)throw Error(msg)};
function C(n,k) { if(k<0||k>n)return 0; let a=1; for(let i=1;i<=k;i++)a=a*(n-i+1)/i;return a; }
function width(p) {let ans=Infinity; for(let i=0;i<p.length;i++)for(let j=i+1;j<p.length;j++)ans=Math.min(ans,Math.min(j-i,p.length-j+i)+Math.abs(p[i]-p[j]));return ans;}
function actual(q,k) {
  const keep=[], patterns=new Set(), n=q.length;
  function rec(i,d) {
    if(d<0||d>n-i)return;
    if(i===n){
      let mask=0;
      for(const v of keep) mask|=1<<(v-1);
      let pattern="";
      for(const v of keep){let a=mask&((1<<(v-1))-1), z=0;while(a){z++;a&=a-1;}pattern+=String.fromCharCode(65+z);}
      patterns.add(pattern);return;
    }
    keep.push(q[i]);rec(i+1,d);keep.pop();if(d)rec(i+1,d-1);
  }
  rec(0,k);return C(n,k)-patterns.size;
}
const cases=[], used=new Set();
function add(a,k,tag){
  if(a.length<k+2||width(a)<k+2)return;
  const key=[k,...a].join(",");
  if(used.has(key))return;
  used.add(key);cases.push({a,k,tag});
}
for(let m=7;m<=22;m++) {
  const got=new Set();
  for(let d=2;d<m-1;d++) {
    const a=Array.from({length:m},(_,i)=>1+i*d%m);
    if(new Set(a).size!==m)continue;
    for(let k=2;k<=4;k++) {
      const b=width(a),tag=[k,b>=2*k?"strong":"weak"].join("-");
      if(b>=k+2&&!got.has(tag)){got.add(tag);add(a,k,tag);}
    }
  }
}
// Irregular parent found by making a small transposition in a stride circle.
const a=Array.from({length:21},(_,i)=>1+i*8%21);[a[4],a[6]]=[a[6],a[4]];add(a,3,"transposed");
let children=0, small=0, multi=0, example;
for(const {a,k} of cases) {
  let total=0, m=a.length, n=m+1, b=width(a);
  for(let cut=0;cut<m;cut++) {
    const p=a.slice(cut).concat(a.slice(0,cut));
    for(let j=0;j<n;j++) {
      const q=p.slice(0,j).concat(n,p.slice(j));
      let predicted=0, count=0;
      for(let i=0;i<n;i++) if(i!==j) {
        const w=n-q[i]+Math.abs(i-j);
        if(w<=k+1){predicted+=C(n-w,k+1-w);count++;}
      }
      const loss=actual(q,k);
      check(loss===predicted,JSON.stringify({q,k,predicted,loss}));
      if(count>1){multi++;if(!example)example={parent:a,k,b,child:q,loss};}
      if(b<2*k)small++;
      total+=loss;children++;
    }
  }
  check(total===2*n*C(n,k-1)-2*C(n+1,k-1),JSON.stringify({a,k,total}));
}
check(small>0&&multi>0,"Need nonvacuous weak-breadth and multiple-violation checks");
console.log(JSON.stringify({cases:cases.length,children,weakerBreadthChildren:small,multipleViolationChildren:multi,example},null,2));
