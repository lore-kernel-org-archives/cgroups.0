Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008627;
	b=fiDM+9AWeIpXvYYKXBjM3Fb/yg7ybWDrfOL90t9IW3M6J9jaghXJVfGxDF4ttfyWSKyP
	 mR+Z017IOVxKjNLz1D9/D6Wf4hOzrj3i/e/PhYBd8eiNw9dXEZ72l9n7JZoNIbdmgldFV
	 z2vTMczMKhaF0TYrYuDB+xZDXuEwxIw/HzcCd/kcucCFZ8ezQTEAJdRevVFdyfJ8afSGJ
	 DA4XbygFga7mjomVC8Q1meTl9sN8ICQuvZH/y5rbNgv314Pu50sK4vAXE0GZG5cVJHxD8
	 PskG7N9E4rsm6fyA/j6lnsMy1uVXbTIOtvdwVGZT1EstuZdo2e5qtW0PTNUCDyYq8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008627;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5YDkE4Iyvheo7cSnqIepvsM3dGNVo44fYEHPkYtFqOQ=;
	b=qp2auhT7+2dxcEnbsEdJIRkYNoSY5McQpJgMYq6Lrgfxz6Frxw0DDgQX/uA5lhV86zQa
	 DbVAO14mRx938w+uh5GLVJpm6/yz4Bv5mW7z7lyuPHo2cQ7fhc2YQ+aY2Pif2mqf87ztF
	 CwcBkP1Tehn80uPT8eN7P3/705YVx1f9kD+GNj1Uny/ODStK/qy+lzhajY6RRXTAuD0+o
	 O5nCeh3GUTiVzAEsdyqq84BUgXDqW8tpz8MT6XoaBPGNWMn/Yj5e2TDNe6NwJSXsIFBrB
	 Jv4nVFuSMkmqYhWdL42XI3DqZajjC6W/rMpS58EOCGIFXRp/gdiGGdM431Vzm1f8cGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jfWWv5st;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E0260A2622;
	Fri, 11 Dec 2026 17:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E0260A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jfWWv5st
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008621;
	bh=5YDkE4Iyvheo7cSnqIepvsM3dGNVo44fYEHPkYtFqOQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jfWWv5sthnDUqy+2Jz0IUTUcpmXscdR2Sr+MvNNLqQA5b42VD6X/MsCDxvNp1gi4g
	 wJRrcEWWsEKMWkJLFNo+19wyolb6ZTYUvh6+Vja84DuF4LmMKgOMaeZ0rEcozDEml+
	 eQnNIln94q2c7HPRSya9CdZpLk6LNYpXaeLa8cwnzPAPpFUIXLh3VcjqNCYM8nOqQZ
	 Ty24e7+FbhUGL3EvIRtluJjyKFLn3uirS9zgcxN4Lpz9l0fPeAElcbcF6ey3TgiCBI
	 VmlDYwLYRTjmcileftjCj0JIZk2tLfrtUu9OHNhBSxtkEBYbcOj3FUH43uZCjEQe9V
	 cgJTP09hmA/Pg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB5132pzdL8;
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
Subject: [PATCH v15 26/58] sched: Make sched_setaffinity() wait for a cpuset attach
Date: Fri, 11 Dec 2026 12:03:01 -0500
Message-ID: <462b59d4bf2dd0d1380d84ad166c0fc2719896c1.1797008330.git.mathieu.desnoyers@efficios.com>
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
sched_setaffinity() start over and wait. No signal ends the wait of the
second mask update, after a race with a cpuset update. The update must
bring the mask back into the cpuset.

On an earlier version of this series, with "cgroup/cpuset: Reserve the
bandwidth in the root domain a task moves to" applied, a delay added by
hand in that window made move_affinity_became_deadline fail in 3 guests
of 3 without the check. The task stayed counted in the root domain it
left. With the check, it passed in 3 of 3.

Fixes: 7f51412a415d ("sched/deadline: Fix bandwidth check/update when migrating tasks between exclusive cpusets")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/core.c     | 12 +++++++++
 kernel/sched/sched.h    |  2 ++
 kernel/sched/syscalls.c | 58 +++++++++++++++++++++++++++++++++++------
 3 files changed, 64 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ee18a985316e..bcbfdefb5e1f 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3208,6 +3208,18 @@ static int __set_cpus_allowed_ptr_locked(struct task_struct *p,
 		goto out;
 	}
 
+	/*
+	 * sched_setaffinity() read the policy with no lock, and did not
+	 * wait for a cpuset attach. If @p is a deadline task now, return
+	 * -EAGAIN, so that the caller waits and tries again. Return before
+	 * the swap of user_cpus_ptr, so that the caller can pass the same
+	 * user_mask again.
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
index 54b91b641ba5..0c6bf1023d37 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3105,6 +3105,8 @@ extern struct task_struct *pick_task_idle(struct rq *rq, struct rq_flags *rf);
 #define SCA_DL_CHECK		0x10
 /* The caller made room for the deadline bandwidth in the new root domain. */
 #define SCA_DL_BW_RESERVED	0x20
+/* The caller did not wait for a cpuset attach. Fail a deadline task. */
+#define SCA_DL_NOWAIT		0x40
 
 extern void update_group_capacity(struct sched_domain *sd, int cpu);
 
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index b608b0e58876..2abaf96b46c6 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -1286,10 +1286,13 @@ int __sched_setaffinity(struct task_struct *p, struct affinity_context *ctx)
 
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
@@ -1313,7 +1316,24 @@ int __sched_setaffinity(struct task_struct *p, struct affinity_context *ctx)
 		 * cpuset_update_tasks_cpumask() sets it on a deadline task.
 		 */
 		ctx->flags &= ~SCA_DL_CHECK;
-		__set_cpus_allowed_ptr(p, ctx);
+		/*
+		 * Keep SCA_DL_NOWAIT, so that a task of another policy does
+		 * not wait. -EAGAIN means that sched_setattr() made @p a
+		 * deadline task after the first call. Then wait for a cpuset
+		 * attach, and try again. The attach can move @p, so read the
+		 * cpuset mask again. No signal ends the wait: the first call
+		 * set a mask outside the cpuset, and this call must bring it
+		 * back.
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
 
@@ -1329,6 +1349,7 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
 	struct affinity_context ac;
 	struct cpumask *user_mask;
 	int retval;
+	bool dl;
 
 	CLASS(find_get_task, p)(pid);
 	if (!p)
@@ -1358,13 +1379,34 @@ long sched_setaffinity(pid_t pid, const struct cpumask *in_mask)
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
+	 * __set_cpus_allowed_ptr_locked() return -EAGAIN. Then wait and try
+	 * again.
+	 */
+	for (;;) {
+		dl = task_has_dl_policy(p);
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
+	}
 	kfree(ac.user_mask);
 
 	return retval;
-- 
2.47.3

