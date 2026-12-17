Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490545;
	b=HOqt2KDi/kk5AS4uNe1csOAf0i79qqVkgd/J2SYEu9873RY7HpCApE42Pv/QhieGS+rP
	 jGgbMrMRN5FRLdbS4gxKoFTxGOC/3sYL3Buc1L+zptmtIVqK7yMzF8d/POIrnLo42iWE5
	 CMKqXbNfpID7yvKpciSpR8ruu50ey8ZnSnAqX6esY59hUOkfy4+5e/wYxiFdU6Z3AzQAb
	 JCzIFBHzW70g9ld2poQVUXU+myUr/BhN9J1IV+CaH3daxX0S4okAxMXILxWMBQc6OdAmx
	 dzCWN2hFfkQALEW82n2MIYvG1/wAIR/tCAWi7anSFKSLbO3TnKK55w0j5bkHub2nS5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490545;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5TtU1+SkTibTMfqsIhxp3pGAr/dR5NTb7qoA5n+Oc8w=;
	b=M7yifmxpw3tZ6uYGeYOUpOVEUJaPJ8ny1r/vjAGt3TgmgaVJZM7IUespTb7/YSMfDhea
	 WLxHxOACAsvXpkTSVXmLunIWAo5Xoyg1QAEeO9gKA+b4CoUG/A7aAEvrDiwr6vA+e8T2f
	 cQdf8lzxIA22rWMhz/tPASRy0XdEzQhvv9/477n2pycjqEFnVsyaR0GILWSRDFRtFzG7a
	 ULNeOeLuIMLv9uax5jCBOitnG8vHUuzyf+lzciLKyypFRNU5iNvRHnY40tQWnVRMrbTp0
	 gXsDFJAEm61mOFi9eLFKlb/ITv/J1Q1Yf6OD9bcV0E1vnmt6htIog6Dp4Ly7aZtZ3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E0sNh1jT;
	arc=none smtp.remote-ip=95.215.58.82
Received: from mta1.migadu.com (out-82.mta1.migadu.com [95.215.58.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D6F606A329
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 06:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D6F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E0sNh1jT
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ctz42hnGj/6ns1XGwxosrhNFrqhQjC8t3+RbkUkwgMI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797490542; v=1; x=1798095342;
 b=E0sNh1jToWIJocgaSQ6yy8D6k3eEGNmaJAsOKOSfzoyBYoZuSE3kRAit6pu4savnDH8IucRd
 oQYQSEz//qWG2znBHWUmwO31WxnMxHG9ouVzBgegedxqWX5lx3LLXGzAIJJNhiaiXFnUP3cMso9
 F0yHKcLhN7bJ5W1/xkpUze1o=
X-Envelope-To: cgroups@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id d6faf72afebb7d8d;
	Thu, 17 Dec 2026 06:55:41 +0000
X-Mizu-Trace-ID: d6faf72afebb7d8d
X-Migadu-Flow: FLOW_OUT
From: Hui Zhu <hui.zhu@linux.dev>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	JP Kobryn <jp.kobryn@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>,
	davem@davemloft.net,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	KP Singh <kpsingh@kernel.org>,
	Tao Chen <chen.dylane@linux.dev>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Leon Hwang <leon.hwang@linux.dev>,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Tobias Klauser <tklauser@distanz.ch>,
	Eyal Birger <eyal.birger@gmail.com>,
	Rong Tao <rongtao@cestc.cn>,
	Hao Luo <haoluo@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Jeff Xu <jeffxu@chromium.org>,
	mkoutny@suse.com,
	Jan Hendrik Farr <kernel@jfarr.cc>,
	Christian Brauner <brauner@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Brian Gerst <brgerst@gmail.com>,
	Masahiro Yamada <masahiroy@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Paul Chaignon <paul.chaignon@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
Subject: [RFC PATCH bpf-next v3 0/6] memcg_ext: dynamic memory.low protection requests
Date: Thu, 17 Dec 2026 14:55:11 +0800
Message-ID: <cover.1797488932.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Hui Zhu <zhuhui@kylinos.cn>

This is v3 of the RFC "memcg_ext: dynamic memory.low and memory.min
protection" [1].  It lets a BPF policy request memory.low protection and
be arbitrated like a write to memory.low, instead of deciding whether
reclaim skips the cgroup.  The design is unchanged from v2 [2]; v3
rebases onto current for-next, cleans up the commit messages and updates
the measurement.  For review convenience it bundles Shakeel Butt's
bpf_memcg_ops base [3] (patches 1-3) with the protection work.

The RFC let a policy skip reclaim for a cgroup whose usage was above what
its parent affords, bypassing the cap effective_protection() applies to
keep delegation safe.  The fix, from v2 and kept here, collects the
request before the effective value is derived and claims
max(memory.low, request), capped by the parent's effective protection and
shared among siblings by the same code as a declared value.  A request
moves protection within the parent's budget but cannot lift the subtree
above it.  memcontrol.h is untouched.  The callback now runs for every
memcg on every pass; with nothing attached a call is a page counter read,
a static key check and a comparison - measured at ~59k calls per 30s
window, 58ns each, 0.01% of one core.

The review asked why userspace cannot just write memory.low - the same
question Michal asked on the v7 thread [4].  The conclusion, substantiated
by the data below: deciding at the collection point protects the victim
far better than a userspace agent writing memory.low - even one polled as
fast as 1ms - and at a small fraction of its CPU.  Userspace can write
memory.low, but only between reclaim passes: direct reclaim examines
memcgs one at a time, and in a burst the working set is stolen within a
pass, before an agent can be woken, read, decide and write.  The in-hook
policy decides inside that pass and closes the window.

Here is how it was tested.  Three arms run the same policy on the same
evidence - the fall rate of the victim's memory.current, which reclaim
uncharges synchronously - and differ only in where the decision runs: U, a
userspace agent on a 5ms timer; B1, a bpf_wq callback on a 5ms timer whose
verdict the hook executes, the control for "the action runs in the kernel";
B2, the hook deciding from ctx->usage on every protection pass, the only
arm that claims something userspace cannot do.  The workload places a
victim A (32M file re-read on a 500ms pace, hooks attached), a filler B
(112M of file cache rewritten continuously) and a one-shot 64M anon burst
C under T (memory.max=160M, memory.low=64M, swap off); the metric is A's
pgsteal over a 30s window.  On QEMU 8 GiB, no swap, psi=1, kernel
7.4.0-rc4, 15 rounds in rotating order with a per-round sanity gate and
cache dropped between runs:

  pages stolen from A, median [IQR]
    B2 in-hook     1108 [897-1346]
    U  user        6297 [5690-7168]
    B1 bpf-poll    5153 [4590-5588]

B2 is 5.7x below U and 4.7x below B1 (Mann-Whitney p < 1e-5), with
complete separation: B2's worst round (1478) beat both other arms' best
(3564 / 3622) in all 15 rounds.  B2's whole in-hook cost is 0.01% of one
core, 2.6% of the userspace agent's CPU.  B1 polls in the kernel and is
still 4.7x worse than B2 - what matters is deciding at the collection
point, not merely running in the kernel.  Sweeping U's polling interval
(1/5/20/100ms) maps its latency/CPU frontier: even at 1ms U leaks 2384
pages at 386ms of agent CPU, which B2 beats (1108) at 1/113 of that CPU.
A PSI-poll trigger never fired: the victim stalls ~0.5ms/s, far below the
trigger, while the filler stalls 30-46ms/s, so PSI-on-the-victim cannot see
the theft.  The full method, protocol and raw rows are in the repository
[5]; this run's CSV and per-run logs are at [6].

memory.low is soft protection: reclaim can still override it when the
parent's max cannot be satisfied from unprotected supply (this run had no
such override storms).  memory.min, the hard guarantee, is out of scope.

Patches 1-3 are Shakeel Butt's base [3], included so the series stands
alone.  Patch 4 adds a prog_tests harness for the lock-holder sample.
Patch 5 is the core change: page_counter grows low_req, the claim becomes
max(low, low_req), and the callback moves to
mem_cgroup_calculate_protection() so the request is collected before elow
and recomputed every pass, with no cleanup on detach.  Patch 6 adds a
selftest checking one request against three parent memory.low budgets
(0/2M/16M): the effective value stays 0, is capped, or is granted in full
with reclaim skipping the victim.

[1] https://lore.kernel.org/all/cover.1793086858.git.zhuhui@kylinos.cn/
[2] https://lore.kernel.org/all/cover.1794393349.git.zhuhui@kylinos.cn/
[3] https://lore.kernel.org/all/20260921192559.2619635-1-shakeel.butt@linux.dev/
[4] https://lore.kernel.org/all/cover.1779760876.git.zhuhui@kylinos.cn/
[5] https://github.com/teawater/memcg-async-reclaim/tree/memcg_ext_20261109
[6] https://github.com/teawater/memcg-async-reclaim/tree/memcg_ext_20261109/log/run-20261216-064618

Hui Zhu (3):
  selftests/bpf: add a prog_tests runner for memcg_ops_lockholder
  memcg_ext: arbitrate low protection requests like memory.low
  selftests/bpf: Add bpf_memcg_ops protection test

Shakeel Butt (3):
  memcg_ext: add cgroup-attached bpf_memcg_ops
  memcg_ext: allow BPF to defer memory.high enforcement
  selftests/bpf: add a cgroupfs lock-holder bpf_memcg_ops sample

 MAINTAINERS                                   |   1 +
 include/linux/bpf-cgroup-defs.h               |  21 +-
 include/linux/bpf-cgroup.h                    |   5 +-
 include/linux/bpf.h                           |   2 +-
 include/linux/bpf_memcontrol.h                | 157 +++++++++
 include/linux/cgroup.h                        |   7 +
 include/linux/page_counter.h                  |   8 +
 include/linux/sched.h                         |   4 +
 mm/bpf_memcontrol.c                           | 271 ++++++++++++++-
 mm/memcontrol.c                               |  61 +++-
 mm/page_counter.c                             |  51 ++-
 .../bpf/prog_tests/memcg_ops_lockholder.c     | 309 ++++++++++++++++++
 .../bpf/prog_tests/memcg_ops_protection.c     | 297 +++++++++++++++++
 .../bpf/progs/memcg_ops_lockholder.c          | 222 +++++++++++++
 .../bpf/progs/memcg_ops_protection.c          |  82 +++++
 15 files changed, 1482 insertions(+), 16 deletions(-)
 create mode 100644 include/linux/bpf_memcontrol.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/memcg_ops_lockholder.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/memcg_ops_protection.c
 create mode 100644 tools/testing/selftests/bpf/progs/memcg_ops_lockholder.c
 create mode 100644 tools/testing/selftests/bpf/progs/memcg_ops_protection.c

-- 
2.43.0

