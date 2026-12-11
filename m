Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970171;
	b=bOatZZ/XVmSyb007pbBlXPBAWNyggo3uOoBEIZW0IPONi9sDtl119yNVdl135Feo2LqQ
	 D4g237eG11YG9VE5Ou4g8eagolNBWotRfi0dIPn+hY7U6vx1Dv9bCMhLl8oi3ovNu8jJ1
	 sP+da7dOZK5VFtEGxDqn4ZpNTjhzNJ4KdB/dIWDkcNliMyM2xl8/x53NJAyABFCcrMP8/
	 QixhtbsThCBrOT/exk+xapa2ot786M6WHI4onj4A1OC1mSUQ2YZK1JXb5ynanM3GAamBP
	 0xDPlX+nv3iVDR3ITxOQ67BcFSqZyh29By3g9c+rT+HetNsBgrHetPU+70qY4bufghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970171;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9D8IZWLeEQqZjwk8kp4DBn+OkD7CPzx/RZHJyhMt5b4=;
	b=w4v4uS6JFdG8yUovirHR53UMCcyde2maGtVXI7P3llZcgjam38bqtuy/BA41HP7Rb/wK
	 iJ9FytCJcFir0sVi4rcVTrCd+BT9/aAKgmq6wWABBOWBJNuOI/kWwKJZxd+1GlDlbQVTW
	 sydYjhgHOQ2f+8t0NuxtKOmAJSJEkkhjqGi9yS8U1PedLmV7mvo0Eu41RF6p8ZsiHh9iy
	 pmZfmDcFaYNPqjE/Gf/W6pTTFu0xmu8lboiUNqYwD8BZwK7dUchhvOjYB6HJsFRhc5stH
	 WRTWZQ0o/5O4bj5U6GPr7Pp/AHCSVpLJTJr7SJPOih/zkhXuHYjYT5b6yDMb62ZnAmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=De2W+kQN;
	arc=none smtp.remote-ip=91.218.175.204
Received: from mta0.migadu.com (out-204.mta0.migadu.com [91.218.175.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E870E606A6B1
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 06:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E870E606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=De2W+kQN
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rYSHaL1lHBPfJJ4QGOzVR/zRjiGQ7DGlexDN0gFbJBo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796970166; v=1; x=1797574966;
 b=De2W+kQNocgO/vll8UfSVxkMn1gubwR3YS21WR1CADbXjjYOOOyG/AVZ9vV0mn8pnIcHm4zw
 GoBPh2lJpJr4+rqYcRGRNdwuJlMyCF4NH8hmG03hu20iSiyKC/qDXl5hCPeAsTUYgYBdiOwmSk3
 7+n//DdaySvXYiqDAI7hZnYk=
X-Envelope-To: cgroups@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id fc07816600542968;
	Fri, 11 Dec 2026 06:22:46 +0000
X-Mizu-Trace-ID: fc07816600542968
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
	Harry Yoo <harry@kernel.org>
Subject: [PATCH] mm: memcg: document the stat-update vs reparenting RCU contract
Date: Fri, 11 Dec 2026 14:22:23 +0800
Message-ID: <20261211062223.515838-1-hui.zhu@linux.dev>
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

The rcu_read_lock() in get_non_dying_memcg_start() must cover both the
CSS_DYING check and the stat update, not just the walk up to a
non-dying ancestor.  This is subtle and was broken once by commit
7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying"),
which lost stat updates racing with memcg removal on preemptible
kernels.  That commit has since been reverted, and the revert has been
queued by Andrew Morton.

Document the contract on both sides: the updater
(get_non_dying_memcg_start()) and the reparenting
(reparent_state_local()), so it does not get broken again by mistake.

No functional change.

Suggested-by: Harry Yoo <harry@kernel.org>
Link: https://lore.kernel.org/linux-mm/axsZJTp9BJ0sccsi@minisforum/
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 6c5c7ef3f3d2..e5f8a07a7967 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -257,6 +257,10 @@ static void reparent_v2_lruvec_state_local(struct mem_cgroup *memcg, struct mem_
 static inline void reparent_state_local(struct mem_cgroup *memcg, struct mem_cgroup *parent)
 {
 	/*
+	 * Updaters which did not see CSS_DYING have landed their updates
+	 * before the css kill path reaches here (see
+	 * get_non_dying_memcg_start()).
+	 *
 	 * Reparent stats exposed non-hierarchically. Flush @memcg's stats first
 	 * to read its stats accurately , and conservatively flush @parent's
 	 * stats after reparenting to avoid hiding a potentially large stat
@@ -886,6 +890,13 @@ static long memcg_state_val_in_pages(int idx, long val)
  * Used in mod_memcg_state() and mod_memcg_lruvec_state() to avoid race
  * with reparenting of non-hierarchical state_locals.  Offlining a
  * memcg is rare, so do the redirection for all cgroup hierarchies.
+ *
+ * The RCU read lock must cover both the CSS_DYING check and the stat
+ * update, not just the ancestor walk: the css kill path waits for an
+ * RCU grace period after setting CSS_DYING before reparenting the
+ * local stats.  Without the lock, preemption between the check and
+ * the update lets reparenting run first, and the update is lost in
+ * the dying memcg.
  */
 static inline struct mem_cgroup *
 get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
-- 
2.43.0

