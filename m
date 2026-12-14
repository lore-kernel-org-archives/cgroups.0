Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259522;
	b=Pe414MMcG8wDm0BcVzKpi9+BGZ6fsi3LTcuezOCJ9/ccuYuMVC9XzAxcrNvcLBhiAjsT
	 QT5lu1t0ghb1QYD3Wr+lfjHe6ZyGyti1xEaK1u+aXFqN5nPri3rvsjk7bOBQ1e/K4z5QR
	 1qiu4PCz/ogE6KHeuKQ6mrWRUnDXagW74WaF3loyL9hSV/sVIw53g6sYhnTh3rzHAPUes
	 TPuqlg1uh4WfCcjOQcjyZuPr7dVOF6Sqm9Zhs0qm8Y2ov30Rn0GYoz3wkx7IqYIz4CRfe
	 VRC4vLydxP+tctI3MJYWM2ZGIBh1yw4JcakvzRTwURITFcioCHfmKrXfbYUgOW9sAOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259522;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=138ur16iWGnc5ODUs5DtvpgJy0/GSCp2olvxHrj3+FQ=;
	b=f6mlVeSG12P8QICOGYmd/9BPsr6ecNfp4ufoV2X2YhN5nGrS4JhAY7+KWo+C3r4NO9gV
	 ETFQuYaG5+iqSEbOt+H55FKtEAGmuW/g+fYiZLNDoFtVrPQGQgiGWYHCoHtYMSoVEZVj6
	 ECQyWOE013vIy/io7v4DTJLyZx5jeessUSmUTNFj9iwgXO1zS6xmL8GNjs4MmafMfFFTp
	 GgxfKimYkzYeFimP+Ba4aAg4OSSpV4IriKtoaUswyGDFLOwk5dCQ4KKFHOWYBaTZje++l
	 y27jnQUumkL5BdaS6qhzXwc02EloJcSCNkhPe1X9BtgnlVssddGgPSYss5ADrWt1gYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lPcyiAIj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3439F606D362;
	Mon, 14 Dec 2026 14:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3439F606D362
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=lPcyiAIj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259515;
	bh=138ur16iWGnc5ODUs5DtvpgJy0/GSCp2olvxHrj3+FQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lPcyiAIjsY6N8G1ivqVGp8hJmIUrASk2sdrpi+/zLOn0Ojxo6I5yG8FmbNApnuTWe
	 wKe7A1vk6pc8iRgWA62GUDVfZSV+w11lM7q46SDSiPrI8Z9ua5heR/o2xc3lLj4kfi
	 STXrQTIXtIr2R/PkHVlEf8xlJj4jKNvmxKqXziQVBFQNxV1R1SeCbzmLugaFgYWhu8
	 UFmPpAuus7dR1S5BML5uKCren6FZ5NLqSaxaSLntcGyV0n+UgWBSvQEUhGCfhsRuLX
	 6qzBLXr52PfANDzNl5GFiOMHbZVMxHIbqxLQkyB+pNEWgZziVMZKqG5wW+/WnmXutg
	 MXTt7im3lwOaQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yz5vmMzfQV;
	Mon, 14 Dec 2026 09:45:15 -0500 (EST)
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
Subject: [PATCH v16 27/58] sched: Keep a rebuild out of sched_setaffinity() without cpusets
Date: Mon, 14 Dec 2026 09:44:38 -0500
Message-ID: <cce2bbf3cb955ba8b05f3336b5a2bef62fa73c6b.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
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

Bandwidth control works per root domain. So sched_setaffinity() refuses
a mask that misses a CPU of a deadline task's root domain. Its check
reads the span of that root domain under the rq lock only.

A rebuild of the root domains, as on CPU hotplug, changes their spans
one CPU at a time. The check can then accept a mask that misses some
CPUs of the span. The root domain still counts the task as if it could
run on all of its CPUs. Its deadline tasks could then miss their
deadlines.

"sched: Make sched_setaffinity() wait for a cpuset attach" closes this
window with cpusets. There, sched_setaffinity() of a deadline task
holds cpuset_mutex, as every rebuild does. Without cpusets, a rebuild
and an admission hold dl_accounting_mutex instead.

Fix this by making sched_setaffinity() of a deadline task also take
dl_accounting_mutex, as sched_setattr() does.

On arm64 with allow_mismatched_32bit_el0, two functions in execve() run
the same check with neither lock. Their window stays open, with cpusets
or without. relax_compatible_cpus_allowed_ptr() runs when a 64-bit
program starts. It runs in execve() with the exec
locks held, and must not fail. compat_elf_check_arch() runs before a
32-bit program starts, with cred_guard_mutex held. Taking cpuset_mutex
there would order it after the exec locks, which this series does not
check.

This was found by reading. In a guest of 8 CPUs, a test gave a deadline
task masks that miss a CPU of its root domain. Two CPUs went offline
and online in a loop meanwhile. Without this series, thousands of these
masks passed in 2 minutes, with cpusets and without. With the series up
to this patch, none did.

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEADLINE tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 18 +++++++++++-------
 kernel/sched/syscalls.c | 10 +++++++++-
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index ada78fecb30e..3479b44fabcb 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3722,13 +3722,17 @@ static unsigned int dl_task_root_domain_cpu(struct task_struct *p)
  * if it is active and in its mask. Else return an active CPU of that
  * mask, or the CPU of @p if the mask has none.
  *
- * sched_setattr() holds the rq lock of @p. It also holds cpuset_mutex, or
- * dl_accounting_mutex without cpusets. So no rebuild writes the record
- * meanwhile. sched_setaffinity() holds the rq lock of @p, and may hold
- * neither mutex. A rebuild can then write the record while it is read,
- * but a rebuild writes only valid CPUs. On arm64, compat_elf_check_arch()
- * holds no lock at all. A policy change or a release of the bandwidth can
- * then write -1 meanwhile. So read the record once.
+ * sched_setattr() and sched_setaffinity() hold the rq lock of @p. They
+ * also hold cpuset_mutex, or dl_accounting_mutex without cpusets. So no
+ * rebuild writes the record meanwhile. relax_compatible_cpus_allowed_ptr()
+ * holds the rq lock and the pi_lock of @p, and neither mutex. The walk of
+ * a rebuild writes the record under the pi_lock. The other writes of a
+ * rebuild are to tasks on dl_departed_list, and @p is not on it then. A
+ * rebuild can still increment dl_bw_gen meanwhile. The test of dl_bw_gen
+ * then fails, and the CPU of @p is used, as for a task that the walk has
+ * not reached. On arm64, compat_elf_check_arch() holds no lock at all. A
+ * policy change or a release of the bandwidth can then write -1 meanwhile.
+ * So read the record once.
  */
 static unsigned int dl_task_admit_cpu(struct task_struct *p)
 {
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index cc51807c5bfd..113eaf3e9f79 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -1392,6 +1392,11 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
 	 * of a deadline task, as a policy change does. The wait is for any
 	 * attach, not only one of @p, so a fatal signal ends it.
 	 *
+	 * Also keep a rebuild of the root domains out, as an admission does.
+	 * dl_task_check_affinity() reads the span of a root domain, which a
+	 * rebuild changes one CPU at a time. cpuset_mutex keeps a rebuild
+	 * out with cpusets, and dl_accounting_lock() without them.
+	 *
 	 * The policy is read here with no lock. If sched_setattr() makes @p
 	 * a deadline task after this, SCA_DL_NOWAIT makes
 	 * __set_cpus_allowed_ptr_locked() return -EAGAIN. Then try again,
@@ -1409,10 +1414,13 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
 			retval = cpuset_lock_no_attach(true);
 			if (retval)
 				break;
+			dl_accounting_lock();
 		}
 		retval = __sched_setaffinity(p, &ac);
-		if (dl)
+		if (dl) {
+			dl_accounting_unlock();
 			cpuset_unlock();
+		}
 		if (dl || retval != -EAGAIN)
 			break;
 		dl = true;
-- 
2.47.3

