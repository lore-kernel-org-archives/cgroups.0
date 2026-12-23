Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044727;
	b=0ElezoqLVNLebJousETUJfWxJAGScNcS9vzU3TKkRnzEluwHfzJeIs3VfeRdOxGmJjy7
	 ClZS+5CyEFY3kTVEAmxx5L5FmJEjHji/SgpqkHUbZkYbEkuIXkk0WIXh8FBfXhqY8itdm
	 nP7clmm7JjxWf2EUsehV/Fd2AZlXqr5PKtlAYSOSsxXpunoJoosa9r1IDlu89x26JKVZv
	 o7o3w2f9ofnWkkh7FdvTaOFhNwzPcbGtFkPqlM6tiTPgSHx/LlCKDQ4ENE0cQBTZCy0dM
	 +olIN5mS03Y2mv5KBhNisbCRBRRUgX92LydQZZ7+rZYlCjAoSfxkkvMZmAhEJianGBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044727;
	h=DMARC-Filter:DKIM-Signature:Date:Mime-Version:X-Original-From:
	 References:X-Lms-Return-Path:From:Subject:In-Reply-To:
	 Content-Transfer-Encoding:To:Cc:Message-Id:X-Mailer:Content-Type;
	bh=1/0LbASPSrVY7GbWCMiCZv3y3HGNJqTxHwO25fvNhYI=;
	b=r8r3CBvl/k+nYj5lD3nUeHYKz/qJKz+/nlIKMrwQ0uJlrFjHbXbIER77CZmg6vUo9i3p
	 1agbDVaZZfJde6jeL6XhETzmyu9CJRYunQLdrCWfj/SwwHUVd0vTCk2arzU3Fa5b+lMuF
	 m5pNSbVqGBWpUhwWJKfPy2Afswsa6ZBHdFO2bf/FtofHRpN653iIwej6RpKD6cZMc9wuv
	 ZZb2GTIFSwnh5OaHT1WzpezmVaeZ93XTAoIgx6jBZX9fTFeJPnhJLwrbopb/LVdFOMWKl
	 afVAv+dBbXDZzHHpRQAuRJcZsfdArOHKQHjf5GdQwXlbWVnapkHPFybn4PyHbzdJjaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=p9FdWSjC;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D2D606A334
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 16:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=p9FdWSjC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798044722; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=1/0LbASPSrVY7GbWCMiCZv3y3HGNJqTxHwO25fvNhYI=;
 b=p9FdWSjCkjDt39wBCSZJs+3WHM4q6h5YuNvbZig/IMi+NIPYT5g6u+3HnZTo9mVjE30+en
 e5wek3lPBCxkaXo3sLRuhUA7xujENvRpQfYRuN5hed/30jtN+m5VSwzCbd1i0kRECy88C2
 UyQf8IR0LjsrjvFKZr56H1R6KAfcJQT1GQK0A3RpeuxKau6wwXHNxlaRdNHtow3ovqDf9t
 8RNND7x5JuBRjZ1G0Smp6qZRCjk8opoK9sf2rLpb5lKdu7iosrwb7SGFxZAOJd4F2X1lIK
 khAERoNETlZw42yAdRvltxnCkv8f4ixesCAZQTInmSAtW/B4B2DBExxcbEnrsA==
Date: Thu, 24 Dec 2026 00:50:31 +0800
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
References: <20261223165031.435143-1-zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b2bfc30+4ccf6a+vger.kernel.org+zhouchuyi@bytedance.com>
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: [PATCH v3 5/5] cgroup/rstat: Stagger concurrent scans of per-CPU backlogs
In-Reply-To: <20261223165031.435143-1-zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
Message-Id: <20261223165031.435143-6-zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8

All cgroups in a subsystem share a backlog per CPU. css_rstat_flush()
starts every scan at the lowest-numbered possible CPU.

Concurrent flushers visit CPUs in the same order and can queue
on the same backlog locks. Even readers of unrelated cgroups
can contend on these locks when the sequence check detects
a flush in progress.

Start at the current CPU and wrap around to spread concurrent flushers
across the per-CPU locks.

On a two-socket Xeon 8582C system with 240 logical CPUs, each of 1024
cgroups had two worker threads. Each worker ran for about 500 us every
20 ms and could run on any CPU. Sixteen readers pinned to separate CPUs
each scanned 64 cpu.stat files once a second, with synchronized starts.

Each run measured median wall time and average system CPU time (sys)
per scan, with sys summed over all readers. The table shows the
median of six runs for each traversal order.

    Time per scan (ms)     Before     After
    Wall time               4.468     4.083
    Total reader sys       69.281    63.861

With 16 readers, wall time per scan dropped by about 9% and total
reader system CPU time by about 8%.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/rstat.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 1d94c5bdcc36..b0d41daad0be 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -434,10 +434,13 @@ static void css_rstat_flush_list(struct cgroup_subsys_state *head, int cpu)
 
 static void __css_rstat_flush(struct cgroup_subsys_state *css, bool force_lock)
 {
-	int cpu;
+	int cpu, start;
 
 	might_sleep();
-	for_each_possible_cpu(cpu) {
+
+	/* Stagger scans to reduce contention on per-CPU backlog locks. */
+	start = raw_smp_processor_id();
+	for_each_possible_cpu_wrap(cpu, start) {
 		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
 		struct cgroup_subsys_state *head;
