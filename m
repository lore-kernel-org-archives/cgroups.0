Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008625;
	b=H5PuV3NRmmNJ0mbS0NVhv3wvH+jZoTvSdalP0EQ6ebR5jI0YVPBnyMRyF9NZCDxuvZrW
	 VoSWTH8ioNvp6ECFJL9iYqK3oKcwaAAf6Xzwr1fYMSU7A8XVxOySNr8uZ69/7VySekW6l
	 NytNRdex8UjM8FNh22VU9ujXuuy+3E5zZa9RGZiUFuNVsRyrMUGbOKBPjcbkZ/GUgcIj6
	 GlVnFHmsytgzHiojrCAm2A6hIy2cJVW3uteTCQpT3/GFAw88ZWdkVm/ICRJbsiQ2oqh1e
	 2uB6hSicG+aAq96bRxTbkC/nwgkM7jVvvDuNqPyuNEq9jAAaBzTAsfKGTQ4Esc8wcVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008625;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RRXComTtvrB7gtenI3WrzEgMLutEyVugT1H/k6jIFPI=;
	b=GY+HX/Cy3q0uT1wtk/E4iKWd0EZ/Z4DgIRECAGlTxcQBIJIfeAfH9kpNeuVQofWyZTgl
	 UCgcduX/jsm8r3PbAMOHp5NSgtskZELUssDzWuvI0BgCDmNBa8WibpAeWdwUCB1rSVTie
	 iluJ3IwZ91hJGq1bZ/pN0/1XpId+EebsgHvkYavOIyCHsly2ycCtotsaZ0sGoai9P6ULh
	 lA/F8KXhSzgXwAP/oRphB+jFsqO0ytiwjnyLvdK4PjGpoqOdvBFT+OcI6m8cMqLre29xk
	 4XNDdyAEKeB8NUSntGZMrH3CEWLtjIuV/QU961KLLaf00XMjBJWM8UHn9uBI9MVPDqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=o72K48UM;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FCF606A6AA;
	Fri, 11 Dec 2026 17:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FCF606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=o72K48UM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008618;
	bh=RRXComTtvrB7gtenI3WrzEgMLutEyVugT1H/k6jIFPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o72K48UM2Ak9r6Mznucc4Knf2i0X2WI3Wod+OxsvdIM5d2nugBIJPn6pzbInS3//f
	 BdPu4usbPTLI9la0YJPCPktXqC82UXtQVtfQXlOzt2j/f0g84JXo2Uw9GSsY3NNFvC
	 WkRdXtQ64+ZDYxACpayPDY3G4gME2T7ZPjxVob2X5LgS/ZNUymO+eM6cy3d6wb026v
	 UNWMDjL46/dUsQoT9IZWekLzHmShLL6icIfWgLmF9fRnk62eT12PJyAogg5bsK8s0T
	 npl441VXQngpuIMbYbM9ZUTXyQhWzSxfn5Ek09crPnbgR45MkjCYcIuwwLIgjIwKxe
	 8qTxQcsdVBM+g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB16hJVzdRG;
	Fri, 11 Dec 2026 12:03:37 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org
Subject: [PATCH v15 10/58] sched/deadline: Clear the default root domain in a rebuild of the accounting
Date: Fri, 11 Dec 2026 12:02:45 -0500
Message-ID: <7c10150c14c0521d86e8a6147bfee3f502fc5f6d.1797008330.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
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

rq_attach_root() adds the bandwidth of the CPU's fair and ext servers to
the root domain that the CPU joins. It does not take it out of the one
it leaves. This works because each rebuild of the sched domains ends
with a rebuild of the accounting. It clears and counts again every root
domain which holds a CPU. The other old root domains are freed.

def_root_domain is never freed. A rebuild passes each CPU of a root
domain it destroys through def_root_domain. Before
commit 2ff899e35164 ("sched/deadline: Rebuild root domain accounting
after every update"), the rebuild of the accounting always cleared
def_root_domain. Now it is cleared only when an offline or isolated CPU
stays in it. Otherwise its total_bw grows at each rebuild.

A server admission on a CPU in def_root_domain, during a later rebuild,
can then fail. In testing on tip sched/core, a loop made and unmade a
partition root. Meanwhile, about 46% of the writes to a fair server's
runtime in debugfs failed with EBUSY. Loading scx_simple failed too.
Unloading it warned "failed to re-attach fair_server on CPU N". The fair
tasks of that CPU then have no server, so a busy real-time task would
starve them.

Fix this by clearing def_root_domain in the rebuild when no CPU is left
in it. With this patch, no admission failed in the same loops.

rq_attach_root() could instead take the bandwidth out of the old root
domain. But whether that root domain counts the server depends on which
CPUs were active at its last clear and at the attach. A wrong
subtraction would wrap total_bw below 0. The root domain would then
refuse small admissions and accept large ones.

Without CONFIG_CPUSETS, nothing clears def_root_domain, also before
2ff899e35164. This patch changes nothing there. "sched/deadline:
Rebuild the root domains' accounting from the task list", later in this
series, fixes that case.

Fixes: 2ff899e35164 ("sched/deadline: Rebuild root domain accounting after every update")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched/deadline.h |  1 +
 kernel/cgroup/cpuset.c         |  1 +
 kernel/sched/deadline.c        | 11 +++++++++++
 3 files changed, 13 insertions(+)

diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index 47c8be0ca14a..b3b9d8b93940 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -33,6 +33,7 @@ struct root_domain;
 extern void dl_add_task_root_domain(struct task_struct *p);
 extern void dl_clear_root_domain(struct root_domain *rd);
 extern void dl_clear_root_domain_cpu(int cpu);
+extern void dl_clear_def_root_domain(u64 cookie);
 /*
  * Return whether moving DL task @p to @new_mask requires moving DL
  * bandwidth accounting between root domains. This helper is specific to
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 089f22e4a71a..7529eea70003 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1000,6 +1000,7 @@ void dl_rebuild_rd_accounting(void)
 
 		dl_clear_root_domain_cpu(cpu);
 	}
+	dl_clear_def_root_domain(cookie);
 
 	cpuset_for_each_descendant_pre(cs, pos_css, &top_cpuset) {
 
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 86e26c3ccb15..be113278fdb7 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3684,6 +3684,17 @@ void dl_clear_root_domain_cpu(int cpu)
 	dl_clear_root_domain(rcu_dereference_root_domain(cpu_rq(cpu)->rd));
 }
 
+/*
+ * Clear def_root_domain if the rebuild with @cookie found no CPU in it.
+ * The rebuild attaches CPUs to it for a while, and rq_attach_root()
+ * leaves the bandwidth of their servers there.
+ */
+void dl_clear_def_root_domain(u64 cookie)
+{
+	if (def_root_domain.visit_cookie != cookie)
+		dl_clear_root_domain(&def_root_domain);
+}
+
 static void switched_from_dl(struct rq *rq, struct task_struct *p)
 {
 	/*
-- 
2.47.3

