const assert=require('assert');
function partitions(n,m=n){if(n===0)return [[]];const a=[];for(let x=Math.min(n,m);x>=1;x--) for(const q of partitions(n-x,x))a.push([x,...q]);return a;}
function adds(l){let out=[];for(let i=0;i<=l.length;i++)if(i===0||(i<l.length?l[i]<l[i-1]:true)){let z=l.slice();z[i]=(z[i]||0)+1;out.push(z);}return out;}
function dim(l){let n=l.reduce((a,b)=>a+b,0),h=1n,f=1n;for(let i=2;i<=n;i++)f*=BigInt(i);for(let i=0;i<l.length;i++)for(let j=0;j<l[i];j++){let b=0;for(let r=i+1;r<l.length;r++)if(l[r]>j)b++;h*=BigInt(l[i]-j+b);}assert(f%h===0n);return f/h;}
function inc(M,k,v){M.set(k,(M.get(k)||0n)+v);}
function check(n){let perm=new Map(), tab=new Map(), cnt=0n;
function enumP(a,rest){if(!rest.length){let tops=[],birth=[];for(let j=0;j<n;j++){let v=a[j],i=tops.findIndex(t=>t>=v);if(i<0){tops.push(v);birth.push(j+1);}else tops[i]=v;}inc(perm,birth.join(','),1n);cnt++;return;}for(let i=0;i<rest.length;i++)enumP([...a,rest[i]],[...rest.slice(0,i),...rest.slice(i+1)]);}
function enumT(l,birth,j){if(j===n){inc(tab,birth.join(','),dim(l));return;}for(let z of adds(l)){let b=z[0]>(l[0]||0)?[...birth,j+1]:birth;enumT(z,b,j+1);}}
enumP([],Array.from({length:n},(_,i)=>i+1));enumT([],[],0);assert.strictEqual(tab.size,perm.size);for(let [k,v]of perm)assert.strictEqual(tab.get(k),v);return [n,cnt.toString(),perm.size];}
let results=[];for(let n=1;n<=8;n++)results.push(check(n));
let hazards=[];for(let b=2;b<=20;b++){let l=[2,...Array(b-2).fill(1)],m=[3,...Array(b-2).fill(1)];assert(2n*dim(m)===BigInt(b)*dim(l));hazards.push([b,dim(m).toString(),dim(l).toString()]);}
console.log(JSON.stringify({results,hazardChecks:hazards.length,status:'PASS'},null,2));