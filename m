Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836833;
	b=byjQt4RHybNU6z4tECU1ZIz5cyzWk7u6cOIoJh624RaOP788ObANQU28BrLq5dgnhD1U
	 hEW1hwiAQTIbSST5VeT+UWjCmwpdC4t6893PolO7TEht7JpqOUSZhQOAKJhzcMixhp3Om
	 yL0c6q2hvGSQwgH1ruWZR+gouZ2z2cQxoPZUEd9JKXVj3JEn2Ubn/44uShrQs8l7A7/Sv
	 90kYP+390rGqsbAnHeTLc5pmpkOgqj5pGVR0f4h9qJg8pc7Y9557Ruamwy095efh1oN1S
	 FjNQ1uSEgPqhTqJSCIKHHRxBEsL+yyu7Zx2dFYfVN2jlBsd5zplsLqmqmdIqLYousfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836833;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Envelope-From;
	bh=Nxh0ETs/IlsbWSFQSMhUy1GV4qMEUBpCP7MV/4pcTlM=;
	b=iKZRl7DU6HEX9MQa+dWbQgYtVq8IQmhOszOqzHeUkwaGUGjIjGfhS4sRLTFOP7TbwlOG
	 dSJKwAiaxmUP79NimhgARpg2YMMEl82kuZdXOcDdAKPAhcrZQ/ijioqAxvWrUkNF1/4w1
	 Byqnfjgunz3BP6IMnuRY0cwjPqWaaaoI+OpKJEu90ZYX7nEg6Kqc88OHohf9C0iw4ABqd
	 BH8DrJRPBMQ1tIx/VGHx3tOI/zuCh4/HiIkR6gGcLXWpm/fpe5zIRr0jUF2eAXRquUtFQ
	 6+lEBTjMqiijD0WydDeqUoEjgszy6dN5AXlW46gmqbDoTqCUBVE49dWMWRpmCHZmV0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=KwXhkd0k;
	arc=none smtp.remote-ip=198.54.127.78
Received: from out-zbxj-a78.jellyfish.systems (out-zbxj-a78.jellyfish.systems [198.54.127.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27DF606A31F
	for <cgroups@vger.kernel.org>; Fri,  1 Jan 2027 20:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=KwXhkd0k
Received: from tychen.cc (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k1GHY4T1Wz6tkL;
	Fri, 01 Jan 2027 20:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798836811;
	bh=Nxh0ETs/IlsbWSFQSMhUy1GV4qMEUBpCP7MV/4pcTlM=;
	h=From:To:Cc:Subject:Date:From;
	b=KwXhkd0kyvp0ZOsyNYVz4pIHe/Eo2spqcikz9Az4pg+tedRdXqFrklLaZGPRTKOcG
	 +STHE6joalO8c95MC2aFBnTV+X6X5OJAF7O3mZn/i847I4TZd69nxxci8K1ckjuGK2
	 0CgmpHCT6f10h0TVhh/qEwx8XQBD9ymemGoUfq0qu+NBfaCIy6uEJmOdbmh/dK3Ovq
	 bGbHtD96uWj3jOutachAz+iXQiEbVh2ZiCxm3h3QLBkNU1Na5+O52r7HH2RRFjgcbY
	 lYoopm6ThVB5eZr00u4Ppckv62QRfMV+t1NxfKj5zsXxW+S0TZy/Hkcsi98p5Ch3qz
	 SVLm4vIVbJ7TQ==
From: Tianyi Chen <hi@tychen.cc>
To: Tejun Heo <tj@kernel.org>, Jan Kara <jack@suse.cz>,
    Roman Gushchin <roman.gushchin@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>, Liz Fong-Jones <lizf@honeycomb.io>,
 linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org,
 Tianyi Chen <hi@tychen.cc>
Subject: writeback: retry cleanup when an offline wb drains?
Date: Sat, 02 Jan 2027 05:53:26 +0900
Message-ID: <179883680690.428300.17801155548879805005@tychen.cc>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Envelope-From: hi@tychen.cc

Hi all,

I can cut the fsync() time for a 4 KiB append on XFS from 256.5 ms
to 4.0 ms just by removing an unrelated empty cgroup beforehand.
Those are medians of three KVM boots each on 4282ca8931bb.

The original writer was capped at 16 KiB/s. After it fsynced the
file and exited, I removed its cgroup and ran syncfs(). The append
came from a sibling cgroup with a 1 GiB/s limit.

In a separate trace on ec4bfec84a86 with both writers capped at
16 KiB/s, the new bio queued in the old group for 252 ms even though
syncfs() had emptied the wb's dirty lists. Removing the empty group
triggered another scan [1] and the inode moved to the parent.

Once the wb drains, should cleanup retry on its own or wait for
another cgroup to go offline?

The reproducer is below (idle vs. drop).

Thanks,
Tianyi

[1] https://lore.kernel.org/all/20261015-wb-dying-cgwb-flush-v7-0-9278d9ebaf5d@honeycomb.io/

--- repro.py ---
#!/usr/bin/env python3
"""Run once per fresh VM as root. syncfs covers the whole scratch filesystem.
Use a directly mounted XFS virtio disk and a cgroup v2 parent with io and
memory enabled in cgroup.subtree_control. No other cgroup churn during a run.

    python3 repro.py /mnt/xfs /sys/fs/cgroup idle   # also try drop, pre
"""
import argparse
import ctypes
import os
import tempfile
import time
import traceback
from contextlib import ExitStack
from pathlib import Path

now = time.monotonic
syncfs = ctypes.CDLL(None, use_errno=True).syncfs


def until(deadline):
    time.sleep(max(0, deadline - now()))


def writer(group, path, epoch=None):
    pid = os.fork()
    if pid:
        if os.waitpid(pid, 0)[1]:
            raise SystemExit("writer failed")
        return
    try:
        (group / "cgroup.procs").write_text("0")
        old = epoch is None
        with path.open("xb" if old else "ab", buffering=0) as f:
            if not old:
                until(epoch + 1.5)
            start = now()
            if f.write((b"H" if old else b"C") * 4096) != 4096:
                raise IOError("short write")
            t = now()
            os.fsync(f.fileno())
            end = now()
            ino = os.fstat(f.fileno()).st_ino
        when = "H" if old else f"C write +{1000*(start-epoch):.3f} ms"
        print(f"{when} ino={ino} fsync={1000*(end-t):.3f} ms", flush=True)
    except BaseException:
        traceback.print_exc()
        os._exit(1)
    os._exit(0)


def run(mount, parent, mode):
    if not mount.is_mount() or mount.stat().st_dev == Path("/").stat().st_dev:
        raise SystemExit("use a separate scratch mount")
    dev = mount.stat().st_dev
    disk = f"{os.major(dev)}:{os.minor(dev)}"
    subtree = (parent / "cgroup.subtree_control").read_text().split()
    if not {"memory", "io"} <= set(subtree):
        raise SystemExit("parent needs +memory +io")

    with tempfile.TemporaryDirectory(dir=mount) as tmp, ExitStack() as cleanup:
        path = Path(tmp) / "data"

        def group(base, name, wbps=None):
            p = Path(tempfile.mkdtemp(prefix=name, dir=base))
            cleanup.callback(lambda: p.exists() and p.rmdir())
            if wbps:
                (p / "io.max").write_text(f"{disk} wbps={wbps}")
            return p

        m = group(parent, "M", 1 << 30)
        (m / "cgroup.subtree_control").write_text("+memory +io")
        h = group(m, "H", 16384)
        c = group(m, "C", 1 << 30)
        u = group(parent, "U")

        writer(h, path)
        with path.open("rb") as f:
            if mode == "pre" and syncfs(f.fileno()):
                raise OSError(ctypes.get_errno(), "pre syncfs")
        h.rmdir()
        zero = now()
        until(zero + .2)
        with path.open("rb") as f:
            start = now()
            if syncfs(f.fileno()):
                raise OSError(ctypes.get_errno(), "post syncfs")
            end = now()
        until(zero + 1.1)
        action = now()
        if mode == "drop":
            u.rmdir()
        print(f"{mode} syncfs +{1000*(start-zero):.3f}..{1000*(end-zero):.3f} ms"
              f" action +{1000*(action-zero):.3f} ms", flush=True)
        writer(c, path, zero)
        if path.read_bytes() != b"H"*4096 + b"C"*4096:
            raise IOError("unexpected contents")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mount", type=Path)
    parser.add_argument("parent", type=Path)
    parser.add_argument("mode", choices=["idle", "drop", "pre"])
    args = parser.parse_args()
    run(args.mount, args.parent, args.mode)
