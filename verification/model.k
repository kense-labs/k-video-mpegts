import std;
import video_mpegts from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pk in 1..3 {
        for bs in 0..2 {
            for tr in 0..2 {
                let buf = video_mpegts::build_ts_fixture(pk, 256, bs == 1, tr == 1);
                let res = video_mpegts::parse_packets(buf[..]);
                let exp = (bs == 0) && (tr == 0);
                let post = if exp {
                    res.rc == 0 && res.packet_count == pk && res.first_pid == 256
                } else {
                    res.rc > 0 && res.packet_count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
