Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044686;
	b=D3wGJVjAqGhP2YIj0KmKNlKuMOIZAGfiWfZBkG7yIZzmzm5E61yZ6R48kxqKyPmYXTk7
	 J82ACwCaVCMRIr9fUr6SwAHyurCeDiiwqHQBCvZlKqoHV2J1ty5MaoYsUNpKYanX+LvU9
	 9FTs1Mtne85YL+hD01WbtYxXm/x6C2O+t4RXNAE28oMbjmPryJm0xg3VeMzp6ZSlPrFuQ
	 AmUPOdbzduiqV+0Etk5PKEPvl3TlO6gqx0LU/4dlxT1b8+u3GNrmPKzZDJ3ig8zaa3Z0Z
	 kNGirz8tLUfsfVW6Q6V6s5disxWRovz//uQvXJb042MDqPVy4npvxzcCYhZ6ENDfW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044686;
	h=DMARC-Filter:DKIM-Signature:Cc:From:In-Reply-To:
	 Content-Transfer-Encoding:References:Date:Mime-Version:
	 X-Lms-Return-Path:Message-Id:Content-Type:To:Subject:X-Mailer:
	 X-Original-From;
	bh=rpRgC4DrR/XZ8FfwhE3+PwowP5RYeLfG1LSEYkIWSQM=;
	b=NzwfG/bP39y2BFEInmXFffh2gutu0iK2A7ufRhhPgLJXaLaR0lsJrjDRZS6GmCXoxnXs
	 6LhhQVEtbnt5dmseMX7MAD0u6O5qZMVajJtTDs92hSAz9Rlw8Pla3oCWcfWHiJPLm4k7W
	 8pHov3P6FruTHxVfGW3GsF3Ak6gbW7mrjzRJLosz80VnNA8LkIBNnXfzqhwSHvFZu1nQd
	 0bD0V/WauEY269iOxJmiK0YNxPo9bkCG+66+mSnTYjsZjjl0Twmk5F+lDaeS1jxN/66iB
	 lGupZHPTVTYTE+ZloQgB6amMsYKmvaA2O5UxKf5EqNCUNyABXcf41IRvDY2+2xDZgqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=QC0QteV0;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333EB606A31F
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 16:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=QC0QteV0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798044681; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=rpRgC4DrR/XZ8FfwhE3+PwowP5RYeLfG1LSEYkIWSQM=;
 b=QC0QteV0Z968ayHwOIXvdjAOGu/I1qln/xzbUDOMorytlXUeVbXAiEkvwjl91jIEM6rwKs
 StBVrkSkl/MvSmtwsI5OLg8Kdvw79Tt7W9q0LW5ZPof+UztvFW+vcw+5vNXasnraeL/89j
 EkyDvnsspZJVPJtyCAfUsESBKdK9Y4o6vCO/GFdB3UlhbfLjBc0XL7jW0BMIpPsD7PNvEc
 Dz7/zDqeODKh6QaI3XyKmoI+j1MaAK01nRUWHCglkR2sZcSBG8TTiAm2JkKYllzWe/f+hE
 IeevzPXm4kDQdblP+UDI9oOYjaO+wgNrzt21BCnm97ZvlyZjQBOHBha93iBjog==
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
In-Reply-To: <20261223165031.435143-1-zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <20261223165031.435143-1-zhouchuyi@bytedance.com>
Date: Thu, 24 Dec 2026 00:50:27 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2bfc08+2fd28a+vger.kernel.org+zhouchuyi@bytedance.com>
Message-Id: <20261223165031.435143-2-zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Subject: [PATCH v3 1/5] cgroup/rstat: Factor out __css_rstat_flush()
X-Mailer: git-send-email 2.20.1
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>

BPF programs can call css_rstat_flush() on a css that does not use
rstat. The kfunc must check css_uses_rstat() before accessing the
per-CPU state.

css_rstat_exit() already checks that the css uses rstat and that its
per-CPU state has been allocated. Calling the kfunc from the exit path
repeats the first check.

Move the flush loop into __css_rstat_flush() and call it from both
paths after validation.

No functional change.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/rstat.c | 49 ++++++++++++++++++++++++-------------------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 54beddc6898e..c5cd4bfc077e 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -391,31 +391,11 @@ static inline void __css_rstat_unlock(struct cgroup_subsys_state *css,
 	spin_unlock_irq(lock);
 }
 
-/**
- * css_rstat_flush - flush stats in @css's rstat subtree
- * @css: target cgroup subsystem state
- *
- * Collect all per-cpu stats in @css's subtree into the global counters
- * and propagate them upwards. After this function returns, all rstat
- * nodes in the subtree have up-to-date ->stat.
- *
- * This also gets all rstat nodes in the subtree including @css off the
- * ->updated_children lists.
- *
- * This function may block.
- */
-__bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
+static void __css_rstat_flush(struct cgroup_subsys_state *css)
 {
 	int cpu;
 	bool is_self = css_is_self(css);
 
-	/*
-	 * Since bpf programs can call this function, prevent access to
-	 * uninitialized rstat pointers.
-	 */
-	if (!css_uses_rstat(css))
-		return;
-
 	might_sleep();
 	for_each_possible_cpu(cpu) {
 		struct cgroup_subsys_state *pos;
@@ -437,6 +417,31 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 	}
 }
 
+/**
+ * css_rstat_flush - flush stats in @css's rstat subtree
+ * @css: target cgroup subsystem state
+ *
+ * Collect all per-cpu stats in @css's subtree into the global counters
+ * and propagate them upwards. After this function returns, all rstat
+ * nodes in the subtree have up-to-date ->stat.
+ *
+ * This also gets all rstat nodes in the subtree including @css off the
+ * ->updated_children lists.
+ *
+ * This function may block.
+ */
+__bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
+{
+	/*
+	 * Since bpf programs can call this function, prevent access to
+	 * uninitialized rstat pointers.
+	 */
+	if (!css_uses_rstat(css))
+		return;
+
+	__css_rstat_flush(css);
+}
+
 int css_rstat_init(struct cgroup_subsys_state *css)
 {
 	struct cgroup *cgrp = css->cgroup;
@@ -492,7 +497,7 @@ void css_rstat_exit(struct cgroup_subsys_state *css)
 	if (!css->rstat_cpu)
 		return;
 
-	css_rstat_flush(css);
+	__css_rstat_flush(css);
 
 	/* sanity check */
 	for_each_possible_cpu(cpu) {
