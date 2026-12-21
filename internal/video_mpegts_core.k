namespace video_mpegts_core;

import std;

inline fn extract_pid(b: const u8[:], off: i64) -> i64 {
    let o1 = off + 1; let o2 = off + 2; let b1: i64 = if o1 >= 0 && o1 < b.len { b[o1] } else { 0 }; let b2: i64 = if o2 >= 0 && o2 < b.len { b[o2] } else { 0 }; return ((b1 & 31) << 8) | b2;
}

inline fn build_ts(packets: i64, pid: i64, bad_sync: bool, trunc: bool) -> u8[>..] {
    var out: u8[>..] = [];
    for p in 0..packets {
        out.push(if bad_sync && p == 0 { 0 } else { 71 });
        out.push(((pid >> 8) & 31) as u8);
        out.push((pid & 255) as u8);
        out.push((16 + (p & 15)) as u8);
        let fill = if trunc && p == packets - 1 { 180 } else { 184 };
        for _ in 0..fill { out.push(0); }
    }
    return out;
}
