Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608910;
	b=0LJjmbsrILqtrJzpt9ql+TIT0SVd9YhfiCiI8E3b2WLn6K+xi0Wgxg+vpfQdsomjDWbf
	 obAhBiBkENZGv6z3aWl/3RVouZUg44LMwcKiw7/yaTxbLcAvLcDNgiHE1lAKOXHx3jFdA
	 0/P0U0YbIDtpkV09+Fd4kOvTo2M+Y0IswsX+DJT6hJWDBASKhODmVdqM2hThWY9SUIrRD
	 4X3qcULvrxiWJlI3fO4r5h+g0n0NJpJ2dz2axhIiXkczqwFAf2vMwtsf/V5NQ1ld1D9td
	 v8imGe6mr8Mt81sy4CFI5lRlWQTIOvFdYe2sIwJiyOTyCYXc0HM7+EiFgF6OehuZNfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608910;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FWTfHOkFw2UMO7rrkSs+OjFt8UWfBftmRhSiTT6IwS0=;
	b=EX23neONikHHICH21DGR5Ov8hV2HyjCvBGn1Lq8kf8ru54bXhadCfpImh0WypN2cm9h6
	 uUGxIzniMgY6JPjF0k4lb29X3ac+8xIrIvP5tQO880VncyyZ6QElas9vf4bn+q7TAfE+P
	 UxZ6u75r8p6m707mVLn3Ey+tQyN8XmqU/KZe1KuKggaQf90dYC92O0++crfy3QfDXIehZ
	 kcq5BbV2sZ07Fk6pu8NakKyk5Sk8rPN1MyyrpKsq6uKpOaRTmLlxExvPbqNAGY3QJ1X36
	 m4kWnV7BaxmuH9nwNVpwgazmGHGNAQx6Fel0wJOn6nRDk7MpkLQPD99tyP0Ce6yVeCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rnaVHhHK;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0B9606A69F;
	Fri, 18 Dec 2026 15:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0B9606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rnaVHhHK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608901;
	bh=FWTfHOkFw2UMO7rrkSs+OjFt8UWfBftmRhSiTT6IwS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rnaVHhHKqlB9OvFPxSGa+9LTlgsXxlXl0zog2dwwiE7okPO8+1J/c2Ancs5P3IkLO
	 A2NsBnH7HPtHb1XOgnrTcs+3g6A+L41Q0jVIRftkX/zBI4c3qQdtSibivKgxc4Bxso
	 jW3d3ibNT9BhHYt+JVfJYeFHISEn7f0AqEyH0r+nWanDS48GY0kszOVyWaO+wYs7u6
	 zQuihynFez9XnFDNse06qgA1pUYASZPNVREuelCPxnOcSdt0Wscvb++UvDn3HPy45n
	 xSeTeh6UHQ4x+F9mEq0kgyRuN5PyqC4wRvYaL9q6JQw7dgDzg8I8up258IjHArvNkp
	 VtaTfhZK0ZQng==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9x5c8czjBT;
	Fri, 18 Dec 2026 10:48:21 -0500 (EST)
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
Subject: [PATCH v1 12/17] sched/deadline: Clear the default root domain in a rebuild of the accounting
Date: Fri, 18 Dec 2026 10:48:13 -0500
Message-ID: <d8cff1385616873d329533f44514062fb56c3532.1797608828.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
References: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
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
2ff899e35164. This patch does not change it.

Fixes: 2ff899e35164 ("sched/deadline: Rebuild root domain accounting after every update")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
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
index 21e37675002e..42d9cacf7401 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3692,6 +3692,17 @@ void dl_clear_root_domain_cpu(int cpu)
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

