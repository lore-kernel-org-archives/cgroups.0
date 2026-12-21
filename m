Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846455;
	b=P9IrdeHTdM9EKS7wr7aKfcaGMvIuE6k3YgvQgJLJ0wMZEmIkysP4y/krcE0R/QVqV4wj
	 gf6WOo5gut64338cRY8474Amz+ioPu6cReBjc1aD/klidOgSAMKQQEqtBHUVoRXCp68FG
	 xMOB5IxfB9mF3FGQE2RsXIH6xyyIEUpaRfuuy7ASMwU+ZZ7pk8TFy7Jw9GeVSAcdgoL6H
	 FfM3WNJw7bVK/jjkaLMzFN7w/O9czgK/ymZvz9DWpuRTqf9p8qUc5lbSmO+0/ZpdRYIYO
	 nw3An0rkE5GXYTZlgAA8QRRXF3Yl83yLA+rI0Pu5hATMeaAeB84o2joTsNicITQQP8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846455;
	h=DMARC-Filter:DKIM-Signature:References:Subject:Message-Id:
	 Content-Transfer-Encoding:In-Reply-To:X-Original-From:To:Cc:
	 X-Lms-Return-Path:X-Mailer:Date:Mime-Version:Content-Type:From;
	bh=OAx3cN9D+n9aflyihbMJPoZhikgh7uxiEbNgpMd/1h0=;
	b=X8YCglPB+JQ44PfQ1aeTokMBUYY4DYVY9nTPXFKFcFHolBqUjKbthDo3nONIGSiF6yzJ
	 8N2qWzdqIuinCIpxDrCEcfaU8xvJTt80y7iNqj46O4ywGoNGAlTwfd4TBRZ9f8zeOpNen
	 nWtJhFw9DRBCkBF6OwDQLEC5RTEPan9T8/3Ic6+5jiylTIDVwAGR6i79t+lEiXf9qU/y+
	 UpRO9sH6C72ZRItpK2hsvpw7UVQHLhbNcywwudUgpUz/rg6ypJOuidR0KoGS6k4DNJdAt
	 UrohzQW9+DZhr2PwDaYfHw8VZK2XUM7cR/7sYmketRAo2zwC5fma7ELE/XO2bi78+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ImBTxQFw;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFF9606A332
	for <cgroups@vger.kernel.org>; Mon, 21 Dec 2026 09:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFF9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ImBTxQFw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797846450; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=OAx3cN9D+n9aflyihbMJPoZhikgh7uxiEbNgpMd/1h0=;
 b=ImBTxQFw0/87LZxyssAtidPgiU4o3+Qdj1LA1AWqo0Su5VHv7fThjugOdT93ULO2G6Uk3O
 gIk3ilFrddhHPDNSqT43x2koXvK8335U2j9r7Mf3y9I7Uz0sX4GD5B1WXAuUgXc6G98hwQ
 CyK0W1PgORjAkO1lnaWxKXjVVRRERDwwr8DUfnh9/mqrrurSc90Y7d5UQHDZ8VCmYZUpu9
 4vX/kHhW8kLK+oxjGj3nCMQUGVivS73bLdovzZMZQWlFt6eBPoyc/PoRnFDINxutIhVvEn
 T8m6Vjb5twlXWknEXUYie06rae/vsNdOBU9tzRn2CNRSdWbIMFmJp70SLLdQsw==
References: <cover.1797845576.git.zhouchuyi@bytedance.com>
Subject: [RFC PATCH v2 4/4] cgroup/rstat: Stagger concurrent scans of per-CPU backlogs
Message-Id: <07069881d56a43be24d2183032455c4831e5aeba.1797845576.git.zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
In-Reply-To: <cover.1797845576.git.zhouchuyi@bytedance.com>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
To: <tj@kernel.org>, <hannes@cmpxchg.org>, <mkoutny@suse.com>
Cc: <shakeel.butt@linux.dev>, <jp.kobryn@linux.dev>, <yosry@kernel.org>, 
	<ast@kernel.org>, <cgroups@vger.kernel.org>, <bpf@vger.kernel.org>, 
	"Chuyi Zhou" <zhouchuyi@bytedance.com>
X-Lms-Return-Path: <lba+26b28f5b0+5b4283+vger.kernel.org+zhouchuyi@bytedance.com>
X-Mailer: git-send-email 2.20.1
Date: Mon, 21 Dec 2026 17:46:07 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>

All cgroups in a subsystem share a backlog per CPU. css_rstat_flush()
starts every scan at the lowest-numbered possible CPU.

Concurrent flushers visit CPUs in the same order and can queue
on the same backlog locks. Even readers of unrelated cgroups
can contend on these locks when the sequence check detects
a flush in progress.

Start at the current CPU and wrap around to spread concurrent flushers
across the per-CPU locks.

On a two-socket system with 240 logical CPUs, each of 1024 cgroups had
two worker threads. Each worker ran for about 500 us every 20 ms and
could run on any CPU. Sixteen readers pinned to separate CPUs each
scanned 64 cpu.stat files once a second.

Each run measured median wall time and average system CPU time (sys)
per scan, with sys summed over all readers. The table shows the
median of six runs for each traversal order.

    Time per scan (ms)     Before     After
    Wall time               4.493     3.942
    Total reader sys       70.039    61.083

With 16 readers, wall time per scan dropped by about 12% and total
reader system CPU time by about 13%.

Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
---
 kernel/cgroup/rstat.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/rstat.c b/kernel/cgroup/rstat.c
index 07758aee1a61..62f4f40cb13e 100644
--- a/kernel/cgroup/rstat.c
+++ b/kernel/cgroup/rstat.c
@@ -452,7 +452,7 @@ static void css_rstat_flush_list(struct cgroup_subsys_state *head, int cpu)
  */
 __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 {
-	int cpu;
+	int cpu, start;
 
 	/*
 	 * Since bpf programs can call this function, prevent access to
@@ -462,7 +462,10 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
 		return;
 
 	might_sleep();
-	for_each_possible_cpu(cpu) {
+
+	/* Stagger scans to reduce contention on per-CPU backlog locks. */
+	start = raw_smp_processor_id();
+	for_each_possible_cpu_wrap(cpu, start) {
 		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
 		struct cgroup_subsys_state *head;
 
-- 
2.20.1
