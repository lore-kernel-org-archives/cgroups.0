Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434145;
	b=LVI/TxZpoIX66q5LNcAgZjIkag/D6IwRC3u5PJhg1MJPXcbJjzuFy93Ql1zVlKFs/j3O
	 9VnXHMB77HfsCenDNekTCpMSKp41qRznjHK5SxsV01LL278KlJukeJS69HdMoWTKcpGPZ
	 lAgZnQos67BP9++HiqDJyNjTfm/DTUjwvb6LaHWvEeI8HS8bnALR731fTX+NGEveW+MnT
	 WASmLWBvzRxSTmtxGc6/GqRSec0zJAewns9MKmvJMEEZx41d7u1zlILjsOwfy4omqQWVU
	 nmj6BrVrkNyTyzJOPgr3vDviK+bIc5vndXgc0h2z6V3D1wLggy9XJ3eZi8IFDmxZMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434145;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:From:Subject:Message-Id:
	 Content-Transfer-Encoding:Content-Type:Cc:Mime-Version:
	 X-Original-From:To:Date:X-Lms-Return-Path;
	bh=LQ38LtwVJkSnJPG8qv6N/SjYL8VzNOTzYW1jCrLhK68=;
	b=3LI6RKjMf/d7vWdVBBihJwKjMz/tSJP1w+iq66KZq/AGQlBgxghGN9k3BX+QzA4B8fhL
	 hqY18FOztqw01FIYDRXRjzlxXI7OMf63J3P5njonIznqt7hCySU4RTm/5oLJeYOMeSOyX
	 0HGyBNQqC4+9PM7WjJFZjeDurY1mjSOgsridyiq8B/x2O2leET4upYxgRYGDdM1IYarqH
	 6V7QPkBH1lBewJJIbpNlDSmU8Wjqrmfi4xDUUMET9rJ6esUUezbSFyOb/xaFaTxi5WBsM
	 fk074xqXJi/IQaCI/pU7LiFHoYEacXC5PQLr4QdaLmkopnx93ATdLzUUHCQIR6BN18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=E7KoTyfp;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C58C606A31D
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 15:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C58C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=E7KoTyfp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797434139; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=LQ38LtwVJkSnJPG8qv6N/SjYL8VzNOTzYW1jCrLhK68=;
 b=E7KoTyfpOPOgrBWeC5evhliTJ/DVV7yU/p6gIKziAjXHggCLH+ksXWNKhdEn8GSyMU8UXt
 ppvsuGr0UWRk4lu4I7esiGOFEmnVr1XdRbc0a62DK0FIdYRvsBf4VYZAJcOGOnrH2s/5aa
 TRFPKcOKn3ieapzbzwI4xLEPAHSzvaFRgwgtKBIu65taKyElrMQicnbdDf02nI1Hws154G
 nnk6Vvn6F8x0HdpWa3KzrLzfovxrLgthuhs/ycPgyjCROjqItJFhct7OahfcD5Si1x3Z/l
 wtYOgSePZy/p0Qb71m4qbbx14TUdxrx262t3vQRemjUBVx9hAjDeAmgFAjVn/w==
X-Mailer: git-send-email 2.20.1
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [RFC PATCH 0/6] cgroup/rstat: Scale concurrent cpu.stat reads with per-CPU locks
Message-Id: <cover.1797406441.git.zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>, 
	<eddyz87@gmail.com>, <memxor@gmail.com>, <cgroups@vger.kernel.org>, 
	<bpf@vger.kernel.org>, "Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Date: Wed, 16 Dec 2026 23:15:09 +0800
X-Lms-Return-Path: <lba+26b22ab19+0103f9+vger.kernel.org+zhouchuyi@bytedance.com>

This series allows concurrent cpu.stat readers to flush base rstat
updates for different CPUs in parallel.

On hosts running hundreds of containers, several monitoring agents
may collect CPU usage independently [1]. A single agent may also
divide the work among several readers to finish each scan sooner.

Consider an agent that scans 1024 cgroups once a second. It wakes
16 readers together, each responsible for a different set of 64
cpu.stat files. Each file is read only once per second, but up to
16 reads can be in progress at the same time.

Each read of a non-root cpu.stat takes and drops rstat_base_lock for
every possible CPU, including CPUs on which no task in the subtree
has ever run. Only after taking the lock does the reader check for
pending updates to the target subtree on that CPU.

On a system with 240 possible CPUs, the flushes alone take the same
lock 245,760 times per scan. Readers of cgroups with disjoint cpusets
can contend on this lock even when flushing different CPUs. Adding
readers can therefore make the scan take longer.
Under heavy contention, readers can spend much of their time spinning
on rstat_base_lock, driving up system CPU usage.

Per-CPU base rstat locks
------------------------

Each CPU already has its own tree of updated cgroups. The first two
patches make the flush list and the propagation of CPU time per-CPU.
The next two split the lock and stagger the scans.

  1. The same cgroup can appear on several CPUs' flush lists. Building
     one list could overwrite css->rstat_flush_next while another
     reader is following it. Give each CPU its own link for base
     statistics at a cost of one pointer per possible CPU per cgroup.

  2. Flushing siblings on different CPUs can update the same parent
     counter. Drop the shared cgrp->bstat and keep the existing
     per-CPU subtree_bstat counters. Sum the target cgroup's counters
     during the scan. Even a CPU with no pending updates can have
     contributed CPU time before a task migrated or the CPU went
     offline.

     Two readers of the same cgroup could then pass their samples to
     cputime_adjust() out of order. Hold the target's cpu_stat_mutex
     across sampling and adjustment. Propagation does not require
     taking the ancestors' mutexes.

  3. Use a separate base lock for each possible CPU. The CPU whose
     backlog is being drained determines which lock to take. Hold it
     while walking the update tree, building and processing the flush
     list and sampling the subtree total. Controllers retain their
     subsystem locks.

  4. Readers starting together can still queue on the same sequence of
     locks. Start the cpu.stat scan at the reader's current CPU and
     wrap around to visit every possible CPU once.

For example, A and B are children of a non-root cgroup P. A reader of
P/cpu.stat takes one base lock at a time. Each child propagates only
its delta to P on the same CPU. The reader adds P's cumulative totals
to its local sum.

        CPU 0 lock                       CPU 1 lock
     A[0]        B[0]                 A[1]        B[1]
       \          /                     \          /
        v        v                       v        v
     P[0].subtree_bstat               P[1].subtree_bstat
              |                                |
              +----------> local sum <---------+
                               |
                               v
                        cputime_adjust()

Results with patches 1-4
------------------------

I tested on a two-socket system with 240 logical CPUs and 1024 leaf
cgroups. Each cgroup had a quota of two CPUs and could run on four
randomly chosen CPUs. Each of its two threads used about 500 us of
CPU time every 20 ms. No BPF program was attached to bpf_rstat_flush().

In the split case, readers divided the files evenly among themselves.
In the full scan case, each reader scanned all 1024 files in the same
order using its own file descriptors. The table shows aggregate reads
per second, taking the median of three 3-second runs.

    Readers           Split                  Full scan
                 Base    Patches 1-4       Base    Patches 1-4
          1    32,334         29,508     32,334         29,508
          2    14,864         33,730     15,239         33,841
          4    10,108         65,388     10,261         65,968
          8    10,575        127,580     10,839        129,062
         16    11,055        255,734     11,340        258,773

With 16 readers splitting the files, throughput rose to 23.1 times
that of the base kernel. With one reader it fell by 8.7%. A single
reader has to touch a separate lock cache line for each CPU and sum
the per-CPU totals without benefiting from reduced contention.

With collection scheduled once a second, the median time for 16
readers to finish a round fell from 91.8 ms to 4.3 ms when splitting
the files and from 1.49 s to 64.7 ms when each reader scanned them all.

Serializing BPF callbacks
-------------------------

BPF programs can rely on the global lock for updates to shared
counters. For example, the cgroup_hierarchical_stats BPF selftest
uses parent_counter->pending += delta. Two callbacks running under
different CPU locks could lose an update. Patch 3 therefore takes
a global rstat_bpf_lock around each call to bpf_rstat_flush().

Flushing a parent with many active descendants takes this lock once
per updated cgroup per CPU. Readers flushing disjoint subtrees can
contend on it even when the hook is empty.

Checking for attached programs and skipping just the lock would let
a program attach between the check and the call and run unlocked.
The last two patches allow the caller to skip the call as well.

  5. Allow a built-in hook to associate a static key with the lifetime
     of its BPF trampoline. The key can be enabled before attachment
     and remain enabled after detachment.

  6. Skip both rstat_bpf_lock and bpf_rstat_flush() when the key is
     disabled. Otherwise, always call the hook under the lock.

Skipping the call also affects tracing. Neither a kprobe nor the
function tracer creates a BPF trampoline for bpf_rstat_flush().
Without a trampoline, the static key stays disabled, so the kprobe
does not fire and the tracer records no calls to the hook.

[1] https://lists.openwall.net/linux-kernel/2025/06/30/1116

Chuyi Zhou (6):
  cgroup/rstat: Store base flush list links per CPU
  cgroup/rstat: Sum per-CPU subtree totals when reading cpu.stat
  cgroup/rstat: Use per-CPU locks for base rstat flushes
  cgroup/rstat: Stagger CPU scans for concurrent cpu.stat reads
  bpf: Track trampoline lifetime with a static key for built-in hooks
  cgroup/rstat: Skip the BPF flush hook when it has no trampoline

 include/asm-generic/vmlinux.lds.h |   1 +
 include/linux/bpf.h               |  29 +++++
 include/linux/cgroup-defs.h       |  24 +++--
 include/trace/events/cgroup.h     |   2 +-
 kernel/bpf/trampoline.c           |  42 ++++++++
 kernel/cgroup/cgroup.c            |   1 +
 kernel/cgroup/rstat.c             | 171 ++++++++++++++++++++----------
 7 files changed, 201 insertions(+), 69 deletions(-)


base-commit: bdf68bbd018fd8d9ca507a412ab0a20508eace9a
-- 
2.20.1
