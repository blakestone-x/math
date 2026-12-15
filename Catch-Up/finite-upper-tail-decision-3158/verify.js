"use strict";
/* Catch-Up packet 3158. Node: node verify.js.
 * BigInt reference decision procedure and separate bitmask regressions.
 * Labels in those bounded regressions only reach 131; Number arithmetic
 * is exact on all test data. No large factorial-box enumeration is run.
 */
(function (out) {
    const counts = Object.create(null);
    const count = k => counts[k] = (counts[k] || 0) + 1;
    const check = (b, msg) => { if (!b) throw Error(msg || "test failed") };
    // Reference algorithm with exact BigInt labels, deficits and cutoffs.
    // Use sorted arrays of positive, distinct BigInts. Resource limits may
    // intervene long before a large factorial-box search finishes.
    function direct() {
        const memo = new Map();
        function V(S,d) {
            if (!S.length) return d===0n ? 0 : -1;
            const key = d+":"+S.join(",");
            if (memo.has(key)) return memo.get(key);
            let best=-1;
            for (const x of S) {
                const U=S.filter(t=>t!==x), h=x-d;
                const pay=!(S.length%2) || h>=0n ? -V(U,h) : V(U,-h);
                best=Math.max(best,pay);
                if (best===1) break;
            }
            memo.set(key,best);
            return best;
        }
        function profile(B) {
            check(B.length%2 && B.every((x,i)=>typeof x==="bigint" && x>0n && (!i || B[i-1]<x)));
            const X=B[B.length-1];
            if (B.length===1) return [X,0n,0n];
            let G=0n;
            for (let i=1;i<B.length;i+=2) G+=B[i]-B[i-1];
            const zeros=[];
            for (let d=X-G; d<=X+G; ++d) if (V(B,d)===0) zeros.push(d);
            if (zeros.length!==1 || zeros[0]<X) return null;
            const a=zeros[0];
            for (let d=X-G; d<=X+G; ++d)
                if (V(B,d)!==Number(a>d)-Number(a<d)) return null;
            const W=X+G-a, j=W-2n*(a-B[B.length-3])-2n;
            check(W%2n===0n);
            return [a,W,j<0n?0n:j];
        }
        function* tails(lo,hi,k) {
            if (!k) { yield []; return }
            for (let t=lo; t<=hi-k+1n; ++t)
                for (const rest of tails(t+1n,hi,k-1n)) yield [t,...rest];
        }
        function* boxes(B,a,J) {
            function bound(k) {
                let h=B.reduce((s,t)=>s+t, a+J+1n);
                for (let i=2n;i<=k+1n;++i) h*=i;
                return h;
            }
            for (let m=1n;m<=J-2n;++m) yield [2n*m,a+1n,a+J-m,bound(2n*m)];
            for (let m=1n;m<=J-4n;++m) yield [2n*m+1n,0n,J-m-3n,bound(2n*m+1n)];
        }
        function decide(B) {
            const c=profile(B);
            if (!c) return null;
            const [a,W,J]=c;
            for (const [k,lo,hi,H] of boxes(B,a,J))
                for (const T of tails(a+1n,H,k))
                    for (let d=lo;d<=hi;++d)
                        if (V(B.concat(T),d)!==V([a].concat(T),d)) return null;
            return a;
        }
        return {profile,boxes,tails,decide};
    }
    check(direct().decide([8n])===8n);
    check([...direct().tails(11n,14n,2n)].map(a=>a.join(",")).join(";")==="11,12;11,13;11,14;12,13;12,14;13,14");
    const lo = s => s & (-s);
    const bit = s => 31 - Math.clz32(s);
    const pop = s => { let n=0; for (; s; s &= s-1) ++n; return n };
    const mask = k => (1 << k)-1;
    function engine(V) {
        check(V.length <= 18 && V.every((x,i) => x>0 && x<140 && (i===0 || x>V[i-1])));
        const N = mask(V.length);
        const memo = new Map();
        const val = b => V[bit(b)];
        const sum = s => { let r=0; for (;s;s &= s-1) r += val(lo(s)); return r };
        // Both Γ and σ are the same alternating sum read backwards.
        function alternating(s) {
            let a=0, sign=1;
            for (;s;s ^= 1<<bit(s), sign=-sign) a += sign*val(s);
            return a;
        }
        // Mode 0: normalized. Mode 1: literal one-counter recursion.
        // Mode 2: complete turns by enumerating all nonempty subsets.
        function value(s,d,mode=0) {
            if (!s) {check(d>=0); return d ? -1 : 0}
            check(Number.isInteger(d) && Math.abs(d)<4096);
            const key = (3*s+mode)*8192 + d + 4096;
            if (memo.has(key)) return memo.get(key);
            let best = -1;
            if (mode===2) {
                if (sum(s)<=d) best = Math.sign(sum(s)-d);
                else for (let p=s; p; p=(p-1)&s) {
                    const v = sum(p);
                    if (!d ? pop(p)!==1 : (v<d || v-val(p)>=d)) continue;
                    best = Math.max(best, -value(s^p, v-d, 2));
                }
            } else {
                const force = !mode && !(pop(s)&1);
                if (force) check(d>=0);
                for (let r=s; r; r &= r-1) {
                    const b=lo(r), h=val(b)-d;
                    const a = force || h>=0 ? -value(s^b,h,mode) : value(s^b,-h,mode);
                    if (a>best) best=a;
                    if (best===1) break;
                }
            }
            memo.set(key,best);
            return best;
        }
        function profile(s) {
            const X=val(s), G=alternating(s^(1<<bit(s)));
            let a;
            for (let v=X-G;v<=X+G;++v) {
                const z=value(s,v);
                if (z===0 && a===undefined && v>=X) a=v;
                else if (z!==(a===undefined?1:-1)) return null;
            }
            if (a===undefined) return null;
            const W=X+G-a, A=val(s & mask(bit(s & mask(bit(s)))));
            const J=Math.max(0,W-2*(a-A)-2);
            check(!(W&1) && !(J&1));
            return [a,W,J];
        }
        return {N, val, sum, alternating, value, profile};
    }
    for (let D=2; D<10; ++D) {
        for (let r=1; r<1<<(D-1); ++r) {
            if (!(pop(r)&1)) continue;
            const B=[1];
            for (let i=0; i<D-1; ++i) if (r&(1<<i)) B.push(2+i);
            B.push(D+1);
            const root=engine(B);
            const c=root.profile(root.N);
            const ref=direct(), BB=B.map(BigInt);
            check(String(c)===String(ref.profile(BB)));
            if (!c || c[2]<=2) check(ref.decide(BB)===(c && BigInt(c[0])));
            count("odd blocks");
            if (!c) { count("rejected isolated"); continue }
            const [a,W,J]=c;
            if (J>2) continue;
            count("accepted without tail tests");
            const T=[a+1,a+2,a+3,a+4];
            const L=engine(B.concat(T)), R=engine([a].concat(T));
            for (let t=1;t<16;++t) {
                const s=root.N | (t<<B.length), q=1 | (t<<1);
                const odd=pop(s)&1;
                for (const d of (odd?[-1,0,a,a+1,a+3,a+6]:[0,1,3])) {
                    check(L.value(s,d)===R.value(q,d));
                    count("context values");
                    for (let p=t;p;p &= p-1) {
                        const b=lo(p), y=a+1+bit(b);
                        const h=odd?Math.abs(y-d):y-d;
                        check(L.value(s^(b<<B.length),h)===R.value(q^(b<<1),h));
                        count("tail actions");
                    }
                }
            }
        }
    }
    for (const B of [[100,104,107,110,111,112,113],[100,104,109,113,114,115,117,118,119]]) {
        const base=engine(B), b=base.N;
        const [a,W,J]=base.profile(b);
        check(a===B[B.length-1] && W===B.length+1 && J===W-6);
        const ref=direct(), BB=B.map(BigInt);
        check(String([a,W,J])===String(ref.profile(BB)));
        if (J===2) check(ref.decide(BB)===BigInt(a));
        else {
            const h=BB.reduce((s,x)=>s+x,124n);
            check(String([...ref.boxes(BB,119n,4n)])===String([[2n,120n,122n,6n*h],[4n,120n,121n,120n*h]]));
            check(String([...ref.boxes(BB,119n,6n)].slice(-2).map(A=>A.slice(0,3)))===String([[3n,0n,2n],[5n,0n,1n]]));
        }
        out("example ["+B.join(", ")+"] a W J "+[a,W,J].join(" "));
        if (W===8) for (let v=105;v<=121;++v) {
            for (const mode of [0,1,2]) check(base.value(b,v,mode)===Math.sign(a-v));
            count("isolated example triple replay");
        }
        for (let m=1;m<=3;++m) for (const delta of [0,5]) for (const even of [false,true]) {
            const k=2*m+Number(even);
            const T=Array.from({length:k},(_,i)=>a+i+1+(i>=(even?1:2)?delta:0));
            const {N,val,alternating:F,value:f}=engine(B.concat(T));
            const t=N^b, Y=1<<bit(t);
            function oddLine(r,x,z,w,limit) {
                check((pop(r)&1) && w-F(r)>=limit && limit>=a+J && limit>a);
                check(w-val(x)-val(z)>0);
                for (let p=r; p; p &= p-1) {
                    const u=lo(p);
                    if (r===u) {
                        check(f(b^x^z,val(x)+val(z)-w+val(u))===1);
                        count("retreats to isolated game");
                    } else {
                        const y=(p^u)?lo(p^u):1<<bit(r^u);
                        oddLine(r^u^y,x,z,w+val(y)-val(u),limit);
                    }
                }
                for (let p=b^x^z; p; p &= p-1) {
                    const l=lo(p), y=1<<bit(r), C=N&((b^x^z^l)|(r^y));
                    const h=w+val(y)-val(x)-val(z)-val(l), gap=h-F(C);
                    check(gap>=limit-a-J);
                    count("third low width checks");
                    if (!gap) { check(f(C,h)<=0); count("exact width equality") }
                }
            }
            function evenLine(r,x,w,limit) {
                check(!(pop(r)&1) && w-F(r)>=limit && limit>a && limit+2>=a+J);
                check(w-val(x)>0);
                if (!r) {
                    check(f(b^x,w-val(x))===-1);
                    count("even retreats");
                    return;
                }
                for (let p=r;p;) {
                    const u=lo(p), y=lo(p^u);
                    p ^= u^y;
                    evenLine(r^u^y,x,w+val(y)-val(u),limit);
                    evenLine(r^u^y,x,w-val(y)+val(u),limit);
                }
                const y=1<<bit(r);
                for (let p=b^x;p;p &= p-1) oddLine(r^y,x,lo(p),w+val(y),w+F(r));
            }
            const limit=F(t)+(even?0:a+1);
            if (limit+(even?2:0)<a+J) continue;
            for (let p=b;p;p &= p-1) {
                const x=lo(p);
                if (even) evenLine(t^Y,x,val(Y),limit);
                else for (let q=b^x;q;q &= q-1) oddLine(t^Y,x,lo(q),a+1+val(Y),limit);
            }
            if (!even && m===J-1 && limit===a+J) {
                check(f(t,1)===0 && f(t|(1<<bit(b)),a+1)>=0);
                count("odd unit-pair boundary");
            }
            if (even && m===J-3 && limit+2===a+J) {
                check(f(t|(1<<bit(b)),0)===0);
                count("even unit-pair boundary");
            }
        }
    }
    for (const k of Object.keys(counts).sort()) out(k+" "+counts[k]);
    for (const k of ["exact width equality","odd unit-pair boundary","even unit-pair boundary","retreats to isolated game"]) check(counts[k]);
    out("PASS: finite regressions only; no large factorial-box enumeration");
})(typeof text==="function" ? text : console.log);
