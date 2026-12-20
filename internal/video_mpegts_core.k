namespace video_mpegts_core;

import std;

fn extract_pid(b: const u8[:], off: i64) -> i64 {
    return ((b[off + 1] as i64) % 32) * 256 + (b[off + 2] as i64);
}

fn build_ts(packets: i64, pid: i64, bad_sync: bool, trunc: bool) -> u8[>..] {
    var out: u8[>..] = [];
    for p in 0..packets {
        out.push(if bad_sync && p == 0 { 0 } else { 71 });
        out.push(((pid / 256) % 32) as u8);
        out.push((pid % 256) as u8);
        out.push((16 + (p % 16)) as u8);
        let fill = if trunc && p == packets - 1 { 180 } else { 184 };
        for _ in 0..fill { out.push(0); }
    }
    return out;
}
