Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841187;
	b=ZgQ2zj8YNgIx5tXnFqkUyNbp1dyPYtJjIrJIH57soS+8idIceKeZAAH45inwY9htoREJ
	 hB/Ev6mZgNMsLtZpGebd1IZs85fGj9Wl7OldZIk/g3C+ITzJtF1zd3rP4M7Z5OTP1rgkR
	 XFl5I8GkaYKmxudsNpgcyW1jXoYNrZpSBMxWr/N4bX97gMIt4owta9WfMACMDEzJj8KhQ
	 zcUV5y3naNSd77X0ik4rnsDrJiLZ9qfLwscG+kPKDR8yEpzIwnX0DKlYL9CmfsR6kuEJJ
	 F0NMuPNhfG346H/DS2NaiprtfkciTjFbar8FYpb+/kSerhHUxaDJ2EaFtU+1F6bsUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xMlhkVnxkq6iwrjh3T2jnvogbe9npgKcGH46tu2xMus=;
	b=3GMIvBpEuMk7XrnlIfCGoJoS6z40v5vP5f+Y/ECbHYGcBSCrdvhar+YV7dzfzq/LuaIF
	 JjP9qQ9IHaVMnRyWUdKUW9SIaqwqLzsPASYD1z0zygJdkws4bQtXl+XheE7ON17Y+6UVq
	 dK6RP7qYKtM+mTp7+eMxNAUuDCZA4q3tp1oOvJa4emV2NNzC+Q8bxPA1pJLas4VC6x24L
	 MB9pkqFPmtWiceiYMa20EcnsMPXt3nHmXfbbld6jSENM9kPvY4elRFwEWoEaCfMzRCloy
	 GRiJCBJJlhVhxoZSFwo3LsOs1V8UGfzfxm237yOHF7u3Y4UPJFQg6ikbdItEZVsRlng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mYXmO9Bj;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7308606A699
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7308606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mYXmO9Bj
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cbf700ddccso995844b6e.0
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 10:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841186; x=1797445986; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMlhkVnxkq6iwrjh3T2jnvogbe9npgKcGH46tu2xMus=;
        b=mYXmO9BjZZijTm37MFs5TRWdq0lnA1jyuwQFKgEKu/57Uf7oowTnbkI3j4xI6Jwnvl
         jG8rqVtWWss9Escm3nQPJm3Qc4mq2LbBLIIPnGjD5Eu6A/1ZK6SM6VsFtWz/6KRA7jJ/
         DNxNQSl3v5bWxUB5uoyNbdDaITefUz825CFACI9uSRX7WP2yDfqFTwzTYr4CWJB41d7o
         ydPXiWGLKoD49/zEJ2orLLSGJYiUB/wt/DlNLaPI2sHm64lLGAxeQWbXK6oD602BolLT
         FYA95uodqjICRAHHaAvKZegZpQCm1NWgolMLjqxzNTO+xT6B6KpGrf0tpOpOjSDs9yEO
         kSew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841186; x=1797445986;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMlhkVnxkq6iwrjh3T2jnvogbe9npgKcGH46tu2xMus=;
        b=I6d/SsHX6dRf44awihDt3xSyzjKDm8Z2s+oXJisSwEJotSACGU/77PRSGNn4WAEdfp
         qRcEzQQWQxD+FUtMrWJnFkTu29Ldzh184EnU/AG/NrgUjwRkkRo8HhaVSHUzuS2cBOWj
         S8dg9c9RWD1jMhTVoh9A6BI0GMwUYb3fAKVGdX+BmfVMdK2IQ7HqSe1CAhfWpvVnlPhO
         P/IMLSBBvfylLg1Sd6BKSuMlswIh1HCxFd06mrXw2NeTK97ciQVuj5D6Dcnoih2l/Jaa
         blQvQFKuF7q/1j3eqpklxlN0KeFh0vrGG6mAEQnzrUdQv2U4tam4YX3fub3+4vC43w8s
         EuZw==
X-Forwarded-Encrypted: i=1; AL+hErH5Ucuzdx/VmmcqRpUi46X3CjtoXjkw2Oju+wk4XBJR2WQhNEOcMmX6hW4vToeg27nJevdoJ5pd@vger.kernel.org
X-Gm-Message-State: AB4q+uFWtOHHN6KnD4TD5GhWncNxBa621fuP56rEYvBEmfspRUzEDPWz
	x3fBus7kE74DtuGuFom2x3dvP7IaQxuTB95GqlG8A8hswMztQMLG9LVhHVMNTGZ8WfJYmHkjHww
	vHj70LXMt2g==
X-Received: from iofm6-n1.prod.google.com ([2002:a05:6602:83c6:10b0:9ea:45a0:994])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:bcd:b0:57f:870e:faf4
 with SMTP id 5614622812f47-57f93faad2dmr2909166b6e.64.1796841185485; Wed, 09
 Dec 2026 10:33:05 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:24 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-6-bgardon@google.com>
Subject: [PATCH bpf-next v5 05/13] mm, bpf: introduce bpf_oom_kill_process()
 BPF kfunc
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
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
 mm/oom_kill.c              | 107 +++++++++++++++++++++++++++++++++++++
 3 files changed, 128 insertions(+)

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
index 94601dedc7b2..b935e7b3aae9 100644
--- a/mm/bpf_oom.c
+++ b/mm/bpf_oom.c
@@ -127,6 +127,7 @@ static bool bpf_oom_ops_is_valid_access(int off, int size,
  */
 BTF_SET_START(bpf_oom_sleepable_kfuncs)
 BTF_ID(func, bpf_mem_cgroup_flush_stats)
+BTF_ID(func, bpf_oom_kill_process)
 BTF_SET_END(bpf_oom_sleepable_kfuncs)
 
 static bool bpf_oom_is_kfunc_allowed(const struct bpf_prog *prog,
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index fa9088c965b6..3d1d11a690b1 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1258,3 +1258,110 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, unsigned int, flags)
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
+	if (oc->memcg && !mem_cgroup_task_in_hierarchy(task, oc->memcg))
+		return -EINVAL;
+
+	p = find_lock_task_mm(task);
+	if (!p)
+		return -ESRCH;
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
2.56.1.987.g2ec0ab4260-goog

