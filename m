Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614210;
	b=Unzh8kLJ/GKbB6EUoOKRbaGixhhkoisoE6WOZKS0zYSKz0TKCuP8YEqW5TPqq8Eap+t0
	 rcFEAioG3b4PfmXZyfGxSTw/A84aKqGpX3y6gmTU/LB3CJjYIZAaYPOl9snjoXjLUpspD
	 HAuo5W+D8RyrPlddV0vBN/fMXn6unDl7NfKRRnj/eJozjFYSAIHltXWQqeZ1OJn+CPLtg
	 iWkNwRqQnUqPZ1b0oozeF7r0e+vY00FZ3PISk3dkjEKtjuwi/iIFO00uEPsP/fU7xAvBA
	 wwWR2UAUiSOZXhDHp7vQZhdCrr5A0j8OCb67fmWF1nF4Nevxg1E/OZ80XTl8u5ShXAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614210;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RyZyfJ1FeF1QJckppl+RlQtdijXf0btC4LcMH9z9CzI=;
	b=fmLBAMYqP9rGlCzNt6pfzTh1//Zy02/4Pe9pLvpemzgUaewZsT0UkSByOkTSzxJVNZWH
	 W8oaqz4Vb0dVhP+n5T+CC8Q4fhTHi8HZRQPp0vQkgU04pZuSkYcojZVSIV38PnG+pIqRA
	 My35hR1T9+WYKSaW/rXeiEDFQny3stcusud2A1S3QhmWHbMZOwGd274Fm3/equtrO5ePd
	 Q2pSMzhsRUa3x9rb0HEsTAKdwZ86fRu+eawtwc84vqOPzOycWnqpUrS/RrKAsrcXUyKI3
	 NMndOrBEJ8++Yi+1z+W6WSRx5sQ3+6WijFBZ1Aqei6IgvWt+8OsejO5UlEcw5/rOXng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KzrEe3eH;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03873606A683;
	Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03873606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KzrEe3eH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614208;
	bh=RyZyfJ1FeF1QJckppl+RlQtdijXf0btC4LcMH9z9CzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KzrEe3eHujgYgtjkqstW2OczsXGwLxahluH8Zr68L4K8nuiVW48487Yn+icQTfrii
	 UDhkb6uTGEnfDzG+76FcdIhgXrBKCVRyURAIUz3taROD1Cybw6neKbvHfEqtOi6f5X
	 7Y+yFrX8sWOzCs39ntEzeQXgnqeBW83E0cM8PDpb1Zi82fmSHHojfkVu8VL8p+/xQx
	 prIUDhPBKBhmpcrm98yooUW9qBbfKNnOKQmx8mTrknH6xuhFjvEFLuDkMt63ztqx/l
	 g/IgGvpWjEJm/NXxubOpI1cua+IKNrRrBll7BdRdbWwlVz9cCnj+JE72gaUqOXtHy7
	 FmVSQGUI4Ib8g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ800CZFzh8N;
	Fri, 18 Dec 2026 12:16:48 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org
Subject: [RFC PATCH v17 19/51] sched: Keep a rebuild out of sched_setaffinity() without cpusets
Date: Fri, 18 Dec 2026 12:16:11 -0500
Message-ID: <be8715af470c5680939a084118d3348772e4b81b.1797611986.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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
program starts. It runs in execve() with the exec locks held, and must
not fail. compat_elf_check_arch() runs before a 32-bit program starts,
with cred_guard_mutex held. Taking cpuset_mutex there would order it
after the exec locks, which this series does not check.

This was found by reading. In a guest of 8 CPUs, a test gave a deadline
task masks that miss a CPU of its root domain. Two CPUs went offline
and online in a loop meanwhile. Without this series, thousands of these
masks passed in 2 minutes, with cpusets and without. With the series up
to this patch, none did.

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEADLINE tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 17 +++++++++++------
 kernel/sched/syscalls.c | 10 +++++++++-
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index d93f5c424b38..a266fd69ad3f 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3759,12 +3759,16 @@ static unsigned int dl_task_root_domain_cpu(struct task_struct *p)
  * that mask, or the CPU of @p if the mask has none.
  *
  * Read the record once: some callers do not keep all its writers out.
- *  - sched_setattr() holds the rq lock of @p. It also holds cpuset_mutex,
- *    or dl_accounting_mutex without cpusets. So no rebuild writes the
- *    record meanwhile.
- *  - sched_setaffinity() holds the rq lock of @p, and may hold neither
- *    mutex. A rebuild can then write the record while it is read, but a
- *    rebuild writes only valid CPUs.
+ *  - sched_setattr() and sched_setaffinity() hold the rq lock of @p. They
+ *    also hold cpuset_mutex, or dl_accounting_mutex without cpusets. So
+ *    no rebuild writes the record meanwhile.
+ *  - relax_compatible_cpus_allowed_ptr() holds the rq lock and the
+ *    pi_lock of @p, and neither mutex. The walk of a rebuild writes the
+ *    record under the pi_lock. The other writes of a rebuild are to tasks
+ *    on dl_departed_list, and @p is not on it then. A rebuild can still
+ *    increment dl_bw_gen meanwhile. The test of dl_bw_gen then fails, and
+ *    the fallback above is used, as for a task that the walk has not
+ *    reached.
  *  - On arm64, compat_elf_check_arch() holds no lock at all. A policy
  *    change or a release of the bandwidth can then write -1 meanwhile.
  */
@@ -4150,6 +4154,7 @@ static void dl_clear_root_domain(struct root_domain *rd)
  * dl_accounting_lock() in <linux/sched/deadline.h>).
  * __sched_setscheduler() takes it for a change into, out of or within
  * SCHED_DEADLINE, except when normalize_rt_tasks() is the caller.
+ * sched_setaffinity() takes it for a deadline task.
  * partition_sched_domains() holds it across the attachment of the new
  * root domains and the rebuild.
  */
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 845de927a2e2..d5d0cc6df28a 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -1414,6 +1414,11 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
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
@@ -1431,10 +1436,13 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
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

