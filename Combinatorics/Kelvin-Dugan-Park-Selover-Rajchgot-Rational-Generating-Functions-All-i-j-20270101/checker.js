// Exact deterministic Node.js diagnostic for insertion formula and protected-run pumping.
// No dependencies; all integer quantities below IEEE exact range.
function info(p){const n=p.length,L=new Array(n),g=new Array(n);let raj=0,inv=0,maj=0;
 for(let i=n-1;i>=0;i--){L[i]=1;g[i]=p[i];for(let j=i+1;j<n;j++){if(p[j]<p[i])inv++;else if(L[j]+1>L[i]){L[i]=L[j]+1;g[i]=g[j];}else if(L[j]+1===L[i]&&g[j]<g[i])g[i]=g[j];}raj+=n-i-L[i];if(i+1<n&&p[i]>p[i+1])maj+=i+1;}
 return {I:raj-inv,J:raj-maj,g,L};}
const ins=(p,k)=>[...p.map(v=>v+(v>=k)),k];
function inc(p,k,g){const n=p.length;if(k<=p[n-1])return [k-1,0];let e=0;for(let a=0;a<n;a++)if(p[a]<k&&g[a]>=k)e++;return [e,e+n+1-k];}
let insChecks=0;function all(p,n){if(p.length===n)return;const a=info(p);for(let k=1;k<=p.length+1;k++){const q=ins(p,k),b=info(q),c=inc(p,k,a.g);if(b.I-a.I!==c[0]||b.J-a.J!==c[1])throw Error("insertion");insChecks++;all(q,n);}}
all([1],8);
let seed=123456789;function rnd(n){seed=(1664525*seed+1013904223)>>>0;return (seed>>>8)%n;}
function run(p,steps,lens,i,j){let a=info(p),trace=[];for(let s=0;s<steps.length;s++){for(let z=0;z<lens[s];z++)p=ins(p,1);let [kind,r]=steps[s],k=kind===0?r:p.length+1-r;let lower=k<=p[p.length-1];if((kind===0)!==lower)return {ok:false};a=info(p);let d=inc(p,k,a.g);p=ins(p,k);let b=info(p);if(b.I-a.I!==d[0]||b.J-a.J!==d[1])throw Error("inc2");if(b.I>i||b.J>j)return {ok:false};trace.push(d);}
return {ok:true,trace,I:info(p).I,J:info(p).J};}
let pumping=0,valid=0,allInvalid=0,barrier=0;
for(let it=0;it<1500;it++){let i=1+rnd(4),j=1+rnd(4),N=i*i+i+j+3,B=Math.max(i+1,j+1),H=2*B+i+1;
 let p=[1];for(let q=1;q<N;q++){let max=q<N-j-3&&rnd(2)===0;p=ins(p,max?q+1:1);}
 let steps=[],len1=[],len2=[],nu=1+rnd(j),nl=rnd(i+1);let kinds=Array(nu).fill(1).concat(Array(nl).fill(0));for(let a=kinds.length-1;a>0;a--){let b=rnd(a+1);[kinds[a],kinds[b]]=[kinds[b],kinds[a]];}
 if(kinds[kinds.length-1]===0){let b=kinds.indexOf(1);[kinds[b],kinds[kinds.length-1]]=[1,0];[kinds[b],kinds[kinds.length-1]]=[0,1];}
 for(let kind of kinds){steps.push([kind,kind===0?2+rnd(i):1+rnd(j)]);if(kind===0){len1.push(0);len2.push(0);}else if(rnd(3)===0){let l=H+rnd(4);len1.push(l);len2.push(l+1+rnd(5));}else{let l=rnd(H);len1.push(l);len2.push(l);}}
 let a=run(p,steps,len1,i,j),b=run(p,steps,len2,i,j);if(JSON.stringify(a)!==JSON.stringify(b))throw Error("pumping "+JSON.stringify({it,i,j,p,steps,len1,len2,a,b}));pumping++;if(a.ok)valid++;else allInvalid++;
 // Free maximum barrier test after any feasible prefix of zero defect.
 p=ins(p,p.length+1);
 for(let s=0;s<i;s++){if(rnd(2)===0){p=ins(p,1);}else{let k=2+rnd(i);if(k<=p[p.length-1]&&info(p).I+k-1<=i)p=ins(p,k);}}
 for(let ell=1;ell<=j;ell++){let k=p.length+1-ell;if(k>p[p.length-1]){let a=info(p);if(inc(p,k,a.g)[0]<=i)throw Error("barrier");barrier++;}}
}
let constructedValid=0;
for(let it=0;it<400;it++){
 let i=1+rnd(3),j=3+rnd(6),N=i*i+i+j+3,B=Math.max(i+1,j+1),H=2*B+i+1;
 let p=Array.from({length:N},(_,x)=>N-x);
 let ell1=2+rnd(Math.min(3,j-1)), ell2=1, steps=[[1,ell1],[1,ell2]];
 if(ell1+ell2>j)steps.pop();
 let l1=steps.map(()=>H+rnd(3)),l2=l1.map(x=>x+1+rnd(4));
 let a=run(p,steps,l1,i,j),b=run(p,steps,l2,i,j);
 if(!a.ok||JSON.stringify(a)!==JSON.stringify(b))throw Error("constructed valid "+JSON.stringify({i,j,steps,a,b}));constructedValid++;
}
console.log({insChecks,pumping,valid,allInvalid,constructedValid,barrier});

