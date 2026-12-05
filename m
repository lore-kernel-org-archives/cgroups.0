Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476409;
	b=VXdCrUZAFQ9SiVJQB9DzKZV3QXPGiQZtHrZ28MSRhRmRYcWITcAlcQUk/z0PFCZvnXwu
	 gx/0XyeYh5GV7eg8HLqwXKjYEVqgfqbBrHeWQHqT4lvBJ+agOzag+BeS84Jbj6yzKCfMI
	 anpqWaJGKzHInVP+mjlABW82uqyzpsdeYFx/Hv8h1zlCex2KAb3okFXN0E7VAzs/K3GWS
	 sC/p4wGap8D6g6+NBcPvSHOR/ubo2yEgtHwcgPc4fHPRYlfZyEV3RVzzjtoXi8pQaWFqG
	 3zkAdJDwz1BFxURfCAZm7vvl4dqT6DSk0uV/81+XCsv7hwR4MbMnomQiKFyD/PZej7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476409;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=c2PnDTqfSsgswr4MM01ftaIddS4pYEvFHy97ny4ZdmI=;
	b=fTTKX5xR58AZohTggssuz8Gw85WECPYZgOE3Amv3rTWZcbHQLjqhCDfxrH144FAE6xp7
	 2BJidGCi5vekxoBvVFBgsT/kulXUsaIQkCV+gvOsZcYsklvibSX7oQfS3f/gGriA9F6ou
	 kYnlNzOxVFrzEvJ+PqmSFadVMNuN2m+ZXBjFcMvrdzlQzcC+D9usV/BvMvYb0/6RCk874
	 qPozsv+K2Wa/Io/Av401jezVgoiFruciZTOCNapwEs5xUwm6HNPizobhcm8euGV7dxIPo
	 N57EYuUfn4bHXUOv4evO/UdcHIX2a9A5AuOKe+Ysmz859Ljwx+nZqNLReCZaakr2Gfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TFyHIG/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EF2606A336;
	Sat,  5 Dec 2026 13:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFyHIG/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3401F00A13;
	Sat,  5 Dec 2026 13:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476408;
	bh=c2PnDTqfSsgswr4MM01ftaIddS4pYEvFHy97ny4ZdmI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TFyHIG/jkDIROilbLmkxtiBYOf01B0UjC6qQWnT/QMimBlUGNrbm1BLPD0DNKkqrg
	 Tsa5vTC6sCZN6FrIIl1tUHpdc5gCF2MiS25zjyIZIEi9vK9CIPm8VfTPCQtVOqdu4f
	 BJbIwpJib3zJYR59LfPbNIzqNdM1Byio2ovtYkyKnAMYDiH/vnN4OZZVf0uagmCBc9
	 hPRKHYcTJSfUzoRonN8NaF7E/lBQ49uGKv+jJd6ONEL5N9CFAgYbYHFQG6pVNijEeK
	 ZyxFGgcI9mxtblhsqWBlnyHtbAmrcMddkpdZS7eWTY0Tevp9xApQk9wnnFBzuBRtcH
	 f6Rqb5DjhPAgg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id C918D780043;
	Sat,  5 Dec 2026 08:13:27 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:13:27 -0500
X-ME-Sender: <xms:9w0Ua9mpS_abaGvX2ylT5CETAtFROSj9gIkt8vsuKChP_KBgL1IFgA>
    <xme:9w0Uazoba3Zq_kMfFUUQuZK-PS1T-3MplZnGj7d3Ed4lu4qD67cS02XUHk4gqk2mI
    yHLykw_TrPIvlUCESPAUwwfgmXh3fS-OWJzTBRjBIG48jMbl8fwhznM>
X-ME-Proxy-Cause: dmFkZTErcuvUQGA0ysnhC+JDVbq4DYBXcsKtaCaXXW3m2HqfQAg4+DgNYDgIN2m5ou6I+T
    UwravBWgeifN/83ND+qumHqMPMeBeu93d1CYehru7V9MfJ9IEAvsexPzdkxoHJwYx+j+o5
    abzASuWtN/R8OJ5WeTSptSjXxyfX2jK52Fjv64oqgcPFuWo4Ycg8HT1Ux/dSAwLprp1R1V
    fKpFM0U4RpT1GvhiXviY9aEmbMtCdM2vVtzLkRS1fqsHDWiNpXofNhtHhpsTFeRFi3fMTi
    aq+G6N/tSLvmIuetPvWwnIJOC9l01Y2knoQ4/JFNNHP6t/auyt+ThSJVQmwdPqF8mHqyX9
    qxZdEGhHJnq/86/ZboTyMPAYfoQKuWI4Lx/lpmw6EpWLVZufSE17qFler3Jz2ID8l28XDq
    k4bw9fOClEeYgEH4I+iYbtjbLDB9P1TJjvCl0wvpXqHDvA+gAyPe5D0g9OMfR+jSN6lWUM
    2TXKHmrAq2O/Bt4SRy9lClJNBzeTD014G0kcZsBEGTzBzCHXNxju6IWXQjB8l8YCSzF09E
    +v3hNme2yipS9MOF77+W80HbaTpxCKdLKeKMqc/cIeZ3q/PL6JWLJnGao8wBscnFilpg8+
    mGoanLH8NuoPP33lXhGmIb+RH5iZWT1JVFsUdg0zO2xP4oqfxB0NJRAbEOVA
X-ME-Proxy: <xmx:9w0Ua0L2LrJv668Lm6lL9ziVWD8z9FO-X6PxZdM2bMzLA8byufzlSg>
    <xmx:9w0Ua8-VKaeHcoUy8qyWdND_YBh2_3f3mmRDTMrAXtB8ECBukOlsbg>
    <xmx:9w0Ua7p99SfV0L40qn_qFU4X_BM3rx2AYB1UkIe7eJHDBXXSHQrExQ>
    <xmx:9w0Ua6_ZZpCyNXi25UeE1k_03ndmovlfgN22wSF6RpEqA6O8duz7jQ>
    <xmx:9w0Ua0Thf68iHaZeBUemKqem83uWGTIM2z6ItmVko1Egv0flTdOBNT-M>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 92542F60088; Sat,  5 Dec 2026 08:13:27 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:13:06 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-9-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [RFC PATCH v2 8/8] signal: move group_leader into signal_struct
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

release_task() makes a thread look like its own group leader to BPF
programs.

All threads of a process have the same leader, but each task_struct has its
own pointer to it. The leader can be freed while somebody still holds the
thread, so release_task() has to reset the thread's pointer.

The fix used here is to share one pointer in signal_struct, as Oleg
Nesterov suggested, and to point it at init_task when the leader's last
reference is dropped. A task now keeps its signal_struct until it's freed.

BPF programs that read task->group_leader no longer load. They have to read
task->signal->group_leader instead.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 Documentation/bpf/kfuncs.rst                  |  2 +-
 fs/exec.c                                     |  3 +-
 include/linux/sched.h                         |  1 -
 include/linux/sched/signal.h                  |  7 +-
 include/linux/sched/task.h                    | 36 +---------
 init/init_task.c                              |  3 +-
 kernel/bpf/task_iter.c                        |  9 ++-
 kernel/bpf/verifier.c                         |  5 ++
 kernel/exit.c                                 |  2 +-
 kernel/fork.c                                 | 70 +++++++++++++------
 kernel/sys.c                                  |  6 +-
 tools/bpf/bpftool/skeleton/pid_iter.bpf.c     | 25 ++++++-
 .../selftests/bpf/progs/rcu_read_lock.c       |  4 +-
 .../selftests/bpf/progs/task_kfunc_success.c  |  4 +-
 .../bpf/progs/test_core_reloc_kernel.c        | 47 +++++++------
 .../test.d/dynevent/btf_typecast_accepted.tc  |  4 +-
 16 files changed, 132 insertions(+), 96 deletions(-)

diff --git a/Documentation/bpf/kfuncs.rst b/Documentation/bpf/kfuncs.rst
index 31389dd5c9f6d..2f038d680f0b2 100644
--- a/Documentation/bpf/kfuncs.rst
+++ b/Documentation/bpf/kfuncs.rst
@@ -95,7 +95,7 @@ or
 		const cpumask_t *cpus_ptr;
 		struct css_set __rcu *cgroups;
 		struct task_struct __rcu *real_parent;
-		struct task_struct *group_leader;
+		struct signal_struct *signal;
 	};
 
 In other words, you must:
diff --git a/fs/exec.c b/fs/exec.c
index 3bae1a6dc62c3..883b98da1b21f 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1015,8 +1015,7 @@ static int de_thread(struct task_struct *tsk)
 		list_replace_rcu(&leader->tasks, &tsk->tasks);
 		list_replace_init(&leader->sibling, &tsk->sibling);
 
-		tsk->group_leader = tsk;
-		leader->group_leader = tsk;
+		WRITE_ONCE(sig->group_leader, tsk);
 
 		tsk->exit_signal = SIGCHLD;
 		leader->exit_signal = -1;
diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d78555..0254da6ae6199 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1104,7 +1104,6 @@ struct task_struct {
 	 */
 	struct list_head		children;
 	struct list_head		sibling;
-	struct task_struct		*group_leader;
 
 	/*
 	 * 'ptraced' is the list of tasks this task is using ptrace() on.
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 802e264c323d3..c99459531c0c4 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -99,6 +99,9 @@ struct signal_struct {
 	int			quick_threads;
 	struct list_head	thread_head;
 
+	/* See task_group_leader(). It's init_task once the leader is gone. */
+	struct task_struct	*group_leader;
+
 	wait_queue_head_t	wait_chldexit;	/* for wait4() */
 
 	/* current thread group signal load-balancing target: */
@@ -664,7 +667,7 @@ extern bool current_is_single_threaded(void);
 
 /*
  * Needs tasklist/siglock, otherwise next_thread(t) may never reach g
- * after t or g has been released. Use for_each_thread() under RCU.
+ * after g has been released. Use for_each_thread() under RCU.
  */
 #define while_each_thread(g, t) \
 	while ((t = next_thread(t)) != g)
@@ -757,7 +760,7 @@ static inline struct task_struct *task_group_leader(const struct task_struct *p)
 			 !lockdep_tasklist_lock_is_held(),
 			 "another process's leader needs RCU or tasklist_lock");
 
-	return READ_ONCE(p->group_leader);
+	return READ_ONCE(p->signal->group_leader);
 }
 
 static inline
diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
index b30a66748af2c..c581ed2e4b311 100644
--- a/include/linux/sched/task.h
+++ b/include/linux/sched/task.h
@@ -84,11 +84,10 @@ extern void release_task(struct task_struct * p);
  * Nobody updates these pointers if @p isn't in the process tree, but BPF
  * programs can still follow them. So don't leave any that can go stale.
  */
-static inline void reset_parent_and_leader(struct task_struct *p)
+static inline void reset_parents(struct task_struct *p)
 {
 	RCU_INIT_POINTER(p->real_parent, &init_task);
 	RCU_INIT_POINTER(p->parent, &init_task);
-	WRITE_ONCE(p->group_leader, p);
 }
 
 extern int copy_thread(struct task_struct *, const struct kernel_clone_args *);
@@ -134,40 +133,11 @@ static inline struct task_struct *tryget_task_struct(struct task_struct *t)
 }
 
 extern void __put_task_struct(struct task_struct *t);
-extern void __put_task_struct_rcu_cb(struct rcu_head *rhp);
 
 static inline void put_task_struct(struct task_struct *t)
 {
-	if (!refcount_dec_and_test(&t->usage))
-		return;
-
-	/*
-	 * Under PREEMPT_RT, we can't call __put_task_struct
-	 * in atomic context because it will indirectly
-	 * acquire sleeping locks. The same is true if the
-	 * current process has a mutex enqueued (blocked on
-	 * a PI chain).
-	 *
-	 * In !RT, it is always safe to call __put_task_struct().
-	 * Though, in order to simplify the code, resort to the
-	 * deferred call too.
-	 *
-	 * call_rcu() will schedule __put_task_struct_rcu_cb()
-	 * to be called in process context.
-	 *
-	 * __put_task_struct() is called when
-	 * refcount_dec_and_test(&t->usage) succeeds.
-	 *
-	 * This means that it can't "conflict" with
-	 * put_task_struct_rcu_user() which abuses ->rcu the same
-	 * way; rcu_users has a reference so task->usage can't be
-	 * zero after rcu_users 1 -> 0 transition.
-	 *
-	 * delayed_free_task() also uses ->rcu, but it is only called
-	 * when it fails to fork a process. Therefore, there is no
-	 * way it can conflict with __put_task_struct().
-	 */
-	call_rcu(&t->rcu, __put_task_struct_rcu_cb);
+	if (refcount_dec_and_test(&t->usage))
+		__put_task_struct(t);
 }
 
 DEFINE_FREE(put_task, struct task_struct *, if (_T) put_task_struct(_T))
diff --git a/init/init_task.c b/init/init_task.c
index ce7c2b07d855d..03b86a4fb5efc 100644
--- a/init/init_task.c
+++ b/init/init_task.c
@@ -20,8 +20,10 @@
 #include <linux/uaccess.h>
 
 static struct signal_struct init_signals = {
+	.sigcnt		= REFCOUNT_INIT(1),
 	.nr_threads	= 1,
 	.thread_head	= LIST_HEAD_INIT(init_task.thread_node),
+	.group_leader	= &init_task,
 	.wait_chldexit	= __WAIT_QUEUE_HEAD_INITIALIZER(init_signals.wait_chldexit),
 	.shared_pending	= {
 		.list = LIST_HEAD_INIT(init_signals.shared_pending.list),
@@ -158,7 +160,6 @@ struct task_struct init_task __aligned(L1_CACHE_BYTES) = {
 	.parent		= &init_task,
 	.children	= LIST_HEAD_INIT(init_task.children),
 	.sibling	= LIST_HEAD_INIT(init_task.sibling),
-	.group_leader	= &init_task,
 	RCU_POINTER_INITIALIZER(real_cred, &init_cred),
 	.cred		= &init_cred,
 	.comm		= INIT_TASK_COMM,
diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index b17c5f9a50d4e..f4e15517ad35d 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -904,7 +904,13 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
 	if (!kit->data)
 		return -ENOMEM;
 
-	kit->data->task = get_task_struct(task);
+	/* Programs can still reach a group leader whose refcount is zero. */
+	kit->data->task = tryget_task_struct(task);
+	if (!kit->data->task) {
+		err = -ENOENT;
+		goto err_free_iter;
+	}
+
 	/*
 	 * Safely read task->mm and acquire an mm reference.
 	 *
@@ -935,6 +941,7 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_iter_task_vma *it,
 
 err_cleanup_iter:
 	put_task_struct(kit->data->task);
+err_free_iter:
 	bpf_mem_free(&bpf_global_ma, kit->data);
 	/* NULL kit->data signals failed bpf_iter_task_vma initialization */
 	kit->data = NULL;
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 85fec1f389277..5f7f7f35b3c68 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6521,6 +6521,10 @@ BTF_TYPE_SAFE_RCU(struct task_struct) {
 	const cpumask_t *cpus_ptr;
 	struct css_set __rcu *cgroups;
 	struct task_struct __rcu *real_parent;
+	struct signal_struct *signal;
+};
+
+BTF_TYPE_SAFE_RCU(struct signal_struct) {
 	struct task_struct *group_leader;
 };
 
@@ -6618,6 +6622,7 @@ static bool type_is_rcu(struct bpf_verifier_env *env,
 			const char *field_name, u32 btf_id)
 {
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_RCU(struct task_struct));
+	BTF_TYPE_EMIT(BTF_TYPE_SAFE_RCU(struct signal_struct));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_RCU(struct cgroup));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_RCU(struct css_set));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_RCU(struct cgroup_subsys_state));
diff --git a/kernel/exit.c b/kernel/exit.c
index 5046360b8a6a4..b8328d87d406c 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -288,7 +288,7 @@ void release_task(struct task_struct *p)
 			leader->exit_state = EXIT_DEAD;
 	}
 
-	reset_parent_and_leader(p);
+	reset_parents(p);
 	write_unlock_irq(&tasklist_lock);
 	proc_flush_pid(thread_pid);
 	put_pid(thread_pid);
diff --git a/kernel/fork.c b/kernel/fork.c
index ff0e367b2a81d..f5e01ab4ff3a1 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -530,6 +530,8 @@ void put_task_stack(struct task_struct *tsk)
 }
 #endif
 
+static void put_signal_struct(struct signal_struct *sig);
+
 void free_task(struct task_struct *tsk)
 {
 #ifdef CONFIG_SECCOMP
@@ -559,6 +561,8 @@ void free_task(struct task_struct *tsk)
 		free_kthread_struct(tsk);
 	bpf_task_storage_free(tsk);
 	put_task_exec_state(rcu_access_pointer(tsk->exec_state));
+	/* Not earlier, as BPF programs can follow ->signal until here. */
+	put_signal_struct(tsk->signal);
 	free_task_struct(tsk);
 }
 EXPORT_SYMBOL(free_task);
@@ -773,14 +777,16 @@ static inline void free_signal_struct(struct signal_struct *sig)
 	kmem_cache_free(signal_cachep, sig);
 }
 
-static inline void put_signal_struct(struct signal_struct *sig)
+static void put_signal_struct(struct signal_struct *sig)
 {
 	if (refcount_dec_and_test(&sig->sigcnt))
 		free_signal_struct(sig);
 }
 
-void __put_task_struct(struct task_struct *tsk)
+static void __put_task_struct_rcu_cb(struct rcu_head *rhp)
 {
+	struct task_struct *tsk = container_of(rhp, struct task_struct, rcu);
+
 	WARN_ON(!tsk->exit_state);
 	WARN_ON(refcount_read(&tsk->usage));
 	WARN_ON(tsk == current);
@@ -792,19 +798,44 @@ void __put_task_struct(struct task_struct *tsk)
 	security_task_free(tsk);
 	exit_creds(tsk);
 	delayacct_tsk_free(tsk);
-	put_signal_struct(tsk->signal);
 	sched_core_free(tsk);
 	free_task(tsk);
 }
-EXPORT_SYMBOL_GPL(__put_task_struct);
 
-void __put_task_struct_rcu_cb(struct rcu_head *rhp)
+/* The last reference to @tsk is gone. */
+void __put_task_struct(struct task_struct *tsk)
 {
-	struct task_struct *task = container_of(rhp, struct task_struct, rcu);
+	struct signal_struct *sig = tsk->signal;
+
+	/*
+	 * Somebody can still hold another thread of the group, and follow the
+	 * pointer under RCU. So reset it a grace period before the leader is
+	 * freed. It can't be NULL, as BPF programs don't check for that.
+	 */
+	if (READ_ONCE(sig->group_leader) == tsk)
+		WRITE_ONCE(sig->group_leader, &init_task);
 
-	__put_task_struct(task);
+	/*
+	 * Under PREEMPT_RT, the task can't be freed in atomic
+	 * context because that will indirectly acquire sleeping
+	 * locks. The same is true if the current process has a
+	 * mutex enqueued (blocked on a PI chain).
+	 *
+	 * call_rcu() will schedule __put_task_struct_rcu_cb()
+	 * to be called in process context.
+	 *
+	 * This can't "conflict" with put_task_struct_rcu_user()
+	 * which abuses ->rcu the same way; rcu_users has a
+	 * reference so task->usage can't be zero after rcu_users
+	 * 1 -> 0 transition.
+	 *
+	 * delayed_free_task() also uses ->rcu, but it is only called
+	 * when it fails to fork a process. Therefore, there is no
+	 * way it can conflict with this.
+	 */
+	call_rcu(&tsk->rcu, __put_task_struct_rcu_cb);
 }
-EXPORT_SYMBOL_GPL(__put_task_struct_rcu_cb);
+EXPORT_SYMBOL_GPL(__put_task_struct);
 
 void __init __weak arch_task_cache_init(void) { }
 
@@ -964,6 +995,8 @@ static struct task_struct *dup_task_struct(struct task_struct *orig, int node)
 #endif
 
 	RCU_INIT_POINTER(tsk->exec_state, NULL);
+	/* free_task() drops it, even if the fork fails. */
+	refcount_inc(&tsk->signal->sigcnt);
 
 	setup_thread_stack(tsk, orig);
 	clear_user_return_notifier(tsk);
@@ -1769,10 +1802,12 @@ static int copy_signal(u64 clone_flags, struct task_struct *tsk)
 		return 0;
 
 	sig = kmem_cache_zalloc(signal_cachep, GFP_KERNEL);
-	tsk->signal = sig;
 	if (!sig)
 		return -ENOMEM;
 
+	sig->group_leader = tsk;
+	put_signal_struct(tsk->signal);
+	tsk->signal = sig;
 	sig->nr_threads = 1;
 	sig->quick_threads = 1;
 	atomic_set(&sig->live, 1);
@@ -2335,7 +2370,7 @@ __latent_entropy struct task_struct *copy_process(
 		goto bad_fork_cleanup_sighand;
 	retval = copy_mm(clone_flags, p);
 	if (retval)
-		goto bad_fork_cleanup_signal;
+		goto bad_fork_cleanup_sighand;
 	retval = user_events_fork(p, clone_flags);
 	if (retval)
 		goto bad_fork_cleanup_mm;
@@ -2412,13 +2447,10 @@ __latent_entropy struct task_struct *copy_process(
 
 	/* ok, now we should be set up.. */
 	p->pid = pid_nr(pid);
-	if (clone_flags & CLONE_THREAD) {
-		p->group_leader = current->group_leader;
+	if (clone_flags & CLONE_THREAD)
 		p->tgid = current->tgid;
-	} else {
-		p->group_leader = p;
+	else
 		p->tgid = p->pid;
-	}
 
 	p->nr_dirtied = 0;
 	p->nr_dirtied_pause = 128 >> (PAGE_SHIFT - 10);
@@ -2583,7 +2615,6 @@ __latent_entropy struct task_struct *copy_process(
 			current->signal->nr_threads++;
 			current->signal->quick_threads++;
 			atomic_inc(&current->signal->live);
-			refcount_inc(&current->signal->sigcnt);
 			task_join_group_stop(p);
 			list_add_tail_rcu(&p->thread_node,
 					  &p->signal->thread_head);
@@ -2651,9 +2682,6 @@ __latent_entropy struct task_struct *copy_process(
 		mm_clear_owner(mm, p);
 		mmput(mm);
 	}
-bad_fork_cleanup_signal:
-	if (!(clone_flags & CLONE_THREAD))
-		free_signal_struct(p->signal);
 bad_fork_cleanup_sighand:
 	__cleanup_sighand(p->sighand);
 bad_fork_cleanup_fs:
@@ -2689,7 +2717,7 @@ __latent_entropy struct task_struct *copy_process(
 	 */
 	p->mm = NULL;
 	/* current can exit before p is freed. */
-	reset_parent_and_leader(p);
+	reset_parents(p);
 	WRITE_ONCE(p->__state, TASK_DEAD);
 	exit_task_stack_account(p);
 	put_task_stack(p);
@@ -2730,7 +2758,7 @@ struct task_struct * __init fork_idle(int cpu)
 
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
-		reset_parent_and_leader(task);
+		reset_parents(task);
 		init_idle_pids(task);
 		init_idle(task, cpu);
 	}
diff --git a/kernel/sys.c b/kernel/sys.c
index bfa0a7b5420e7..15919d7a20498 100644
--- a/kernel/sys.c
+++ b/kernel/sys.c
@@ -1764,11 +1764,11 @@ SYSCALL_DEFINE4(prlimit64, pid_t, pid, unsigned int, resource,
 	get_task_struct(tsk);
 	rcu_read_unlock();
 
-	need_tasklist = tsk != current;
+	need_tasklist = !same_thread_group(tsk, current);
 	if (need_tasklist) {
 		/*
-		 * Ensure we can't race with release_task() or de_thread(),
-		 * so tsk->group_leader can't be freed or changed until
+		 * Ensure we can't race with group exit or de_thread(),
+		 * so tsk's group leader can't be freed or changed until
 		 * read_unlock(tasklist_lock) below.
 		 */
 		read_lock(&tasklist_lock);
diff --git a/tools/bpf/bpftool/skeleton/pid_iter.bpf.c b/tools/bpf/bpftool/skeleton/pid_iter.bpf.c
index 948dde25034ef..97aabb93cc6fe 100644
--- a/tools/bpf/bpftool/skeleton/pid_iter.bpf.c
+++ b/tools/bpf/bpftool/skeleton/pid_iter.bpf.c
@@ -28,6 +28,19 @@ enum bpf_link_type___local {
 	BPF_LINK_TYPE_PERF_EVENT___local = 7,
 };
 
+/* group_leader is in signal_struct, and was in task_struct before. */
+struct signal_struct___local {
+	struct task_struct *group_leader;
+} __attribute__((preserve_access_index));
+
+struct task_struct___local {
+	struct signal_struct___local *signal;
+} __attribute__((preserve_access_index));
+
+struct task_struct___old {
+	struct task_struct *group_leader;
+} __attribute__((preserve_access_index));
+
 extern const void bpf_link_fops __ksym;
 extern const void bpf_link_fops_poll __ksym __weak;
 extern const void bpf_map_fops __ksym;
@@ -63,6 +76,16 @@ static __u64 get_bpf_cookie(struct bpf_link *link)
 	return BPF_CORE_READ(event, bpf_cookie);
 }
 
+static __always_inline struct task_struct *get_group_leader(void *task)
+{
+	struct task_struct___local *new = task;
+	struct task_struct___old *old = task;
+
+	if (bpf_core_field_exists(old->group_leader))
+		return BPF_CORE_READ(old, group_leader);
+	return BPF_CORE_READ(new, signal, group_leader);
+}
+
 SEC("iter/task_file")
 int iter(struct bpf_iter__task_file *ctx)
 {
@@ -115,7 +138,7 @@ int iter(struct bpf_iter__task_file *ctx)
 	}
 
 	bpf_probe_read_kernel_str(&e.comm, sizeof(e.comm),
-				  task->group_leader->comm);
+				  get_group_leader(task)->comm);
 	bpf_seq_write(ctx->meta->seq, &e, sizeof(e));
 
 	return 0;
diff --git a/tools/testing/selftests/bpf/progs/rcu_read_lock.c b/tools/testing/selftests/bpf/progs/rcu_read_lock.c
index cdb255addbc30..e17b287b6c60c 100644
--- a/tools/testing/selftests/bpf/progs/rcu_read_lock.c
+++ b/tools/testing/selftests/bpf/progs/rcu_read_lock.c
@@ -335,8 +335,8 @@ int task_trusted_non_rcuptr(void *ctx)
 
 	task = bpf_get_current_task_btf();
 	bpf_rcu_read_lock();
-	/* the pointer group_leader is explicitly marked as trusted */
-	group_leader = task->real_parent->group_leader;
+	/* the pointers signal and group_leader are explicitly marked as trusted */
+	group_leader = task->real_parent->signal->group_leader;
 	(void)bpf_task_storage_get(&map_a, group_leader, 0, 0);
 	bpf_rcu_read_unlock();
 	return 0;
diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_success.c b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
index 6545b124dee14..7d14f0aac13a1 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_success.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_success.c
@@ -356,8 +356,8 @@ int BPF_PROG(task_kfunc_acquire_trusted_walked, struct task_struct *task, u64 cl
 {
 	struct task_struct *acquired;
 
-	/* task->group_leader is listed as a trusted, non-NULL field of task struct. */
-	acquired = bpf_task_acquire(task->group_leader);
+	/* signal and group_leader are listed as trusted, non-NULL fields. */
+	acquired = bpf_task_acquire(task->signal->group_leader);
 	if (acquired)
 		bpf_task_release(acquired);
 	else
diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
index ee4a601dcb066..118cc4f7208b1 100644
--- a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
+++ b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
@@ -24,11 +24,15 @@ struct core_reloc_kernel_output {
 	bool local_task_struct_matches;
 };
 
+struct signal_struct {
+	struct task_struct *group_leader;
+};
+
 struct task_struct {
 	int pid;
 	int tgid;
 	char comm[16];
-	struct task_struct *group_leader;
+	struct signal_struct *signal;
 };
 
 struct mm_struct___wrong {
@@ -54,13 +58,17 @@ int test_core_kernel(void *ctx)
 	struct core_reloc_kernel_output *out = (void *)&data.out;
 	uint64_t pid_tgid = bpf_get_current_pid_tgid();
 	int32_t real_tgid = (int32_t)pid_tgid;
+	struct task_struct *leader;
+	struct signal_struct *sig;
 	int pid, tgid;
 
 	if (data.my_pid_tgid != pid_tgid)
 		return 0;
 
 	if (CORE_READ(&pid, &task->pid) ||
-	    CORE_READ(&tgid, &task->tgid))
+	    CORE_READ(&tgid, &task->tgid) ||
+	    CORE_READ(&sig, &task->signal) ||
+	    CORE_READ(&leader, &sig->group_leader))
 		return 1;
 
 	/* validate pid + tgid matches */
@@ -70,42 +78,35 @@ int test_core_kernel(void *ctx)
 	out->valid[1] = BPF_CORE_READ(task,
 				      tgid) == real_tgid;
 	out->valid[2] = BPF_CORE_READ(task,
-				      group_leader,
-				      tgid) == real_tgid;
+				      signal, group_leader) == leader;
 	out->valid[3] = BPF_CORE_READ(task,
-				      group_leader, group_leader,
+				      signal, group_leader,
 				      tgid) == real_tgid;
 	out->valid[4] = BPF_CORE_READ(task,
-				      group_leader, group_leader, group_leader,
-				      tgid) == real_tgid;
+				      signal, group_leader, signal, group_leader) == leader;
 	out->valid[5] = BPF_CORE_READ(task,
-				      group_leader, group_leader, group_leader,
-				      group_leader,
+				      signal, group_leader, signal, group_leader,
 				      tgid) == real_tgid;
 	out->valid[6] = BPF_CORE_READ(task,
-				      group_leader, group_leader, group_leader,
-				      group_leader, group_leader,
-				      tgid) == real_tgid;
+				      signal, group_leader, signal, group_leader,
+				      signal, group_leader) == leader;
 	out->valid[7] = BPF_CORE_READ(task,
-				      group_leader, group_leader, group_leader,
-				      group_leader, group_leader, group_leader,
+				      signal, group_leader, signal, group_leader,
+				      signal, group_leader,
 				      tgid) == real_tgid;
 	out->valid[8] = BPF_CORE_READ(task,
-				      group_leader, group_leader, group_leader,
-				      group_leader, group_leader, group_leader,
-				      group_leader,
-				      tgid) == real_tgid;
+				      signal, group_leader, signal, group_leader,
+				      signal, group_leader, signal, group_leader) == leader;
 	out->valid[9] = BPF_CORE_READ(task,
-				      group_leader, group_leader, group_leader,
-				      group_leader, group_leader, group_leader,
-				      group_leader, group_leader,
+				      signal, group_leader, signal, group_leader,
+				      signal, group_leader, signal, group_leader,
 				      tgid) == real_tgid;
 
 	/* test BPF_CORE_READ_STR_INTO() returns correct code and contents */
 	out->comm_len = BPF_CORE_READ_STR_INTO(
 		&out->comm, task,
-		group_leader, group_leader, group_leader, group_leader,
-		group_leader, group_leader, group_leader, group_leader,
+		signal, group_leader, signal, group_leader,
+		signal, group_leader, signal, group_leader,
 		comm);
 
 	out->local_task_struct_matches = bpf_core_type_matches(struct task_struct___local);
diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc b/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
index dd5552727054c..7c8483ab7df23 100644
--- a/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
+++ b/tools/testing/selftests/ftrace/test.d/dynevent/btf_typecast_accepted.tc
@@ -39,7 +39,7 @@ if [ "$FPROBES" ] ; then
   # 6. Test $current variable support on fprobe
   echo 'f:fpevent6 vfs_read pid=$current->pid' >> dynamic_events
   echo 'f:fpevent7 vfs_read pid=(task_struct)$current->pid' >> dynamic_events
-  echo 'f:fpevent8 vfs_read pid=(task_struct,group_leader)$current->pid' >> dynamic_events
+  echo 'f:fpevent8 vfs_read pid=(task_struct,real_parent)$current->pid' >> dynamic_events
 
   # Test this_cpu_read and this_cpu_ptr on fprobe
   echo 'f:fpevent9 sample_timer_cb name=(foo_timer_data,timer)t->name:string count=this_cpu_read((foo_timer_data,timer)t->counter)' >> dynamic_events
@@ -60,7 +60,7 @@ if [ "$KPROBES" ] ; then
   # 12. Test $current variable support on kprobe
   echo 'p:kpevent6 vfs_read pid=$current->pid' >> dynamic_events
   echo 'p:kpevent7 vfs_read pid=(task_struct)$current->pid' >> dynamic_events
-  echo 'p:kpevent8 vfs_read pid=(task_struct,group_leader)$current->pid' >> dynamic_events
+  echo 'p:kpevent8 vfs_read pid=(task_struct,real_parent)$current->pid' >> dynamic_events
 
   # Test this_cpu_read and this_cpu_ptr on kprobe
   echo 'p:kpevent9 sample_timer_cb name=(foo_timer_data,timer)t->name:string count=this_cpu_read((foo_timer_data,timer)t->counter)' >> dynamic_events
