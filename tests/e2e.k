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
    print("E2E OK");
}
