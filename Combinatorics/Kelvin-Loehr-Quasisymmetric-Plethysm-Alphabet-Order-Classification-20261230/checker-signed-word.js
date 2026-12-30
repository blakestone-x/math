// Exact independent Loehr signed-word coefficient enumeration, Node.js
const assert=require('node:assert/strict');
const perms=a=>a.length===0?[[]]:a.flatMap((x,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[x,...p]));
const comps=n=>n===0?[[]]:Array.from({length:n},(_,i)=>i+1).flatMap(i=>comps(n-i).map(a=>[i,...a]));
function coeffs(o,a,z=1){let out=Array(a.reduce((x,y)=>x+y,0)+1).fill(0);function go(k,p,n,c){if(k===a.length){out[n]+=c;return}for(let j=p;j<o.length;j++){let l=o[j],neg=l%2;if(k&&j===p&&!neg)continue;go(k+1,j,n+(l<2?a[k]:0),c*(neg?-1:z**a[k]))}}go(0,0,0,1);return out}
const pair=(o,i,j)=>o.filter(x=>(x>>1)===i||(x>>1)===j).map(x=>(x>>1)===i?x%2:2+x%2);
const cross=o=>(o[0]>>1)===(o[2]>>1)&&(o[1]>>1)===(o[3]>>1)&&(o[0]>>1)!==(o[1]>>1);
const O=perms([0,1,2,3]), C=O.filter(cross), A=perms([0,1,2,3,4,5]);
let tests=[[[1,2],1],[[1,1,2],2],[[1,1,2],1],[[1,2,1,2],2]],vectors=tests.map(([a,i])=>C.map(o=>coeffs(o,a)[i]));
assert.deepEqual(vectors,[[1,-1,-1,1,-1,1,1,-1],[0,-1,1,0,0,-1,1,0],[0,1,0,-1,0,0,-1,1],[0,2,2,0,1,-1,-1,1]]);
for(let o of O.filter(x=>!cross(x)))for(let [a,i] of tests)assert.equal(coeffs(o,a)[i],0);
const mod=(x,p)=>p?((x%p)+p)%p:x;
let slots=0,predicted=0,results={};
for(let d=2;d<=8;d++){let D=new Map;for(let o of O){let v=[];for(let n=1;n<=d;n++)for(let a of comps(n)){let x=coeffs(o,a);v.push(...x.slice(1,-1));slots+=x.length-2}D.set(o.join(''),v)}let counts={};for(let p of [0,2,3,5]){let ok=0,extra=0,miss=0;for(let o of A){let ps=[pair(o,0,1),pair(o,0,2),pair(o,1,2)];let pred=ps.every(x=>!cross(x))||ps.every(x=>cross(x)&&x.join('')===ps[0].join(''))&&ps[0][0]%2===ps[0][1]%2;if(d===2&&p===0&&pred)predicted++;let sig=ps.map(x=>D.get(x.join('')).map(y=>mod(y,p)).join(','));let yes=sig.every(v=>v===sig[0]);if(yes)ok++;if(yes&&!pred)extra++;if(!yes&&pred)miss++}counts[p]={ok,extra,miss}}results[d]=counts}
assert.equal(predicted,244);assert.equal(slots,61968);
function coeffTriple(pi,a,b){let o=[...pi.map(i=>2*i),...pi.map(i=>2*i+1)],e=[0,0,0],s=0;function go(k,p,c){if(k===a.length){if(e.every((v,i)=>v===b[i]))s+=c;return}for(let j=p;j<o.length;j++){let neg=o[j]%2;if(k&&j===p&&!neg)continue;let i=o[j]>>1;if(e[i]+a[k]>b[i])continue;e[i]+=a[k];go(k+1,j,c*(neg?-1:1));e[i]-=a[k]}}go(0,0,1);return s}
let T=perms([0,1,2]);for(let pi of T)for(let i=0;i<3;i++){let b=[1,1,1];b[i]=2;assert.equal(mod(coeffTriple(pi,[1,1,2],b),2),Number(pi[1]!==i))}
console.log(JSON.stringify({predicted,slots,results,vectors,tripleTests:18}));