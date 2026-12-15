"use strict";
// 3166. Direct finite space enumeration. Arithmetic on probabilities is
// rational BigInt, including every conditional probability and moment.
const out = {};
function check(b, msg) { if (!b) throw Error(msg); }
function inc(k,n=1) { out[k]=(out[k]||0)+n; }
function R(a,b=1) {
    let n=BigInt(a),d=BigInt(b);
    check(n>=0n && d>0n, "rational");
    let x=n,y=d;
    while(y) [x,y]=[y,x%y];
    return [n/x,d/x];
}
const zero=R(0),one=R(1);
const eq=(a,b)=>a[0]===b[0] && a[1]===b[1];
const le=(a,b)=>a[0]*b[1]<=a[1]*b[0];
const mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]);
const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const sub=(a,b)=>R(a[0]*b[1]-b[0]*a[1],a[1]*b[1]);
const max=(a,b)=>le(a,b)?b:a;
const min=(a,b)=>le(a,b)?a:b;
const inv=a=>R(a[1],a[0]);
const pow=(a,n)=>R(a[0]**BigInt(n),a[1]**BigInt(n));
const pc=x=>x.toString(2).split("1").length-1;
function words(sizes,free) {
    let a=[[]];
    for (const n of sizes) {
        let b=[];
        for(const p of a) for(let j=free?-1:0;j<n;j++) b.push([...p,j]);
        a=b;
    }
    return a;
}
function combinations(list,k,visit,start=0,pre=[]) {
    visit(pre);
    if (k>0) for(let j=start;j<list.length;j++)
        combinations(list,k-1,visit,j+1,[...pre,list[j]]);
}
function space(sizes,weights,dependent=false) {
    const n=sizes.length, atoms=words(sizes,false);
    const ps=atoms.map((x,i)=>dependent?BigInt(weights[i]):
               x.reduce((a,b,j)=>a*BigInt(weights[j][b]),1n));
    const total=ps.reduce((a,b)=>a+b,0n);
    const mu=ps.map(a=>R(a,total));
    const bit=atoms.map((_,i)=>1n<<BigInt(i));
    const idx=new Map(atoms.map((x,i)=>[x.join(),i]));
    const faces=words(sizes,true).map((x,id)=>{
        const supp=x.reduce((s,a,i)=>a<0?s:s|(1<<i),0);
        let bits=0n;
        const rows=[];
        for(let t=0;t<atoms.length;t++) if(x.every((a,i)=>a<0||a===atoms[t][i])){
            bits |= bit[t]; rows.push(t);
        }
        return {x,id,supp,bits,rows,k:pc(supp)};
    });
    const index=new Map(faces.map(q=>[q.x.join(),q]));
    for (const q of faces) {
        q.parents=[];
        for(let i=0;i<n;i++) if(q.x[i]>=0) {
            const y=q.x.slice(); y[i]=-1;
            q.parents.push(index.get(y.join()).bits);
        }
    }
    function prepare(e) {
        if(e.w) return;
        e.over=atoms.map(x=>idx.get(x.map((u,i)=>e.x[i]<0?u:e.x[i]).join()));
        let floor=one;
        for(const y of e.rows) {
            let den=0n;
            for(let t=0;t<ps.length;t++) if(e.over[t]===y) den+=ps[t];
            floor=min(floor,R(ps[y],den));
        }
        if (!dependent) check(eq(floor,e.rows.reduce((a,t)=>add(a,mu[t]),zero)), "fiber");
        e.w=inv(sub(one,floor));
    }
    function evalFamily(es,constant=null) {
        for(const e of es) prepare(e);
        const blocked=es.reduce((b,e)=>b|e.bits,0n);
        const F=atoms.map(()=>zero), K=atoms.map(()=>-1);
        for(const q of faces) {
            // Direct containment and maximality by testing parent faces.
            if ((blocked & q.bits)!==0n || q.parents.some(P=>(P&blocked)===0n)) continue;
            let weight=one;
            for (const P of q.parents) {
                let best=zero;
                for(const e of es) if((e.bits&P)!==0n) best=max(best,constant||e.w);
                check(le(one,best),"private");
                weight=mul(weight,best);
            }
            for(const t of q.rows) {
                F[t]=max(F[t],weight);
                K[t]=Math.max(K[t],q.k);
            }
        }
        let Z=zero;
        for(let i=0;i<F.length;i++) Z=add(Z,mul(mu[i],F[i]));
        return {F,K,Z};
    }
    function verify(es) {
        const a=evalFamily(es);
        check(le(a.Z,one),"upper");
        inc(dependent?"dependent":"product");
        if(!dependent) {
            const red=es.filter(e=>!es.some(f=>e!==f && (e.bits&f.bits)===e.bits));
            const match=red.every(e=>red.every(f=>e===f || !(e.supp&f.supp)));
            check(eq(a.Z,one)===match,"equality");
            if(red.length<es.length) {
                const b=evalFamily(red);
                check(a.F.every((v,i)=>eq(v,b.F[i])),"dominated");
                inc("dominated");
            }
        }
        for(const e of es) if(es.every(f=>le(e.w,f.w))) {
            const b=evalFamily(es.filter(f=>f!==e));
            check(le(a.Z,b.Z),"deletion");
            for(let t=0;t<atoms.length;t++) {
                const s=e.over[t];
                if(s===t) check(eq(a.F[t],zero),"unsafe");
                else check(le(a.F[t],add(b.F[t],mul(sub(e.w,one),min(b.F[t],b.F[s])))),
                           "pointwise");
            }
            inc("lightest_deletions");
        }
    }
    function stability(es,r,p,expectExact=false) {
        const a=pow(p,r),lam=inv(sub(one,a));
        const delta=mul(mul(mul(pow(p,2*r-1),sub(one,p)),sub(one,pow(p,r-1))),pow(lam,2));
        const a0=evalFamily(es,lam);
        const defects=[];
        for(const e of es) {
            check(e.k<=r && le(lam,e.w),"admissible");
            if(e.k<r) defects.push(e.supp);
            else for(const f of es) if(e.id<f.id && f.k===r && (e.supp&f.supp))
                defects.push(e.supp|f.supp);
        }
        const dp=new Map([[0,0]]);
        for(const D of defects) for(const [S,c] of [...dp])
            if(!(D&S)) dp.set(S|D,Math.max(c+1,dp.get(S|D)||0));
        const nu=Math.max(...dp.values()), bound=pow(sub(one,delta),nu);
        check(le(a0.Z,bound),"packing");
        if(expectExact) check(eq(a0.Z,bound),"sharp packing");
        for(let k=0;k<=n;k++) {
            let tail=zero;
            for(let i=0;i<mu.length;i++) if(a0.K[i]>=k) tail=add(tail,mu[i]);
            const fullMatch=es.every(e=>e.k===r && es.every(f=>f===e || !(e.supp&f.supp)));
            check(le(mul(tail,pow(lam,k)),a0.Z),"tail");
            check(eq(mul(tail,pow(lam,k)),one)===(fullMatch && es.length===k),"sharp tail");
            inc("tails");
        }
        for(const e of es) check(le(a0.Z,evalFamily(es.filter(f=>f!==e),lam).Z),
                                   "constant deletion");
        inc("packings");
        if(nu>=2) inc("multi_defect");
        if(expectExact) inc("prescribed_sharp");
        return a0.Z;
    }
    return {faces:faces.slice(1),verify,stability};
}

// All two-bit families; all families with at most three patterns in the
// next four spaces; two of these laws are dependent.
for(const [sizes,weights,dep,limit] of [
    [[2,2],[[1,2],[3,1]],false,12],
    [[2,2,2],[[1,2],[2,3],[3,1]],false,3],
    [[2,2,2],[3,7,2,6,4,5,3,9],true,3],
    [[3,2],[[2,3,4],[1,4]],false,3],
    [[3,3],[1,4,2,3,5,7,3,2,6],true,3]
]) {
    const g=space(sizes,weights,dep);
    combinations(g.faces,limit,g.verify);
}
{
    const g=space([2,2,2],[[1,1],[1,1],[1,1]]);
    combinations(g.faces.filter(e=>e.k<=2),3,E=>g.stability(E,2,R(1,2)));
}
for(const [a,b] of [[1,3],[1,2],[2,3]]) {
    const p=R(a,b);
    const binary=n=>space(Array(n).fill(2),Array(n).fill([b-a,a]));
    const pos=e=>e.x.every(x=>x!==0);
    let g=binary(4);
    combinations(g.faces.filter(e=>e.k===2 && pos(e)),6,E=>g.stability(E,2,p));
    combinations(g.faces.filter(e=>e.k===3 && pos(e)),4,E=>g.stability(E,3,p));
    for(let r=2;r<=4;r++) for(let t=1;t<r;t++) {
        const n=2*r-t;
        g=binary(n);
        const e0=(1<<r)-1,e1=e0<<(r-t);
        const E=g.faces.filter(e=>pos(e) && [e0,e1].includes(e.supp));
        check(E.length===2,"pair");
        const z=g.stability(E,r,p,t===1);
        const loss=mul(mul(mul(pow(p,n),sub(one,pow(p,t))),sub(one,pow(p,r-t))),
                       pow(inv(sub(one,pow(p,r))),2));
        check(eq(sub(one,z),loss),"pair formula");
    }
    g=binary(6);
    const E=g.faces.filter(e=>pos(e) && [3,6,24,48].includes(e.supp));
    g.stability(E,2,p,true);
}
check(out.multi_defect>0 && out.dominated>0,"coverage");
console.log(Object.keys(out).sort().map(k=>k+"="+out[k]).join(" "));
console.log("OK");
