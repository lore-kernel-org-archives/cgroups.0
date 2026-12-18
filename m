Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614210;
	b=GAQyTHKpkHoFO8QaybLZf+WuV9Ta7WvQIg22yn/fJfrq5y0LqRVh+3NLHJ98lWhsPbow
	 5i+H3eIaRoNbCIqIsUOL2SxHOVy3X0iTL57v3UFO53TNYBNfDMIk+37P09Ym2mTZRzIMj
	 xInpWEqPnHKK1GzfAiaOKSfoxoPzlEBtGSMyjoDUr/ttPBmRed2hCS/b4ihEQsGAqXacw
	 vYM+2UjLEaCBIv8XgwkTLfp563D9SFJKaPgYdDLrGJa0jlUhgeucKUoEjeuR/+kTGF/fV
	 b2LidxyTqfeu+Ll/TJb4toBt8wPTKU9hkrvWYUktzJJU2WPIAZXPc1gDpK7DUszFSOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614210;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7J+RHHu77Yr8XWybOOGKgaBRl8gPvymDiQt6q2/swW0=;
	b=Sp2rdvtbaCZJsWmhkAYxklC0J0kPgUjFehtdPo7HtL5lGpOaoDV/+dB6NifhR3hpE28H
	 IjMH93M1WydGginq2VOZiYDn9EBz3iQ40V7q4JvfaXbRChgGZIgXeYRbxE0V2j60AGSWB
	 wAAW8MMxodqcXW7ZM+8GhIUlEZDTvC+G5SbyncXChMKiTUFwTNyWdMnfnyuVQn4VHqtor
	 iNWvOTrJ7lEX0sbl0CSqiQ4gBW6AGnKk2wmbsCavHdQIUUkqUjcle2uvpnd8wR4ebTmyP
	 tXGQTOieSY1yS28LAmWJWIJqLoIDYPNe8i6qoW2Tmn7Y4KiUV6TNN6qxIuAJyitFyUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="r/nIdY8T";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9355606A6AD;
	Fri, 18 Dec 2026 17:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9355606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=r/nIdY8T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614207;
	bh=7J+RHHu77Yr8XWybOOGKgaBRl8gPvymDiQt6q2/swW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=r/nIdY8TCXhel9kHKkFN6C9nTT2XGD7z+g1PkphNt//tVbykaPSscBM392brQzdOv
	 so5BENNJYOn56cestQJnP9DBhUdnAOE6+g3qExNOdN+9OuNC/7jwU5TFodRaM5MYlM
	 UaNn8GfdUX1wZisdcxuseYLGZmbsQDIFGnIkUO63lWhGv92Vi8yUE1t6kXrHEw+wF/
	 4+B/1CeWB7Ftsit3CzPFQpP98ATnDP8v3e2AqAuhiQYYYM0Nl/zTEVunyUAyW4MyaJ
	 6enSs3o0cNFKc06wCOLTvpPcmGH3NqKe1wT7NYMbAg0MmibXVd1czOs8NjBVTzStjc
	 CXiFWs40ZLJUw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7z6HRTzh8M;
	Fri, 18 Dec 2026 12:16:47 -0500 (EST)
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
Subject: [RFC PATCH v17 18/51] sched: Make sched_setaffinity() wait for a cpuset attach
Date: Fri, 18 Dec 2026 12:16:10 -0500
Message-ID: <79de168a8cab2c93e91d622bd6bcdc16e1f52fc5.1797611986.git.mathieu.desnoyers@efficios.com>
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

A cpuset attach reserves the bandwidth of its deadline tasks in
cpuset_can_attach(), the last step that can fail. cpuset_attach() moves
the bandwidth later, with cpuset_mutex free in between.

A cpuset can span more than one root domain. So a later patch reserves
in the root domain of one CPU per task. It picks that CPU within the
sched_setaffinity() mask of the task, as the move does. That patch is
"cgroup/cpuset: Reserve the bandwidth in the root domain a task moves
to". A sched_setaffinity() between the two steps could leave that CPU
out. The task would then run in a root domain that does not count it.
That root domain would admit deadline tasks beyond its capacity. So
that patch needs this one, and a backport needs both.

Fix this by making sched_setaffinity() of a deadline task wait until no
attach is in progress, as a policy change does. The wait is for any
attach, not only one of this task, so a fatal signal ends it. The
caller is then dying, so user space sees no new error.

Tasks of other policies do not wait. An attach moves no bandwidth for
them, so the wait would protect nothing. It would make every
sched_setaffinity() in the system take cpuset_mutex, and sleep behind
any cpuset attach, cpuset write or rebuild of the sched domains.
Commit 111cd11bbc54 ("sched/cpuset: Bring back cpuset_mutex") made the
same choice for policy changes: it takes cpuset_mutex only for deadline
tasks.

sched_setaffinity() reads the policy with no lock. That leaves this
race on a task T. CPU 2 is the CPU that the attach picks for T:

  sched_setaffinity(T)     sched_setattr(T)        attach of T
  reads: not deadline
                           makes T deadline,
                           no attach to wait for
                                                   cpuset_can_attach()
                                                   reserves on CPU 2
  sets a mask
  without CPU 2

The mask update now checks the policy again, under the rq lock that
sched_setattr() holds to change it. A deadline task makes
sched_setaffinity() start over and wait. It starts over at most once:
the second pass waits whatever the policy, so a thread that keeps
changing the policy cannot make it loop. No signal ends the wait of the
second mask update, after a race with a cpuset update. The update must
bring the mask back into the cpuset.

On an earlier version of this series, with "cgroup/cpuset: Reserve the
bandwidth in the root domain a task moves to" applied, a delay added by
hand in that window made a test fail in 3 guests of 3 without the check.
The test was a local variant of move_affinity_became_deadline, which
changes the mask from a second thread. The task stayed counted in the
root domain it left. With the check, it passed in 3 of 3.

Fixes: 7f51412a415d ("sched/deadline: Fix bandwidth check/update when migrating tasks between exclusive cpusets")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/core.c     | 12 +++++++++
 kernel/sched/sched.h    |  2 ++
 kernel/sched/syscalls.c | 60 +++++++++++++++++++++++++++++++++++------
 3 files changed, 66 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index abd61b08dd47..d865608ac89a 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3208,6 +3208,18 @@ static int __set_cpus_allowed_ptr_locked(struct task_struct *p,
 		goto out;
 	}
 
+	/*
+	 * Return -EAGAIN for a deadline task if the caller did not wait for
+	 * a cpuset attach, so that the caller waits and tries again.
+	 * sched_setaffinity() read the policy with no lock, so @p may be a
+	 * deadline task now. Return before the swap of user_cpus_ptr, so
+	 * that the caller can pass the same user_mask again.
+	 */
+	if ((ctx->flags & SCA_DL_NOWAIT) && task_has_dl_policy(p)) {
+		ret = -EAGAIN;
+		goto out;
+	}
+
 	/*
 	 * Check under the same lock that __sched_setscheduler() holds for
 	 * its admission test, so that p cannot become SCHED_DEADLINE
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 593af6127b61..54f4cc4f58b1 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3100,6 +3100,8 @@ extern struct task_struct *pick_task_idle(struct rq *rq, struct rq_flags *rf);
 #define SCA_DL_CHECK		0x10
 /* The caller made room for the deadline bandwidth in the new root domain. */
 #define SCA_DL_BW_RESERVED	0x20
+/* The caller did not wait for a cpuset attach. Fail a deadline task. */
+#define SCA_DL_NOWAIT		0x40
 
 extern void update_group_capacity(struct sched_domain *sd, int cpu);
 
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 0e01841d3a16..845de927a2e2 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -1316,10 +1316,13 @@ int __sched_setaffinity(struct task_struct *p, struct affinity_context *ctx)
 
 	cpuset_cpus_allowed(p, cpus_allowed);
 	if (!cpumask_subset(new_mask, cpus_allowed)) {
+		bool locked = false;
+
 		/*
 		 * We must have raced with a concurrent cpuset update.
 		 * Just reset the cpumask to the cpuset's cpus_allowed.
 		 */
+retry:
 		cpumask_copy(new_mask, cpus_allowed);
 
 		/*
@@ -1343,7 +1346,24 @@ int __sched_setaffinity(struct task_struct *p, struct affinity_context *ctx)
 		 * cpuset_update_tasks_cpumask() sets it on a deadline task.
 		 */
 		ctx->flags &= ~SCA_DL_CHECK;
-		__set_cpus_allowed_ptr(p, ctx);
+		/*
+		 * Wait for a cpuset attach only if sched_setattr() made @p a
+		 * deadline task after the first call. SCA_DL_NOWAIT stays
+		 * set, so this call then returns -EAGAIN, and a task of
+		 * another policy does not wait. The attach can move @p, so
+		 * read the cpuset mask again before the retry. No signal ends
+		 * the wait: the first call set a mask outside the cpuset, and
+		 * this call must bring it back.
+		 */
+		if (__set_cpus_allowed_ptr(p, ctx) == -EAGAIN) {
+			ctx->flags &= ~SCA_DL_NOWAIT;
+			cpuset_lock_no_attach(false);
+			locked = true;
+			cpuset_cpus_allowed(p, cpus_allowed);
+			goto retry;
+		}
+		if (locked)
+			cpuset_unlock();
 		retval = -EINVAL;
 	}
 
@@ -1359,6 +1379,7 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
 	struct affinity_context ac;
 	struct cpumask *user_mask;
 	int retval;
+	bool dl = false;
 
 	CLASS(find_get_task, p)(pid);
 	if (!p)
@@ -1388,13 +1409,36 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
 		return -ENOMEM;
 	}
 
-	ac = (struct affinity_context){
-		.new_mask  = in_mask,
-		.user_mask = user_mask,
-		.flags     = SCA_USER,
-	};
-
-	retval = __sched_setaffinity(p, &ac);
+	/*
+	 * Wait for a cpuset attach in progress before changing the affinity
+	 * of a deadline task, as a policy change does. The wait is for any
+	 * attach, not only one of @p, so a fatal signal ends it.
+	 *
+	 * The policy is read here with no lock. If sched_setattr() makes @p
+	 * a deadline task after this, SCA_DL_NOWAIT makes
+	 * __set_cpus_allowed_ptr_locked() return -EAGAIN. Then try again,
+	 * with the waits of a deadline task whatever the policy. So a thread
+	 * that keeps changing the policy cannot make the loop run forever.
+	 */
+	for (;;) {
+		dl = dl || dl_policy(READ_ONCE(p->policy));
+		ac = (struct affinity_context){
+			.new_mask  = in_mask,
+			.user_mask = user_mask,
+			.flags     = SCA_USER | (dl ? 0 : SCA_DL_NOWAIT),
+		};
+		if (dl) {
+			retval = cpuset_lock_no_attach(true);
+			if (retval)
+				break;
+		}
+		retval = __sched_setaffinity(p, &ac);
+		if (dl)
+			cpuset_unlock();
+		if (dl || retval != -EAGAIN)
+			break;
+		dl = true;
+	}
 	kfree(ac.user_mask);
 
 	return retval;
-- 
2.47.3

