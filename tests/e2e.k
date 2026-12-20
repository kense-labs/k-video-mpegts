import std;
import video_mpegts from "..";

fn main() {
    let raw = video_mpegts::build_ts_fixture(2, 256, false, false);
    let r = video_mpegts::parse_packets(raw[..]);
    assert(r.ok && r.packet_count == 2 && r.first_pid == 256);

    let trunc = video_mpegts::build_ts_fixture(2, 256, false, true);
    let e = video_mpegts::parse_packets(trunc[..]);
    assert(!e.ok && e.rc == 1);
    assert(video_mpegts::mpegts_diagnostic(e.rc) == "truncated_ts_packet");
    assert(video_mpegts::mpegts_diagnostic(0) == "ok");
    assert(video_mpegts::mpegts_diagnostic(1) == "truncated_ts_packet");
    assert(video_mpegts::mpegts_diagnostic(2) == "invalid_ts_sync_byte");
    assert(video_mpegts::mpegts_diagnostic(99) == "unknown_error");
    let cov_bs = video_mpegts::build_ts_fixture(1, 256, true, false);
    let cov_e2 = video_mpegts::parse_packets(cov_bs[..]);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    print("E2E OK");
}
