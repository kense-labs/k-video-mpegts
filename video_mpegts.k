namespace video_mpegts;

import std;
import .internal.video_mpegts_core;

struct TsParseResult {
    ok:           bool = false,
    rc:           i64  = 0,
    packet_count: i64  = 0,
    first_pid:    i64  = -1,
}

inline fn mpegts_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_ts_packet"; }
    if rc == 2 { return "invalid_ts_sync_byte"; }
    return "unknown_error";
}

inline fn build_ts_fixture(packets: i64, pid: i64, bad_sync: bool, trunc: bool) -> u8[>..] {
    return video_mpegts_core::build_ts(packets, pid, bad_sync, trunc);
}

inline fn parse_packets(data: const u8[:]) -> TsParseResult {
    if data.len == 0 || (data.len % 188) != 0 {
        return TsParseResult { ok: false, rc: 1, .. };
    }
    let cnt = data.len / 188;
    var first_pid: i64 = -1;
    for i in 0..cnt {
        let off = i * 188;
        if off >= data.len || data[off] != 71 {
            return TsParseResult { ok: false, rc: 2, .. };
        }
        if i == 0 {
            first_pid = video_mpegts_core::extract_pid(data, off);
        }
    }
    return TsParseResult { ok: true, rc: 0, packet_count: cnt, first_pid: first_pid };
}
