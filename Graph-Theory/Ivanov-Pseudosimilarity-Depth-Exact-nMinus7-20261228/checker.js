"use strict";
// Exact independent finite diagnostics. No external packages.
// 1. Exhaustive graph automorphism counts after sound color refinement.
function build(k) {
    const n=6+k, A=Array.from({length:n},()=>Array(n).fill(false));
    const e=(i,j)=>{A[i][j]=A[j][i]=true;};
    for(let i=0;i<3;i++){e(i,(i+1)%3);e(i,i+3);}
    for(let j=0;j<k;j++){e(j+6,j%3);e(j+6,3+(j+1)%3);if(j)e(j+6,j+5);}
    return A;
}
function automorphismCount(A){
    const n=A.length;let col=A.map(r=>r.filter(Boolean).length);
    for(let t=0;t<n;t++){
        const key=A.map((r,i)=>[col[i],...r.map((x,j)=>x?col[j]:null).filter(x=>x!==null).sort((a,b)=>a-b)].join(","));
        const vals=[...new Set(key)],c=key.map(x=>vals.indexOf(x));
        if(new Set(c).size===new Set(col).size){col=c;break;}
        col=c;
    }
    const order=Array.from({length:n},(_,i)=>i).sort((i,j)=>col.filter(x=>x===col[i]).length-col.filter(x=>x===col[j]).length);
    const p=Array(n).fill(-1),used=Array(n).fill(false);let cnt=0;
    function go(k){
        if(k===n){cnt++;return;}
        const i=order[k];
        for(let j=0;j<n;j++)if(!used[j]&&col[i]===col[j]&&order.slice(0,k).every(h=>A[i][h]===A[j][p[h]])){
            p[i]=j;used[j]=true;go(k+1);used[j]=false;p[i]=-1;
        }
    }
    go(0);return cnt;
}
for(let k=1;k<=30;k++){const c=automorphismCount(build(k));if(c!==1)throw Error("nontrivial automorphism "+k+" "+c);}
console.log("Six-clock residual paths k=1..30: exactly one automorphism each");

// 2. Exhaustive unlabeled graph order 0..7, including disconnected.
// Canonical form by all degree-block permutations, with a marked root option.
// At n<=7 adjacency bit encoding has <=21 bits and is exact.
function canonical(A,root=-1){
    const n=A.length,deg=A.map(r=>r.filter(Boolean).length);
    const base=Array.from({length:n},(_,i)=>i).sort((a,b)=>(a===root?1:0)-(b===root?1:0)||deg[a]-deg[b]);
    const groups=[];
    for(const i of base){
        const key=(i===root?1:0)+":"+deg[i],last=groups.at(-1);
        if(last?.key===key)last.a.push(i);else groups.push({key,a:[i]});
    }
    let best=null;const order=[];
    function grp(k){
        if(k===groups.length){
            let bits=0;for(let i=0;i<n;i++)for(let j=0;j<i;j++)bits=2*bits+(A[order[i]][order[j]]?1:0);
            if(best===null||bits<best)best=bits;return;
        }
        const a=groups[k].a;
        function perm(j){
            if(j===a.length){order.push(...a);grp(k+1);order.length-=a.length;return;}
            for(let h=j;h<a.length;h++){[a[j],a[h]]=[a[h],a[j]];perm(j+1);[a[j],a[h]]=[a[h],a[j]];}
        }
        perm(0);
    }
    grp(0);return n+":"+groups.map(g=>g.key+"x"+g.a.length).join(",")+":"+best;
}
function extend(A,mask){
    const n=A.length;return [...A.map((r,i)=>[...r,!!(mask>>i&1)]),[...Array.from({length:n},(_,i)=>!!(mask>>i&1)),false]];
}
function card(A,v){return A.filter((_,i)=>i!==v).map(r=>r.filter((_,j)=>j!==v));}
let graphs=[[]],log=[];
const expected=[1,1,2,4,11,34,156,1044];
for(let n=0;n<=7;n++){
    let bad=0;
    for(const A of graphs){
        const ck=A.map((_,i)=>canonical(card(A,i))),rk=A.map((_,i)=>canonical(A,i));
        for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(ck[i]===ck[j]&&rk[i]!==rk[j])bad++;
    }
    log.push({n,graphs:graphs.length,bad});
    if(graphs.length!==expected[n]||bad!==0)throw Error("small-order failure "+JSON.stringify(log.at(-1)));
    if(n===7)break;
    const next=new Map;
    for(const A of graphs)for(let mask=0;mask<2**n;mask++){
        const B=extend(A,mask),key=canonical(B);if(!next.has(key))next.set(key,B);
    }
    graphs=[...next.values()];
}
console.log(JSON.stringify(log));
