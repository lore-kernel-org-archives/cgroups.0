Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550350;
	b=ZAhbI5ZXVw6UObptoQ1B7Hr5O1BU+oiJQAw9aDRFgv4fwyThxW6OSx80vZlbTcfOjpJE
	 NOvIDOaAzu/7LmrsZmZMOtGLZYRRQP4ZGQSs8olDNHmD47muIw80k4GeIidn8zXffCR0t
	 7ypAkER3whr1UCYpSpXX6Ouvt/H5VP0ncCW1kBFB4szuJuN+f3a3c1mD7hvP5cV+nyF4T
	 C1w1D7tVRp53wXLTSKtSQqrJwMXIxiLEYRVKplIWSqCQ5sWPz8bLruefEjZXlxor6nTJX
	 YFGcv7tXs4bDcsEfgJJ7Xm9pKLTt5+xLwMs9FbaPatpKh220Em7Fs9vi7ZfjtvkTDFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rNC7ogcw69jAK8PH6pIWBNoOAUvMFpzGwhJRetjKcEE=;
	b=Ty5O8r1qPxn5vk26OvxUMtn4+xj0AvlUHKrQOu/jb4jjFm9Y1WA0YBp13O1K6XHbNNTZ
	 Q2jhRt4Z0BVyzqmDedLL1i1DrmiP1j8/5nxsKncPx4Avjtm6s1Ns3iAjO/LKlA+M3dJaN
	 xwbJoCVYc6j06JcjIaiELL/sLATdKfXuRW6myn15bRLVYtN6yl2A/yfy9kxXkTbBOdFSa
	 xv1+rggzJRItkrluwXsC9cT6I+xQqGq1/W8M4wJqERidnHJwr9VApIXqJArlTx6i1VOWt
	 98SbDKRHmpAmXIbLSE1Z12in7s4IxuhmQ1noioV4GQKIwZ+fRTTAPma6uWg+8JUV0wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jJYPCLPU;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DA760A2602
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DA760A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jJYPCLPU
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-46ac13882ccso1352509fac.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550349; x=1798155149; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNC7ogcw69jAK8PH6pIWBNoOAUvMFpzGwhJRetjKcEE=;
        b=jJYPCLPU6HBUf7jp31/r4jhsn7lGZhTZ0QLmv9+cwZJSSXAiwAni7ETDP/ZVfTbHt9
         jNJCF8foYc29v6vUSB98VaqSW3cvKrYqWXRfiO7eFSTrjkkt6dLZG4TwhLrJMHepNGSD
         1djdJyMHR9qWjwFCQgIiYKOteN4M2wfE6pUpkywuSDy2FkoNGP7Jaj+rGc8ABYckgSCF
         ZOq/l49dzPp1uubrPxMi6HYBDzXS5HU6FRW4oqV+C9ojOkzwXMunkkLm8v/JLGhnGpJM
         2ZCEW6iTDp1BwJi6XcUOkBE9nUhD65hFZOcmroxI353TPtpFKE5m5KSjYe891N13usnd
         GAGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550349; x=1798155149;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rNC7ogcw69jAK8PH6pIWBNoOAUvMFpzGwhJRetjKcEE=;
        b=hQv1bYA0lENqjs2oAsR3i7KcHT2ciA29w/5+mxmNixRujYztKMUVrwNTHS47u4kWxG
         8aA9eipidvJcJtWOTqN7Zg2SmCthOdPA89GgXk71o50xwlkU+k+9fG9SsZsPkQjNfhV1
         e8kfBZSBChlks90n/FldFYJIuB2oC/q6+uEq69NXZgctcKwcuUcYLmGMQ41YMNJAZL68
         13Pr1/V1vkzpX4ijRRSCu9kJdqqAkT7jW5K5mTaDeQUBw2Y4uj0UjJNYU0XpP3H5YwPw
         gGUfKrmxMiWdJOfvXTaVVWZ4mk0HM1n8BJPdUqnGto0/Da6faxZelfEY/NTxow9BNubO
         9mHw==
X-Forwarded-Encrypted: i=1; AL+hErH0i5ahzcDaDV0as1HhgoZ+Q252EufCt8fjiMM8h21mE4dgY9HmaQghOffjd2v1Lm7DPQsui2EX@vger.kernel.org
X-Gm-Message-State: AB4q+uG6kD5e56Ohh/2Kkst/1r07R5AvLUSfV9kc6GfHzGbWVHv+9eof
	PmGWiXJoe4tX6Y1Hn0+78sdHf9p2wdhlnAZLhRH8jxbuKkbLsY2a0bOgTmcsWuaVvif5AB6Celr
	G7bqCBoZUJg==
X-Received: from ioof4.prod.google.com ([2002:a5d:8264:0:b0:9eb:3fa6:6257])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:13d6:b0:580:3703:485d
 with SMTP id 5614622812f47-5827233dbf9mr2710911b6e.62.1797550348857; Thu, 17
 Dec 2026 15:32:28 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:35 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <9e445f2f7e5ac740136265f3aa5743f8b783fbdc.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 06/36] mm, bpf: introduce bpf_oom_kill_process()
 BPF kfunc
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Introduce bpf_oom_kill_process() for bpf_oom_ops programs to terminate a chosen
process through oom_kill_process(), preserving the existing path used by the
kernel OOM implementation.

Init/kernel threads (unkillable), tasks protected with OOM_SCORE_ADJ_MIN, tasks
with no live mm or MMF_OOM_SKIP set, and tasks outside oc->memcg's hierarchy
during a memcg-scoped OOM are rejected in the kernel.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- Add bpf_oom_kill_process to bpf_oom_sleepable_kfuncs.
- Reject in_vfork(p) tasks under task_lock(p) with -EBUSY (matching
  oom_badness()) so killing a vfork child cannot bypass a parent's
  OOM_SCORE_ADJ_MIN protection.

v3 -> v4:
- Guard BPF OOM kfunc block with CONFIG_CGROUP_BPF && CONFIG_MEMCG so
  !CONFIG_MEMCG builds do not fail resolve_btfids.
- Use find_lock_task_mm() and reject tasks with no live mm or
  MMF_OOM_SKIP set (-ESRCH) in addition to oom_unkillable_task() and
  OOM_SCORE_ADJ_MIN checks.
- Add mem_cgroup_task_in_hierarchy() and reject tasks outside oc->memcg
  with -EINVAL during memcg-scoped OOMs.
- Fix bpf_oom_kfunc_filter() to check btf_id_set8_contains() and use
  default-deny so BPF_PROG_TYPE_EXT (freplace) on non-OOM struct_ops
  cannot bypass the filter.

v3: https://lore.kernel.org/all/20260127024421.494929-9-roman.gushchin@linux.dev/
---
 include/linux/memcontrol.h |  20 +++++++
 mm/bpf_oom.c               |   1 +
 mm/oom_kill.c              | 112 +++++++++++++++++++++++++++++++++++++
 3 files changed, 133 insertions(+)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 69e1bcc67c58..bc30d7baecd7 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -892,6 +892,20 @@ static inline bool mem_cgroup_is_descendant(const struct mem_cgroup *memcg,
 	return cgroup_is_descendant(memcg->css.cgroup, root->css.cgroup);
 }
 
+static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
+						const struct mem_cgroup *origin)
+{
+	struct mem_cgroup *memcg;
+	bool ret = false;
+
+	rcu_read_lock();
+	memcg = mem_cgroup_from_task(task);
+	if (memcg)
+		ret = mem_cgroup_is_descendant(memcg, origin);
+	rcu_read_unlock();
+	return ret;
+}
+
 static inline bool mm_match_cgroup(struct mm_struct *mm,
 				   const struct mem_cgroup *memcg)
 {
@@ -1513,6 +1527,12 @@ static inline u64 cgroup_id_from_mm(struct mm_struct *mm)
 
 static inline void mem_cgroup_flush_workqueue(void) { }
 
+static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
+						const struct mem_cgroup *origin)
+{
+	return true;
+}
+
 static inline int mem_cgroup_init(void) { return 0; }
 #endif /* CONFIG_MEMCG */
 
diff --git a/mm/bpf_oom.c b/mm/bpf_oom.c
index 947fa39aa4ef..5ae6c10caef8 100644
--- a/mm/bpf_oom.c
+++ b/mm/bpf_oom.c
@@ -128,6 +128,7 @@ static bool bpf_oom_ops_is_valid_access(int off, int size,
  */
 BTF_SET_START(bpf_oom_sleepable_kfuncs)
 BTF_ID(func, bpf_mem_cgroup_flush_stats)
+BTF_ID(func, bpf_oom_kill_process)
 BTF_SET_END(bpf_oom_sleepable_kfuncs)
 
 static bool bpf_oom_is_kfunc_allowed(const struct bpf_prog *prog,
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index fa9088c965b6..438e440486be 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1258,3 +1258,115 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, unsigned int, flags)
 	return -ENOSYS;
 #endif /* CONFIG_MMU */
 }
+
+#if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
+
+__bpf_kfunc_start_defs();
+/**
+ * bpf_oom_kill_process() - Terminate a process via the kernel OOM handler
+ * @oc: pointer to oom_control structure describing the OOM context
+ * @task: task to be terminated
+ * @message__str: reason string logged in the OOM report
+ *
+ * Terminate @task using the kernel OOM machinery: emit the OOM report,
+ * update memcg OOM events, trigger asynchronous OOM memory reclamation,
+ * and honor memory.oom.group recursive behavior.
+ *
+ * Kernel-enforced safety constraints:
+ * - Tasks exempt via oom_unkillable_task() (init and kernel threads) are
+ *   rejected with -EPERM.
+ * - Tasks with oom_score_adj == OOM_SCORE_ADJ_MIN (-1000), or tasks
+ *   outside @oc->memcg's subtree during a memcg-scoped OOM, are rejected
+ *   with -EINVAL.
+ * - Tasks with no live mm or with MMF_OOM_SKIP set return -ESRCH.
+ * - Tasks currently in vfork() (in_vfork()) return -EBUSY.
+ *
+ * Return: 0 on success, or a negative errno on failure.
+ */
+__bpf_kfunc int bpf_oom_kill_process(struct oom_control *oc,
+				     struct task_struct *task,
+				     const char *message__str)
+{
+	struct task_struct *p;
+
+	if (oom_unkillable_task(task))
+		return -EPERM;
+
+	p = find_lock_task_mm(task);
+	if (!p)
+		return -ESRCH;
+
+	if (oc->memcg &&
+	    (!mem_cgroup_task_in_hierarchy(p, oc->memcg) ||
+	     !mm_match_cgroup(p->mm, oc->memcg))) {
+		task_unlock(p);
+		return -EINVAL;
+	}
+
+	if (p->signal->oom_score_adj == OOM_SCORE_ADJ_MIN) {
+		task_unlock(p);
+		return -EINVAL;
+	}
+
+	if (mm_flags_test(MMF_OOM_SKIP, p->mm)) {
+		task_unlock(p);
+		return -ESRCH;
+	}
+
+	if (in_vfork(p)) {
+		task_unlock(p);
+		return -EBUSY;
+	}
+
+	/* paired with put_task_struct() in oom_kill_process() */
+	get_task_struct(p);
+	task_unlock(p);
+
+	oc->chosen = p;
+	oom_kill_process(oc, message__str);
+	oc->chosen = NULL;
+
+	return 0;
+}
+
+__bpf_kfunc_end_defs();
+
+BTF_KFUNCS_START(bpf_oom_kfuncs)
+BTF_ID_FLAGS(func, bpf_oom_kill_process, KF_SLEEPABLE)
+BTF_KFUNCS_END(bpf_oom_kfuncs)
+
+BTF_ID_LIST_SINGLE(bpf_oom_ops_ids, struct, bpf_oom_ops)
+
+static int bpf_oom_kfunc_filter(const struct bpf_prog *prog, u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_oom_kfuncs, kfunc_id))
+		return 0;
+
+	if (prog->type == BPF_PROG_TYPE_STRUCT_OPS &&
+	    bpf_oom_ops_ids[0] &&
+	    prog->aux->attach_btf_id == bpf_oom_ops_ids[0])
+		return 0;
+
+	return -EACCES;
+}
+
+static const struct btf_kfunc_id_set bpf_oom_kfunc_set = {
+	.owner		= THIS_MODULE,
+	.set		= &bpf_oom_kfuncs,
+	.filter		= bpf_oom_kfunc_filter,
+};
+
+static int __init bpf_oom_init(void)
+{
+	int err;
+
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
+					&bpf_oom_kfunc_set);
+	if (err)
+		pr_warn("error while registering bpf oom kfuncs: %d\n", err);
+
+	return err;
+}
+late_initcall(bpf_oom_init);
+
+#endif /* CONFIG_CGROUP_BPF && CONFIG_MEMCG */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

