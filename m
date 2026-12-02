Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245466;
	b=F1ETC/sf3R5xSydT2acg45YGJXqe+dQEXnUj7oadoHEvtwdKG8wJnwQKwQRwh5bcNcO0
	 6mvkWn0CMeb04JF4VDhATuvLKay9T0EtZjyJkG33gYrw4GRNoAqxVOJHgem6oSI4PGDU4
	 lJZixrt6BKRACiwJIr+d3hu7SpibhEMcyxChiGFaR7iI9Po56lhkWvqXv9EMbkpCpo7SG
	 qC1bu+7zf4eHWkOj16UutpynKsEy2sDyzStAIy8xyEHxHJn85WWALjVLbtDT+xPMw/x+e
	 ErRW6ogcBvzBvXiGHi4O59SMga6MpPMzDODItpiSsn8MI1LSfhzzXhe4QyQJn8gPEPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=A5Ka8U2+iPWQWdEMIMOVfTjyUwJZkvae3xhEi5vaKBw=;
	b=y6ftv/i61FVEumphJlkyh5M65PqJryaAgEVb4gCgXpdPpgo+Pc7Ksrv5voEVkCKRfj4N
	 sfmzx43r4aqgF/YSZBkFBa0m2eQPBGkOMMtLV8wzr5Kafa5hGv1Rfb58CzCpAFNA0MglX
	 P1OkJAicJVEY3YCALR29Rsox5SSjazongWNYsoQMEqfprkutqH1VNVFv3O/6IwQfuGLu8
	 UPCmgJr1Ir4ZGgwBdzLdzkoaSz1odj9HaKm2Kvqgdntak/FZIIrXjcu1KWgrBr4TGCvxH
	 OdJ/dLtsgjgei95nuBDXczbHmlTXyQ2k7kae8Uqo3IXxDEgtDqzah3vQp7++0Te17Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OjlLBKhP;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856A5606A687
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 21:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856A5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OjlLBKhP
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c7f887ac6bso22876904b6e.3
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 13:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245464; x=1796850264; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5Ka8U2+iPWQWdEMIMOVfTjyUwJZkvae3xhEi5vaKBw=;
        b=OjlLBKhPps8/ICk1bPvcH6RpELdq7bS/Ehatrvvz7ikQnNp1BWNsOPdLisqCtWSVXW
         f+Lpo5F9QrrbSKr7ax8XXUQc8LxlQ4ZeRFBv6Vf9mXswPkU2F2/6RbCZeqhScEHjwl0R
         0xVxxseU8BZp/zWbvKBBnAyiTgpM7fi0utLANzRNSu+/R83W8Z1JlUIFCJmddHuthbEB
         WSc36/ldMyAMBT5neU7pRSmJO6XWIxCvwKuJhj60qdUgl6QdtBXhRbR1nwR7dsp6ures
         JkshaOltgcsFxbfQj+ZN6K9SBSL4V0zTyO46WgeR5XsNvWKbfbQ8gvoJrAnns9Ccb8N6
         U+ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245464; x=1796850264;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5Ka8U2+iPWQWdEMIMOVfTjyUwJZkvae3xhEi5vaKBw=;
        b=SBzF2PsnovBbIj+Ayvsz+SCZ/KEd6gVyyEtBHAZiR5+jclvVAIkDbywhzuWJON35XX
         TNDZWQYfS0WmDBvWlmeY5GZFmkxWP0s+1eqRgZ2nnEZOyspMIiL2O/3qtp5N1MLKmPTS
         XJVwUAGE+dwS9wL/5s0DNpowGIxQgfzuDAm6cdSPnYw7wSj/Sj7L+Tqkx8ctkrGrtAGq
         bBm94uwoAv00B4vrPGH6wl8TsjOhl4dR8T2FIjBuJTIjKX/9CofThhAfZvhCz7ERE71L
         3sByDdzkwNXQ6W1S1HbMAW/Ss4HUMomb6UXozu51xFk75tW46URED/iIjIHZUfy8lCnf
         KFZw==
X-Forwarded-Encrypted: i=1; AL+hErFtacZUUspUMEXx907eUhVauWgXOBBCZDbGhXuvl582ottayfISSOImijJcj//sbJ3Ts0xKCwnD@vger.kernel.org
X-Gm-Message-State: APuU4Z9rq+TQ5SFS1DA/IlGknYP6B0V8nWu0urPZA7PyjuYpDvv9B5GH
	iSbL1/m7dACbrvijgknQFAtkGAoldyvA3ncTjhAvwVDmn7mjEy2sOMI2kSuDHZZb8/QiJL2vh9i
	slQbkmSWMrw==
X-Received: from ilbel20-n1.prod.google.com ([2002:a05:6e02:5014:10b0:54e:ab26:adde])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1481:b0:4d6:9113:25ad
 with SMTP id 5614622812f47-57a0b143838mr41522655b6e.48.1796245464274; Wed, 02
 Dec 2026 13:04:24 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:53 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-4-bgardon@google.com>
Subject: [PATCH bpf-next v4 03/17] mm, bpf: introduce bpf_oom_kill_process()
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
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, Muchun Song <muchun.song@linux.dev>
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

 include/linux/memcontrol.h |  20 ++++++++
 mm/oom_kill.c              | 102 +++++++++++++++++++++++++++++++++++++
 2 files changed, 122 insertions(+)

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
 
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index fa9088c965b6..85da2a39e18a 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1258,3 +1258,105 @@ SYSCALL_DEFINE2(process_mrelease, int, pidfd, unsigned int, flags)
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
2.56.1.911.g883d8bcb20-goog

