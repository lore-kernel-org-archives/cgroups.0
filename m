Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044677;
	b=ECyeZ7Jp4UIzxfJwk/zOTTb2jmMy+cqs8VUM4hkzBkgyTeWRY6K9Bbn8cDMWUXdP4Lec
	 IKaCRulgc0LVkdulC3SGm/s55iv44764yJ6jg5yDrQDu7fgxPzJLVMxVicdpXciscSUVk
	 mne8ZTSVMeAAAcmb2uDVgW5tA6UrqhPl1nm1+SHNTEcethC8zVzWLXMaMXvdd636IGCvf
	 25fjRb0DGSYhJYJ7ca1Phn/Ff3IMH780h+FOE7xVj8mBrpAl5yvJyX+T4X2+kDqouCx79
	 ibOcso1+iFqtjxRm2mmr/DCjOw9J4lQPhQwNU8K0+DHaOD+Yzud4tnfpzq8PWW2YIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044677;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:Cc:Subject:Message-Id:
	 Content-Transfer-Encoding:To:Date:X-Mailer:Content-Type:From:
	 Mime-Version:X-Lms-Return-Path;
	bh=06GoYsMXfwJu3+KCMPKUqcGzOrdaAGlJbNbR2DPZR4Q=;
	b=PE93mS0BeOrtywwB1JUGVp3ylu3vd3vk0L/DzPgCLiuyGPm/3dGQOXElteeHgQh5RJMI
	 T0tLLH+nShsUoISwGkZogsKdp2qxy3Esp3su8/8NphL14YJZq0O2B+PPlioWKbK92EnrN
	 vVBhgzlswlC7kFPrCW1/S2+rG54qpYGdt46BbcL3cvIjYahei3MyGzf9FgEWrJb6zg/lP
	 lYnG9EY8sF3tztnG2lQX4SVGGFRbSsO2dEPVjr6e5rgeQnOrmMqzpwP5zioBtnpv9PyP2
	 TWQ3Q2B9rOBTx7XsqHcc80XVuMTy11wPBsoeuIvpa1lx9nm4UcZvN4fTn8Z+Egopryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qDjPkYlQ;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB370606A31A
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 16:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB370606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=qDjPkYlQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798044671; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=06GoYsMXfwJu3+KCMPKUqcGzOrdaAGlJbNbR2DPZR4Q=;
 b=qDjPkYlQRiN/3SNbaegtKXI7sYyvC5yLaPGdzddIH8yKG3b9phwej2jG0J1GHK6CaEnouQ
 cTL8EV2eQlI5OPNXLlhHeRyYAf7+hbHJjSGqVm7dr9rl3ySaAk3DDvlGQltoiqGt5ncknW
 8ZURIAPYM9yfWwfGtzDHXeg2A17HQ7s8NExqdwmUf3HzKGo5gfmvmhrocLYkpzBtqWIHIN
 7BkbxeeL3lQmMnQXJjdaqVIzXKvfw54/bYvDd+bR+UA9vjCVSr8BvMtv5xppi6/m1+HUQy
 oh3qEbrj9fFUT0pMAwI0dU6FKJWAdTcZe2fKfLS4HHdacDCZMfVnGcJZAD5QHA==
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [PATCH v3 0/5] cgroup/rstat: Reduce lock contention in css_rstat_flush()
Message-Id: <20261223165031.435143-1-zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Date: Thu, 24 Dec 2026 00:50:26 +0800
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2bfbfd+f8aae7+vger.kernel.org+zhouchuyi@bytedance.com>

Changes in v3:
 - Drop the RFC tag.
 - Split the first patch into a refactoring of css_rstat_flush()
   (patch 1) and the check for pending updates (patch 2).
 - In patch 2, make css_rstat_exit() take the lock for every possible
   CPU, as requested by Tejun [3]. Sashiko pointed out [4] that
   a flusher can still read the per-CPU state after unlinking the css.
   The write barrier in write_seqcount_end() does not order those
   reads before the final sequence update. Taking the lock ensures
   the flusher has finished before the state is freed.
 - Add a forward declaration of struct rstat_backlog to
   include/linux/cgroup-defs.h (patch 2, Tejun).
 - Rebase onto cgroup/for-next. In patch 3, put ->updated_pprev and
   ->flush_next in a union to avoid growing struct css_rstat_cpu.
 - Rerun the benchmarks and update the results.

v2: https://lore.kernel.org/bpf/cover.1797845576.git.zhouchuyi@bytedance.com/
[3]: https://lore.kernel.org/cgroups/b8f545a958a03f5527d5d096c01beec0@kernel.org/
[4]: https://lore.kernel.org/bpf/sashiko-outbox-281408@kernel.org/

Changes in v2:
 - Move the per-CPU locking from v1 [1] into the common rstat path
   for base statistics, blkcg and memcg. Limit parallelism to draining
   backlogs, building update trees and collecting flush lists. Keep
   the subsystem lock for counter updates and callbacks. This
   preserves cgrp->bstat, which the BPF collector in the "below"
   monitoring tool reads directly. Calling bpf_rstat_flush() under
   rstat_base_lock removes the need for a separate BPF lock and
   static key.
 - Skip CPUs with no pending work before taking a lock in
   [RFC PATCH v2 1/4] (suggested by Alexei Starovoitov [2]).
   This also avoids the single-reader regressions in both cpu.stat
   tests from v1.

[1]: https://lore.kernel.org/bpf/cover.1797406441.git.zhouchuyi@bytedance.com/
[2]: https://lore.kernel.org/bpf/DNMOMYGOUFS9.3I0HV4F3EFTHJ@gmail.com/

Introduction
============

For each possible CPU, css_rstat_flush() takes the subsystem's
rstat lock before checking for pending updates. Consider a leaf
cgroup whose tasks are confined to four CPUs by a cpuset. On a
system with 240 possible CPUs, reading its cpu.stat still takes
rstat_base_lock 240 times in the flush loop, even if the other
236 CPUs have no updates to flush.

The same lock limits scalability when workers can run on any CPU.
Readers of different cgroups contend on rstat_base_lock even when
flushing different CPUs. As more readers spin on the lock, they
can spend more CPU time in the kernel and complete fewer reads
per second.

The cost of a full scan grows with the number of cgroups on the
host. On the 240-CPU system, a monitoring agent scanning 1024
cpu.stat files takes the lock 245,760 times in the flush loop
alone.

On a 240-CPU Xeon 8582C system with 1024 leaf cgroups, a single reader
continuously reading cpu.stat achieved 31,363 reads/s. With 16
readers splitting the same files evenly, aggregate throughput
dropped to 12,808 reads/s.

Per-CPU rstat backlog locks
===========================

Each CPU already has its own backlog and tree of updated cgroups.
The first patch factors out the flush loop. The second lets readers
skip CPUs with no pending work. The next two let readers build flush
lists for different CPUs in parallel. The last patch staggers the
scans.

  1. Factor the flush loop out of css_rstat_flush() so that
     css_rstat_exit() can call __css_rstat_flush() directly after
     validating the css. Keep the BPF kfunc's interface unchanged.

  2. An empty backlog can mean that another reader has already
     moved the updates to the tree. Skip a CPU only if its backlog
     is empty and the target css is off the tree. Use a sequence
     counter to detect a concurrent flush across both checks.
     Producers remain lockless. css_rstat_exit() always takes the
     lock for every possible CPU.

     Skipping CPUs with no pending work nearly doubled single-reader
     cpu.stat throughput for 1024 cgroups.

     All cgroups in a subsystem share a backlog per CPU. An update
     to one cgroup can still force readers of unrelated cgroups to
     take the subsystem lock. With patches 1 and 2 alone, 16 readers
     splitting 1024 cpu.stat files reached only 43% of the single-reader
     rate in the continuous read test.

  3. Each css has a single flush list link shared by all CPUs.
     Building flush lists for different CPUs in parallel would let
     one flusher overwrite another's links. Move the link to
     struct css_rstat_cpu so that each CPU has its own copy.

     Once a subtree is detached, the flusher no longer needs its
     back links. Reuse them for the flush list. This saves one
     pointer per css without increasing per-CPU memory usage.

  4. Use a separate lock for each CPU's backlog. Hold it while
     draining the backlog, building the update tree and collecting
     the target subtree into a flush list. Take the subsystem lock
     only if the list is non-empty. Hold both locks while updating
     shared counters and invoking the flush callbacks.

  5. Readers starting together can still queue on the same sequence
     of backlog locks. Start each scan at the reader's current CPU
     and wrap around to visit every possible CPU once.

Effect
======

On a two-socket Xeon 8582C machine with 240 logical CPUs, each of 1024 leaf
cgroups had a two-CPU quota and two worker threads. Readers ran on
fixed CPUs and split the files evenly. Workers could run on any CPU.
No BPF program was attached to bpf_rstat_flush().

Each worker used about 500 us of CPU time every 20 ms. In the
cpu.stat test, workers ran a compute loop. In the io.stat test,
each worker issued a 4 KiB direct read per interval. In the
memory.stat test, it discarded and faulted in 96 anonymous pages
per interval.

Sixteen readers each scanned 64 files once a second for ten rounds.
Each run reports the median wall time over the ten rounds.

Total reader sys is the combined CPU time all 16 readers spent in
kernel mode per scan. For each run, we summed the changes in ru_stime
from getrusage(RUSAGE_THREAD) across all readers and averaged the
total over the ten rounds. Since readers can run on different CPUs
at the same time, this sum can exceed the elapsed wall time.

Both tables show the median of three runs.

Time per scan (ms)       Wall time          Total reader sys
                      Before     After       Before     After
                     -------   -------      -------   -------
cpu.stat               78.60      4.08      1256.84     63.72
io.stat                77.32      4.11      1236.53     64.41
memory.stat           110.12      3.58      1762.00     49.59

Wall time and total reader sys fell by 95% to 97% across the three
files. To measure throughput, each reader then cycled through its
files for three seconds.

Total reads/s
Readers                      1         2         4         8        16
                     --------- --------- --------- --------- ---------
cpu.stat     Before     31,363    14,643    11,594    12,421    12,808
             After      61,889    83,766   156,044   262,459   382,106
io.stat      Before     44,887    17,238    11,262    12,370    13,161
             After     227,118   406,518   780,794 1,412,971 3,115,644
memory.stat  Before    155,307   288,478   574,565 1,149,588 2,239,371
             After     178,357   358,159   734,962 1,526,977 3,082,869

With 16 readers, cpu.stat throughput went from 0.41 to 6.17 times
the single-reader rate. Skipping CPUs with no pending work, as Alexei
suggested [2], increased single-reader throughput by 87% with
patches 1 and 2 alone.

Chuyi Zhou (5):
  cgroup/rstat: Factor out __css_rstat_flush()
  cgroup/rstat: Skip CPUs with no pending updates in css_rstat_flush()
  cgroup/rstat: Make the flush list per-CPU
  cgroup/rstat: Use per-CPU locks to build flush lists
  cgroup/rstat: Stagger concurrent scans of per-CPU backlogs

 include/linux/cgroup-defs.h |  29 ++++---
 kernel/cgroup/rstat.c       | 169 ++++++++++++++++++++++++++----------
 2 files changed, 138 insertions(+), 60 deletions(-)

base-commit: 9fabb76e333cde72b4b6de9ec15369399e1e3b1f
