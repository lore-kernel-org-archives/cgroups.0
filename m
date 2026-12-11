Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008627;
	b=Ut4x1aPS4rYCA41EnnBovMeU4Puxz+oLIqn2kTdPqwRi60XxEuFoy9r6X3FQhZgKtGo6
	 WxvT4AMlqoZ0Buijb8Tm7bVWI/6vrXpdWPBeF89O8mHq3UJbLJkf5eloIxkQUr+WDJwaR
	 boTxK8BdttsjQs1wjYUaugGQ4oQqcDrwV4BxEaPYjtKFZlT/jK7vC6267tp8IbDHhRUL3
	 /3mlB3JZSfuJdrsIlIjXZU6YYL5tEVEHUMoCocBF7rYNf20Nlgicq4OT9zUErhEtpysxT
	 wS9Kd5cmZ25vMUUApHJWa6ADyjExU1+m6vLvIh/6npWotEvXauBix1kg1KT5X73QymA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008627;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1NKBGmy+2x0BwwfecH07L6uKSPsPvJB5OS8hAMoZprg=;
	b=4tCn0xyc+koaY1vdqiybjQ/YERX6hP4U6q70HGAWwBXHs6i6HEPQj7th1vC25IaZV3CF
	 s8dzARPTShcdHgTKJ26TJLyWgZqjNyTqHG8lr2PocGv6bGYOg1aAtwOdrJ1S5hX5M998X
	 09bCAFwtFcJ/2gh/hmTzatuypmueHRecFu1054ArvaJWJzDPkcFmm0KvwXf5Bvzj35brH
	 SJRGjMBiy2Kn5D19ixFj5I6FDkpYYy0UCkv/ktWsHmaFukMKVW7ljbfez0IE65qlowod0
	 mSDzjuPzkR+WfI2uoXP8gdn8hRpFS3ByzeGTHDKygr27LmeUpA7zPLu4fNUOMD8HbzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=iOJVOLzt;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88939606A698;
	Fri, 11 Dec 2026 17:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88939606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=iOJVOLzt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008621;
	bh=1NKBGmy+2x0BwwfecH07L6uKSPsPvJB5OS8hAMoZprg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=iOJVOLztkz6a1iEvs1txRE/QqhvPuKgCSJ8r7LET++nY5zLqaJvZ3DSBsiwb11Eep
	 ymivO0/wwpIfoTZk76FMQ9ILH0wXPeYCJmYbsebzWnxhDjvQhQAm94HtoGfDstMZQh
	 ULWdmDl5AHm/fc6GJbr0J/I12sE9sI2PODM5XCfyiBigBMkqwpQXDrbYMhEIS2BBKO
	 14hisGm4kxbJsXHSotLa4dacmOnhGeLDhECiPiazUWx+HfdFCKDbMthTXhhEMUHgUd
	 g+xQzT1K57WUETuXYad2RYgPrPeoM4m/z77wvvm41gkWjNsQ4BTZutS091YaC7YvOV
	 0+OZoDZcJA8aA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB52SjZzdL9;
	Fri, 11 Dec 2026 12:03:41 -0500 (EST)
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
Subject: [PATCH v15 27/58] sched: Keep a rebuild out of sched_setaffinity() without cpusets
Date: Fri, 11 Dec 2026 12:03:02 -0500
Message-ID: <ec1183c9828ac4f1e986145d62da1a5f9058aca6.1797008330.git.mathieu.desnoyers@efficios.com>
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
 kernel/sched/deadline.c | 15 ++++++++-------
 kernel/sched/syscalls.c | 10 +++++++++-
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index c19dea2c1931..c560ecfbc0ac 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3722,13 +3722,14 @@ static unsigned int dl_task_root_domain_cpu(struct task_struct *p)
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
+ * holds the rq lock of @p, and neither mutex. A rebuild can then write the
+ * record while it is read, but a rebuild writes only valid CPUs. On arm64,
+ * compat_elf_check_arch() holds no lock at all. A policy change or a
+ * release of the bandwidth can then write -1 meanwhile. So read the record
+ * once.
  */
 static unsigned int dl_task_admit_cpu(struct task_struct *p)
 {
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 2abaf96b46c6..b0f1ad25ae3d 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -1384,6 +1384,11 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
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
 	 * __set_cpus_allowed_ptr_locked() return -EAGAIN. Then wait and try
@@ -1400,10 +1405,13 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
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
 	}
-- 
2.47.3

