Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572753;
	b=MK7n+jo7iL3CfsGrLuWiFVn5OK3KG/2Qrr1ceSZle+9A5pKb2CdXaUpeYv+Yi+Z81wPk
	 ULeuFft8PM9SLnf0tEiJYFFxFsajij2YOI3IwTEhnbRjOhXbLbBEZWy7mvEyh64c4VwBD
	 FJJLvjCsLehQF57sHvz0TDkpPLDYD6MTRCtb3FuyJ3iG6MxCLwDNcmMeC2/7aZ+VwawzE
	 JCStiFZwomwdx/ZIypnFFPSKkhiExU+Es2qqXzXogFXYCj6yhWC2q6I33KrTRsX2Ule2Q
	 INKmUSNt7JQC6bnBUvsAxcTSfNvl99Pu6mqIw4PIxHXIIjWD3TkuKALkakL456/p3WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572753;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=IFJs9FiQ9qI6sPfMJ4UQvHCeahC5LL+nQ3dJzYM8aFM=;
	b=PH/WXlfln22sKmB5kVeaasvBLzFHQbjKuWGpwWToWcwngLpjFXYiSomMjWxj6HngWea6
	 b1x+JJQ/oNUGpJ9HYkd3RnnsW6TGcppcxBSyoW2hGgN41Rh3P4vNGQta0hs+/e6SOBkfL
	 EoEMch8pHslYqZ3ymSodCW0BQY5wB8Z9MdgewMWmhMUoBSs6z/O9HaioL8/CdTKTOvpr8
	 tWC+vBMvA8PiKeK8tNwjOxnMAXEK03+jTuAauBbFqLXnXUdYRJEn1bZdmhzwUi68mISXR
	 zK/hVIh/UNKJc5kwIBlADIs6X1RForZJUmmaxcxIz6U031QQkC7HvMpD5kkGZuJZ9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FHzFiY9C;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B12606A333
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 15:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B12606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FHzFiY9C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796572751;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IFJs9FiQ9qI6sPfMJ4UQvHCeahC5LL+nQ3dJzYM8aFM=;
	b=FHzFiY9CBEkjg/tG/6cVZKuLJmSuA8G2KEwwhTyY0Lg9CNqa//yT0g7sbJ7Mfki+r9eX9O
	62DU90LHu7fPQtjP68MuQMqXCrcqm/8mxfS4N2hiLlBkKSDu362jN2xT87sx+sbh+kjU+R
	5vKsg2Fm0nPx9UITPucYTpExc9Rdib8=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-445-KxC3eqGVP266BCS1wgPDJw-1; Sun,
 6 Dec 2026 15:59:05 +0000
X-MC-Unique: KxC3eqGVP266BCS1wgPDJw-1
X-Mimecast-MFC-AGG-ID: KxC3eqGVP266BCS1wgPDJw_1796572741
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 51EC61954B19;
	Sun,  6 Dec 2026 15:59:00 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 4123A345;
	Sun,  6 Dec 2026 15:58:51 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun,  6 Dec 2026 16:59:00 +0100 (CET)
Date: Sun, 6 Dec 2026 16:58:50 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: [PATCH] introduce signal_struct->group_leader
Message-ID: <axWGOnzsTXMjcyRj@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

which currently "mirrors" task_struct->group_leader pointers. Once we
change the current users of ->group_leader to use task_group_leader()
we can kill the task_struct->group_leader member.

Not for inclusion, just a draft to get an early review from AI.
I am sure I missed something, I didn't even try to check this patch,
not to mention test it.

Why. task->group_leader points to nowhere if task exits, and people
often use it incorrectly. For example bacct_add_tsk() does

	delta = now_ns - tsk->group_leader->start_time;

and tsk->group_leader can already be freed. With this patch it can do

	scoped_guard (rcu)
		delta = now_ns - task_group_leader(tsk)->start_time;

task_group_leader(tsk) always returns an rcu-safe pointer.

If same_thread_group(tsk, current) == T than this pointer is stable
and can be dereferenced lockless.

Otherwise, it must be dereferenced under rcu/tasklist and its
->usage may be zero if the leader has already exited.

NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
free_task() to ensure that signal->group_leader still has ->cgroups
even if it has alredy exited/reaped but there is another reference
to its sub-thread which keeps ->signal.

Is it fine? In particular in the err paths in copy_process() ?
Is it enough?

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 fs/exec.c                    |  1 +
 include/linux/sched/signal.h |  9 +++++++++
 init/init_task.c             |  1 +
 kernel/fork.c                | 20 ++++++++++++++++----
 4 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..9030fc6919d4 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1015,6 +1015,7 @@ static int de_thread(struct task_struct *tsk)
 		list_replace_rcu(&leader->tasks, &tsk->tasks);
 		list_replace_init(&leader->sibling, &tsk->sibling);
 
+		rcu_assign_pointer(sig->group_leader, tsk);
 		tsk->group_leader = tsk;
 		leader->group_leader = tsk;
 
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 85c71db615e3..357e1b5b22b1 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -99,6 +99,9 @@ struct signal_struct {
 	int			quick_threads;
 	struct list_head	thread_head;
 
+	// rcu-safe but ->usage can be 0
+	struct task_struct      *group_leader;
+
 	wait_queue_head_t	wait_chldexit;	/* for wait4() */
 
 	/* current thread group signal load-balancing target: */
@@ -256,6 +259,12 @@ struct signal_struct {
 						 */
 } __randomize_layout;
 
+static inline struct task_struct *task_group_leader(const struct task_struct *p)
+{
+	// assert same_thread_group() || rcu || tasklist
+	return rcu_dereference_raw(p->signal->group_leader);
+}
+
 /*
  * Bits in flags field of signal_struct.
  */
diff --git a/init/init_task.c b/init/init_task.c
index ce7c2b07d855..7bef6abd6ab2 100644
--- a/init/init_task.c
+++ b/init/init_task.c
@@ -21,6 +21,7 @@
 
 static struct signal_struct init_signals = {
 	.nr_threads	= 1,
+	.group_leader	= &init_task,
 	.thread_head	= LIST_HEAD_INIT(init_task.thread_node),
 	.wait_chldexit	= __WAIT_QUEUE_HEAD_INITIALIZER(init_signals.wait_chldexit),
 	.shared_pending	= {
diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb..127ab96408f8 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -532,6 +532,10 @@ void put_task_stack(struct task_struct *tsk)
 
 void free_task(struct task_struct *tsk)
 {
+	// false if called by bad_fork_free:
+	if (tsk->exit_state)
+		cgroup_task_free(tsk);
+
 #ifdef CONFIG_SECCOMP
 	WARN_ON_ONCE(tsk->seccomp.filter);
 #endif
@@ -775,26 +779,33 @@ static inline void free_signal_struct(struct signal_struct *sig)
 
 static inline void put_signal_struct(struct signal_struct *sig)
 {
-	if (refcount_dec_and_test(&sig->sigcnt))
+	if (refcount_dec_and_test(&sig->sigcnt)) {
+		// can't do this in free_signal_struct()
+		free_task(READ_ONCE(sig->group_leader));
 		free_signal_struct(sig);
+	}
 }
 
 void __put_task_struct(struct task_struct *tsk)
 {
+	bool free;
+
 	WARN_ON(!tsk->exit_state);
 	WARN_ON(refcount_read(&tsk->usage));
 	WARN_ON(tsk == current);
 
 	unwind_task_free(tsk);
 	io_uring_free(tsk);
-	cgroup_task_free(tsk);
 	task_numa_free(tsk, true);
 	security_task_free(tsk);
 	exit_creds(tsk);
 	delayacct_tsk_free(tsk);
-	put_signal_struct(tsk->signal);
 	sched_core_free(tsk);
-	free_task(tsk);
+	// Explain why this check can't be false positive/negative
+	free = rcu_access_pointer(tsk->signal->group_leader) != tsk;
+	put_signal_struct(tsk->signal);
+	if (free)
+		free_task(tsk);
 }
 EXPORT_SYMBOL_GPL(__put_task_struct);
 
@@ -1770,6 +1781,7 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
 	atomic_set(&sig->live, 1);
 	refcount_set(&sig->sigcnt, 1);
 
+	RCU_INIT_POINTER(sig->group_leader, tsk);
 	/* list_add(thread_node, thread_head) without INIT_LIST_HEAD() */
 	sig->thread_head = (struct list_head)LIST_HEAD_INIT(tsk->thread_node);
 	tsk->thread_node = (struct list_head)LIST_HEAD_INIT(sig->thread_head);
-- 
2.55.0


