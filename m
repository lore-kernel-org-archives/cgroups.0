Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891967;
	b=RuBoXy9mW+Mqs4udxx5729yjCFfMCDiF24fPFyCNJgcjFSLYmgwr2z/cn3pUsTD5gpnI
	 yFqGWQqE64jpmwQGOjpuLl8ckTWJtxnkZIZ1XoJBVWdPFERWe+XlOzCkbTimRPKr3mNt6
	 6taM+nMaDNbDHljiuEuQmkCM8BRrsgei3y4CV+asMQAoidrHyCqA//VgRe7MFyrM1ZVGA
	 TqxOwDSC5UXYwb5gF6pcO/ct/862Vxl+c2a1h3DIlxZ5BLQjB3x4pdgx4YJyyjkt22rsh
	 ixwvSsA51zW2I/SnVUVTcExXJJ3/2IQEEJWDA+8M8ziHkdGpMyjFMam63jS1pksknRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891967;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mabQUIfuMN/XuX0lNuPop/11ZHs8vRchHCFv2yvcBpw=;
	b=nzt2IWuD7G17Wg4FvarC9erIZc0fUy4nPsX0R1ph7xGPkPuFEnnDx/wlG5bu2ErV8izU
	 7f7cLriY7oJgb2wePPlCp5GjV0JenhuPenkHyTDjPax1dnpkqoN8IYiVM4hs2S3NJQGAU
	 zJQGRAkokLgNZYL8OEQOdycx3bmOjcfPdPqRx0rOZRptKd7t0EVGF3zqdIEkuOaX8cQ6K
	 bdWNCiQ6JdWEJR285K7CawHWrHP4dnPRM78NsIA+ljrbxxmElJtHRcek7O1jCDg3tcP6O
	 WtIC5UiTJmpjPqC2FAYgIX3llNJ28XRNzhhGtrO4O9h0ouzqJ1s46FQh2HYUzAGyv4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W7zvwHpI;
	arc=none smtp.remote-ip=95.215.58.73
Received: from mta1.migadu.com (out-73.mta1.migadu.com [95.215.58.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AD7606A31A
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 08:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W7zvwHpI
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+fxOuZqK35LXwmuTD9RZLmYeyM6f5GeSQLE4lwN1IS0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796891964; v=1; x=1797496764;
 b=W7zvwHpI6hZ+Rj35/SO8i7ljcjrdvZMUAGW0SoKDO4sGDRbB1sCRLBHFV15Ne65qwHWjarir
 1SJ3ssDqHH8wv+qbvzy2E6zj5PJVLmcLZsKgzEpf9gXS3ptT+iRXEhpQHK4dvkdNoDQYXE9FKPN
 tvMf6Ft+IxYhhGWMcZ88mB4c=
X-Envelope-To: cgroups@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 2bf812f6b815b4f8;
	Thu, 10 Dec 2026 08:39:24 +0000
X-Mizu-Trace-ID: 2bf812f6b815b4f8
X-Migadu-Flow: FLOW_OUT
From: Hui Zhu <hui.zhu@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
Date: Thu, 10 Dec 2026 16:38:55 +0800
Message-ID: <20261210083855.482119-1-hui.zhu@linux.dev>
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

This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.

The dying-memcg stat redirection relies on a synchronization
contract: an updater that observes !CSS_DYING must land its
per-cpu increment before reparent_state_local() moves the local
stats to the parent.  The original code held rcu_read_lock()
across the check and the update, and the css kill path keeps at
least two RCU grace periods between setting CSS_DYING and
reparenting (percpu_ref_kill_and_confirm() + queue_rcu_work()),
which drains any in-flight updater.

The reverted commit dropped the RCU lock from the fast path and
only disabled preemption later, at get_cpu() inside
__mod_memcg_state().  On PREEMPT_RCU the updater can be preempted
between the CSS_DYING check and the update; the context switch
reports a quiescent state, the grace period completes, and
reparenting runs before the increment lands.  The delta is then
stranded in the dying child and lost permanently.  This affects
local stats only (cgroup v1 memory.stat, lruvec state_local/
shadow), typically via workingset_refault(); v2 hierarchical
stats uploaded through the rstat tree are unaffected.
CONFIG_PREEMPT_NONE/VOLUNTARY are unaffected as there is no
schedule point in the window.

An alternative fix was attempted: move get_cpu()/put_cpu() into
the helper and preempt_disable() before the CSS_DYING check, so
no quiescent state can be reported between check and update.
This closes the race but regresses the fast path.

Testing was done in QEMU (x86_64, 10 vCPU, 8G, KVM) with
PREEMPT_DYNAMIC + PREEMPT_RCU, CONFIG_MEMCG_V1=y, classic LRU
(lru_gen=0) and preempt=full.  Correctness used a deterministic
A/B race test: a debug patch widens the check->update window of
workingset_refault() updates and counts increments that land
after reparenting (debugfs "stranded").  The optimized kernel
stranded 50/50 rounds (positive control); the preempt_disable
fix stranded 0/50, confirming it fixes the race.  Performance
used an anon churn benchmark (madvise(MADV_DONTNEED) + refault
loop in a memcg, pages/s median of 7 runs), with an A/B/A boot
order to cancel drift.  The fix measured ~1.2% slower than the
optimized kernel and ~0.5% slower than this revert (1172714 vs
1178173 pages/s).

The unconditional rcu_read_lock() restored here is only a
nesting count under PREEMPT_RCU, so reverting fixes the race at
lower cost than the preempt_disable fix and avoids its
overhead.  Revert the optimization.

Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
Cc: stable@vger.kernel.org
Reported-by: Muchun Song <muchun.song@linux.dev>
Link: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 5b607a0269d9..6c5c7ef3f3d2 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -890,17 +890,6 @@ static long memcg_state_val_in_pages(int idx, long val)
 static inline struct mem_cgroup *
 get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 {
-	/*
-	 * Fast path: the caller holds a reference to @memcg, so reading
-	 * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
-	 * is only needed to walk up to a non-dying ancestor, which
-	 * happens only while a memcg is actually being offlined.
-	 */
-	if (!memcg_is_dying(memcg)) {
-		*rcu_locked = false;
-		return memcg;
-	}
-
 	rcu_read_lock();
 	*rcu_locked = true;
 
@@ -912,9 +901,6 @@ get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 
 static inline void get_non_dying_memcg_end(bool rcu_locked)
 {
-	if (!rcu_locked)
-		return;
-
 	rcu_read_unlock();
 }
 
-- 
2.43.0

