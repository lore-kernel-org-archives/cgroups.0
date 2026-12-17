Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550380;
	b=uz9imh2bI6qOvs8TZnt0k9exkitphvVfs+ISv/0cVkZAOYLJxn+5QxBuZ2BXtzAjO/O4
	 4FzOcm5l/iYAFNXADeR8zR8qMW3Ml/jL4US4V3gNSpWcXbV3voeVLIiWlZcFjxX7cPj6V
	 vDMsD/PQ9+hJrL9ygCxTfJrKO553mu67hGXeA0fBOsIx6sV0pFBwGXLALAlWHK//FnWn9
	 5HAMBB2b87g/b/yfPXIJDAeBi4PtxIxnGA4ovGsRJDnBhD/hn/U/BXYArPYaw9f7rx/Kk
	 m0amd5UAKM4jgCpv3ccXNMZvs9Eh7RU5GDZ/8IW2Wb/NCudMbZRzh6XN7go7zo3dzlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ogGMUFXiEd5k/CZo8D2mNJfCT8CEpzO/5Iz3Vvn6H8k=;
	b=vj2R/gpEZ6PY9V6VEmyZiAgk5FtmxxraWRiDVgB5GnuDG8dQ5TlrjS/mxHz4OEgzicSg
	 pdQlPJvo/YVooC4GLGiNTB9ZyN4+uOx5OrY06xqbo/IswsefNWTjzjaot/QHFFMz1abz/
	 KN/24Su6jAe+FpG6VBLwwm9pSTUqb0FoW95ZmZDGImDozbN78uExZ2GkhmfNsxg37TAkB
	 UMsFeriwwQBGsJkNG+nxtAMK4Wvio87mQWK7lneqcaIBnvs55YdJ5xfnI1P7TS//aUZo6
	 z+O5XMUdkDpp8pqtyzHhTGOf7T0jJ6YzXgEC7C4fqtIPGZVtBafqnyN9FkrRJUGjkMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XgRzsrKn;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471C7606A6A9
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 471C7606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XgRzsrKn
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862a543c4bcso1511648a34.0
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550379; x=1798155179; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ogGMUFXiEd5k/CZo8D2mNJfCT8CEpzO/5Iz3Vvn6H8k=;
        b=XgRzsrKnZEfsAZ3ys49F3SASSVaetuzorwwV8v1bt05Lk5BmO5YtGxAKwNLHIzx+lt
         Xp40xBnv14Pv4gbEqNwHw054saev6oozSFaKUBCbgXW9I5l/7Y5LxVdD54SIEeE/kho8
         BGBiqaNfDycly11Vigw0NqY3OfxdxW7ScBBJheDswF85ejUsguEkX9ElOpKwgxFFDvrS
         eWWv8+UBh7T5ZImQXBze0G0+0qit/H2XNn/6nO7j51eJ1ricrw1K9ShxSFDqL5K3IoRS
         p/WqkbE1YZiWTrk9tu+0t8mDK1jAxqLGKETnZhEOfZpgxI69Q+KGOJ2PVrUbl8ZZTqNd
         Esig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550379; x=1798155179;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ogGMUFXiEd5k/CZo8D2mNJfCT8CEpzO/5Iz3Vvn6H8k=;
        b=NAHtzgVcOmou7NHcrpcyLxn3XOwIBffKxSbMREXMweUsLoD8SLW3E3WtfAz33Grl5B
         C63jhjFYCONEfyIDsc6qcqXCxPqWwNVNTIpB2Nf+vNf1dV/KmR/AREkXhkfgf54IECl5
         J3NX7AZclGVYX/7+dBu3iOnG8iHdVeZSEy9jo170OYOOiwuvbhAjwX8WU39bB/AaHhfn
         Fg0sWgZkT8Bm/XITq6773LDooO1fg/XFXWaMDVLDYnV8uCwPxquSpRwxP+9cvXrrO7NN
         4KitIh+Oxp4i2lLjUxSmhiJ3vQSQEE+XyHdc/scSoNDrTorYlbNRFDkQ5ac1rToL6lp7
         uUaQ==
X-Forwarded-Encrypted: i=1; AL+hErF2mRuBSDkWTK1D6pBo7JypcVVDoNfbpI4y4Xm7Il5rXh7o4fai2xaRyMs2fC7M1U+M9DpwLs8R@vger.kernel.org
X-Gm-Message-State: AB4q+uGpB7q+cvDyalIQN57lRXICk4A3jgFcx/3ZOh8p+GaYzlf/62HL
	QmcCZBohrdjQzf2pUt2b0qKc453+GeKT12V0JE6F9MSgQm3OvEfGpMn8GKvBDvl7sgNu1+mHOF7
	+qH61AKAbwQ==
X-Received: from ilbek12-n2.prod.google.com ([2002:a05:6e02:4f0c:20b0:551:b571:a9b4])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6616:b0:580:4908:b979
 with SMTP id 5614622812f47-58270fb78e4mr2748789b6e.12.1797550378924; Thu, 17
 Dec 2026 15:32:58 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:59 -0800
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
Message-ID: <38fabdadfe4637afb93f423086d5655a50575fed.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 30/36] bpf, preload, oomd: add PSI policy source
 and tests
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

Add a lightweight proactive PSI trigger policy under
kernel/bpf/preload/oomd/oomd_psi.bpf.c that attaches to
tp_btf/psi_avgs_work_tp and declares a proactive OOM via
bpf_out_of_memory() (rate-limited per cgroup by cooldown_ms) when a
cgroup's 10-second full memory pressure average (avg10) reaches
pressure_threshold_pct (0 disables).

Candidate selection, proactive_min_priority filtering, pgscan ranking,
and whole-cgroup termination are delegated to the attached bpf_oom_ops
policy (such as oomd_reactive).

Add the test_oomd_psi selftest verifying proactive PSI-triggered
selection across a slice under memory.high paired with oomd_reactive.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch adding the lightweight PSI trigger policy delegating victim
  selection and termination to oomd_reactive (or any attached
  bpf_oom_ops policy).
---
 kernel/bpf/preload/oomd/Makefile              |   2 +-
 kernel/bpf/preload/oomd/oomd_psi.bpf.c        | 290 ++++++++++++++++++
 kernel/bpf/preload/oomd/oomd_psi.h            |  16 +
 tools/testing/selftests/bpf/Makefile.skel     |   4 +
 .../selftests/bpf/prog_tests/test_oomd_psi.c  | 281 +++++++++++++++++
 .../selftests/bpf/progs/test_oomd_psi.c       |   2 +
 6 files changed, 594 insertions(+), 1 deletion(-)
 create mode 100644 kernel/bpf/preload/oomd/oomd_psi.bpf.c
 create mode 100644 kernel/bpf/preload/oomd/oomd_psi.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd_psi.c

diff --git a/kernel/bpf/preload/oomd/Makefile b/kernel/bpf/preload/oomd/Makefile
index df8e82b2fff2..d0987e6f003c 100644
--- a/kernel/bpf/preload/oomd/Makefile
+++ b/kernel/bpf/preload/oomd/Makefile
@@ -21,7 +21,7 @@ BPFOBJ := $(LIBBPF_OUTPUT)/libbpf.a
 INCLUDES := -I$(OUTPUT) -I$(LIBBPF_INCLUDE) -I$(TOOLS_PATH)/include/uapi
 CFLAGS := -g -Wall
 
-POLICIES := oomd_reactive oomd_threshold
+POLICIES := oomd_reactive oomd_threshold oomd_psi
 
 ifeq ($(V),1)
 Q =
diff --git a/kernel/bpf/preload/oomd/oomd_psi.bpf.c b/kernel/bpf/preload/oomd/oomd_psi.bpf.c
new file mode 100644
index 000000000000..e38548201691
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_psi.bpf.c
@@ -0,0 +1,290 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * BPF OOMd proactive PSI trigger policy.
+ *
+ * Triggers from tp_btf/psi_avgs_work_tp when a cgroup's 10-second full
+ * memory pressure average (avg10) reaches pressure_threshold_pct (0
+ * disables, safe default at boot), then schedules a sleepable bpf_wq
+ * callback (rate-limited per cgroup by cooldown_ms) to declare a proactive
+ * OOM via bpf_out_of_memory() on the pressured cgroup (or globally for
+ * root). Victim selection and termination are delegated to the attached
+ * bpf_oom_ops policy (such as oomd_reactive).
+ */
+#include "oomd_common.bpf.h"
+#include "oomd_psi.h"
+
+char _license[] SEC("license") = "GPL";
+
+#define PSI_FSHIFT	11
+
+enum psi_states {
+	PSI_MEM_FULL = 3,
+};
+
+/*
+ * Pahole flattens C multi-dimensional arrays into a 1D BTF array on older
+ * builds and preserves nested 2D arrays on newer ones. Model both flavors so
+ * CO-RE matches across pahole versions and CONFIG_IRQ_TIME_ACCOUNTING builds.
+ */
+struct psi_group {
+	__u64 cgroup_id;
+	unsigned long avg[1];
+} __attribute__((preserve_access_index));
+
+struct psi_group___2d {
+	unsigned long avg[1][3];
+} __attribute__((preserve_access_index));
+
+/*
+ * 10-second full memory pressure threshold in integer percent [1..100]
+ * (0 disables proactive PSI triggering).
+ */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u64);
+} pressure_threshold_pct SEC(".maps");
+
+/* Optional cgroup ID to scope monitoring (0 monitors all cgroups). */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u64);
+} monitored_cgid SEC(".maps");
+
+/* Optional per-cgroup cooldown in ms (0 uses OOMD_PSI_DEFAULT_COOLDOWN_MS). */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u64);
+} cooldown_ms SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, OOMD_PSI_STAT_COUNT);
+	__type(key, __u32);
+	__type(value, __u64);
+} stats SEC(".maps");
+
+/* Per-pressured-cgroup last trigger timestamp to prevent cross-cgroup starvation. */
+struct {
+	__uint(type, BPF_MAP_TYPE_LRU_HASH);
+	__uint(max_entries, 4096);
+	__type(key, __u64);
+	__type(value, __u64);
+} cooldown_state SEC(".maps");
+
+struct psi_wq_elem {
+	struct bpf_wq wq;
+	__u64 pending_cgid;
+	__u64 pending;
+	__u8 pending_is_root;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct psi_wq_elem);
+} wq_map SEC(".maps");
+
+static __always_inline void bump_stat(__u32 index)
+{
+	__u64 *counter = bpf_map_lookup_elem(&stats, &index);
+
+	if (counter)
+		__sync_fetch_and_add(counter, 1);
+}
+
+static __always_inline void set_stat(__u32 index, __u64 val)
+{
+	__u64 *slot = bpf_map_lookup_elem(&stats, &index);
+
+	if (slot)
+		*slot = val;
+}
+
+static __always_inline __u64 configured_threshold_pct(void)
+{
+	__u32 key = 0;
+	__u64 *val = bpf_map_lookup_elem(&pressure_threshold_pct, &key);
+
+	return val ? *val : 0;
+}
+
+static __always_inline __u64 configured_monitored_cgid(void)
+{
+	__u32 key = 0;
+	__u64 *val = bpf_map_lookup_elem(&monitored_cgid, &key);
+
+	return val ? *val : 0;
+}
+
+static __always_inline __u64 configured_cooldown_ns(void)
+{
+	__u32 key = 0;
+	__u64 *ms = bpf_map_lookup_elem(&cooldown_ms, &key);
+	__u64 interval = (ms && *ms) ? *ms : OOMD_PSI_DEFAULT_COOLDOWN_MS;
+
+	if (interval > 60000)
+		interval = 60000;
+	return interval * OOMD_NSEC_PER_MSEC;
+}
+
+static __always_inline bool in_cooldown(__u64 cgid)
+{
+	__u64 *last_ns = bpf_map_lookup_elem(&cooldown_state, &cgid);
+	__u64 last_ts, now;
+
+	if (!last_ns)
+		return false;
+
+	last_ts = *(volatile __u64 *)last_ns;
+	if (!last_ts)
+		return false;
+
+	now = bpf_ktime_get_ns();
+	return now < last_ts || now - last_ts < configured_cooldown_ns();
+}
+
+static __always_inline void arm_cooldown(__u64 cgid)
+{
+	__u64 now_ns = bpf_ktime_get_ns();
+	__u64 *last_ns = bpf_map_lookup_elem(&cooldown_state, &cgid);
+
+	if (last_ns)
+		*(volatile __u64 *)last_ns = now_ns;
+	else
+		bpf_map_update_elem(&cooldown_state, &cgid, &now_ns, BPF_ANY);
+}
+
+static int psi_oom_wq_cb(void *map, int *key, void *value)
+{
+	struct psi_wq_elem *elem = value;
+	struct mem_cgroup *base_memcg = NULL;
+	__u64 pressured_cgid;
+	bool is_root;
+	int ret;
+
+	if (!configured_threshold_pct())
+		goto out_clear;
+
+	pressured_cgid = elem->pending_cgid;
+	is_root = elem->pending_is_root;
+
+	if (in_cooldown(pressured_cgid))
+		goto out_clear;
+
+	if (!is_root) {
+		base_memcg = oomd_memcg_from_id(pressured_cgid);
+		if (!base_memcg) {
+			arm_cooldown(pressured_cgid);
+			goto out_clear;
+		}
+	}
+
+	bump_stat(OOMD_PSI_STAT_RECLAIM_RUNS);
+	ret = bpf_out_of_memory(base_memcg, 0, 0);
+	if (base_memcg)
+		bpf_put_mem_cgroup(base_memcg);
+	if (ret != -EBUSY)
+		arm_cooldown(pressured_cgid);
+
+	if (ret > 0) {
+		set_stat(OOMD_PSI_STAT_LAST_PRESSURED_CGROUP, pressured_cgid);
+		bump_stat(OOMD_PSI_STAT_OOM_DECLARED);
+	}
+
+out_clear:
+	__sync_lock_test_and_set(&elem->pending, 0);
+	return 0;
+}
+
+SEC("tp_btf/psi_avgs_work_tp")
+int BPF_PROG(oomd_psi_avgs, struct psi_group *group)
+{
+	struct page_counter *pc = NULL;
+	__u64 threshold = configured_threshold_pct();
+	__u32 long_sz = bpf_core_field_size(pc->max);
+	__u64 scope, cgid, avg10 = 0;
+	__u32 state, avg_off, key = 0;
+	bool is_root = false;
+	struct psi_wq_elem *elem;
+	int err;
+
+	if (!threshold || (long_sz != 4 && long_sz != 8))
+		return 0;
+
+	if (bpf_core_field_exists(((struct psi_group___2d *)group)->avg))
+		avg_off = bpf_core_field_offset(((struct psi_group___2d *)group)->avg);
+	else if (bpf_core_field_exists(group->avg))
+		avg_off = bpf_core_field_offset(group->avg);
+	else
+		return 0;
+
+	cgid = BPF_CORE_READ(group, cgroup_id);
+	if (!cgid) {
+		struct mem_cgroup *root = bpf_get_root_mem_cgroup();
+
+		if (!root)
+			return 0;
+		cgid = oomd_cgroup_id(BPF_CORE_READ(root, css.cgroup));
+		bpf_put_mem_cgroup(root);
+		if (!cgid)
+			return 0;
+		is_root = true;
+	}
+	scope = configured_monitored_cgid();
+	if (scope && cgid != scope)
+		return 0;
+
+	state = bpf_core_enum_value(enum psi_states, PSI_MEM_FULL);
+	if (long_sz == 4) {
+		__u32 avg32 = 0;
+
+		if (bpf_probe_read_kernel(&avg32, sizeof(avg32),
+					  (const char *)group + avg_off +
+					  (state * 3) * sizeof(avg32)))
+			return 0;
+		avg10 = avg32;
+	} else {
+		if (bpf_probe_read_kernel(&avg10, sizeof(avg10),
+					  (const char *)group + avg_off +
+					  (state * 3) * sizeof(avg10)))
+			return 0;
+	}
+	if ((avg10 >> PSI_FSHIFT) < threshold)
+		return 0;
+
+	bump_stat(OOMD_PSI_STAT_PRESSURE_EVENTS);
+
+	elem = bpf_map_lookup_elem(&wq_map, &key);
+	if (!elem)
+		return 0;
+
+	if (in_cooldown(cgid))
+		return 0;
+
+	if (!__sync_bool_compare_and_swap(&elem->pending, 0, 1))
+		return 0;
+
+	elem->pending_cgid = cgid;
+	elem->pending_is_root = is_root;
+	err = bpf_wq_init(&elem->wq, &wq_map, 0);
+	if (err && err != -EBUSY) {
+		__sync_lock_test_and_set(&elem->pending, 0);
+		return 0;
+	}
+	err = bpf_wq_set_callback(&elem->wq, psi_oom_wq_cb, 0);
+	if (err) {
+		__sync_lock_test_and_set(&elem->pending, 0);
+		return 0;
+	}
+	if (bpf_wq_start(&elem->wq, 0))
+		__sync_lock_test_and_set(&elem->pending, 0);
+
+	return 0;
+}
diff --git a/kernel/bpf/preload/oomd/oomd_psi.h b/kernel/bpf/preload/oomd/oomd_psi.h
new file mode 100644
index 000000000000..e0937868ee79
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_psi.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __BPF_PRELOAD_OOMD_PSI_H
+#define __BPF_PRELOAD_OOMD_PSI_H
+
+#define OOMD_PSI_DEFAULT_COOLDOWN_MS	5000
+
+/* Counters exported for tests and observability. */
+enum oomd_psi_stat {
+	OOMD_PSI_STAT_PRESSURE_EVENTS,
+	OOMD_PSI_STAT_RECLAIM_RUNS,
+	OOMD_PSI_STAT_OOM_DECLARED,
+	OOMD_PSI_STAT_LAST_PRESSURED_CGROUP,
+	OOMD_PSI_STAT_COUNT,
+};
+
+#endif /* __BPF_PRELOAD_OOMD_PSI_H */
diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index e7da61dd5245..77155cd403a4 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -107,6 +107,10 @@ $(RDIR)/test_oomd_threshold.bpf.o: ../../../../kernel/bpf/preload/oomd/oomd_thre
 				   ../../../../kernel/bpf/preload/oomd/oomd_threshold.h \
 				   ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
 				   ../../../../kernel/bpf/preload/oomd/oomd_priority.h
+$(RDIR)/test_oomd_psi.bpf.o: ../../../../kernel/bpf/preload/oomd/oomd_psi.bpf.c \
+			     ../../../../kernel/bpf/preload/oomd/oomd_psi.h \
+			     ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
+			     ../../../../kernel/bpf/preload/oomd/oomd_priority.h
 
 GEN_SKEL := ./gen_bpf_skel.sh
 
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
new file mode 100644
index 000000000000..b8db4f54e9ed
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
@@ -0,0 +1,281 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <sys/xattr.h>
+#include <unistd.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+#include "../../../../kernel/bpf/preload/oomd/oomd_psi.h"
+#include "../../../../kernel/bpf/preload/oomd/oomd_reactive.h"
+#include "test_oomd_psi.skel.h"
+#include "test_oomd_reactive.skel.h"
+
+#define MB			(1024UL * 1024UL)
+#define TEST_PSI_SLICE		"/oomd_psi_test"
+
+static int set_u64_map(int fd, __u64 val)
+{
+	__u32 key = 0;
+
+	return bpf_map_update_elem(fd, &key, &val, BPF_ANY);
+}
+
+static __u64 read_stat_fd(int stats_fd, __u32 idx)
+{
+	__u64 val = 0;
+
+	bpf_map_lookup_elem(stats_fd, &idx, &val);
+	return val;
+}
+
+static bool wait_stat_above(int stats_fd, __u32 idx, __u64 baseline)
+{
+	int i;
+
+	for (i = 0; i < 300; i++) {
+		if (read_stat_fd(stats_fd, idx) > baseline)
+			return true;
+		usleep(20000);
+	}
+	return false;
+}
+
+static int read_decision(int decisions_fd, struct oomd_decision *out)
+{
+	__u32 key = 0;
+
+	memset(out, 0, sizeof(*out));
+	return bpf_map_lookup_elem(decisions_fd, &key, out);
+}
+
+static int wait_pid_sigkill(struct memory_holder *h)
+{
+	int status = 0, i;
+
+	if (h->pid <= 0)
+		return -EINVAL;
+
+	for (i = 0; i < 400; i++) {
+		pid_t w = waitpid(h->pid, &status, WNOHANG);
+
+		if (w == h->pid) {
+			h->pid = -1;
+			return (WIFSIGNALED(status) &&
+				WTERMSIG(status) == SIGKILL) ? 0 : -1;
+		}
+		if (w < 0)
+			return -errno;
+		usleep(25000);
+	}
+	return -ETIMEDOUT;
+}
+
+static void assert_survived(struct memory_holder *h, const char *label)
+{
+	int status = 0;
+	pid_t w;
+
+	if (!ASSERT_GT(h->pid, 0, label))
+		return;
+	w = waitpid(h->pid, &status, WNOHANG);
+	if (w == h->pid)
+		h->pid = -1;
+	ASSERT_EQ(w, 0, label);
+}
+
+static void run_user_oomd_psi_slice_test(void)
+{
+	/*
+	 * Create a slice with memory.high = 48 MB (no memory.max, so no
+	 * reactive OOM can fire). Place vip_omit (20 MB, user.oomd_omit=1)
+	 * and batch_avoid (20 MB, user.oomd_avoid=1) inside it, then start
+	 * pressure_victim (unmarked, priority 0) allocating 500 MB in 1 MB
+	 * chunks. Crossing memory.high drives slice full avg10 PSI above 5%,
+	 * triggering oomd_psi to declare a proactive OOM handled by
+	 * oomd_reactive, terminating pressure_victim while sparing vip_omit
+	 * and batch_avoid.
+	 */
+	LIBBPF_OPTS(bpf_cgroup_opts, copts, .flags = BPF_F_BEFORE);
+	const char *vip_path = TEST_PSI_SLICE "/vip_omit";
+	const char *avoid_path = TEST_PSI_SLICE "/batch_avoid";
+	const char *victim_path = TEST_PSI_SLICE "/pressure_victim";
+	struct test_oomd_psi *skel = NULL;
+	struct test_oomd_reactive *react_skel = NULL;
+	struct bpf_link *tp_link = NULL, *ops_link = NULL;
+	struct memory_holder vip, avoid, victim;
+	struct oomd_decision dec;
+	int root_cg_fd = -1, slice_fd = -1;
+	int vip_fd = -1, avoid_fd = -1, victim_fd = -1;
+	unsigned long long slice_id, victim_id;
+	__u64 base_oom;
+	int stats_fd, thresh_fd;
+	char buf[64];
+
+	memory_holder_init(&vip);
+	memory_holder_init(&avoid);
+	memory_holder_init(&victim);
+
+	if (access("/proc/pressure/memory", R_OK) != 0) {
+		printf("%s:SKIP: /proc/pressure/memory is not available\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		goto cleanup;
+
+	root_cg_fd = get_root_cgroup();
+	slice_fd = create_and_get_cgroup(TEST_PSI_SLICE);
+	if (!ASSERT_GE(root_cg_fd, 0, "root_cg_fd") ||
+	    !ASSERT_GE(slice_fd, 0, "create_slice"))
+		goto cleanup;
+
+	if (read_cgroup_file(TEST_PSI_SLICE, "memory.pressure",
+			     buf, sizeof(buf))) {
+		printf("%s:SKIP: cgroup memory.pressure is not available\n",
+		       __func__);
+		test__skip();
+		goto cleanup;
+	}
+
+	snprintf(buf, sizeof(buf), "%lu", 48 * MB);
+	if (!ASSERT_OK(write_cgroup_file(TEST_PSI_SLICE, "cgroup.subtree_control",
+					 "+memory"), "enable_memory") ||
+	    !ASSERT_OK(write_cgroup_file(TEST_PSI_SLICE, "memory.high", buf),
+		       "set_slice_high"))
+		goto cleanup;
+	write_cgroup_file(TEST_PSI_SLICE, "memory.swap.max", "0");
+	slice_id = get_cgroup_id(TEST_PSI_SLICE);
+	if (!ASSERT_GT(slice_id, 0, "slice_id"))
+		goto cleanup;
+
+	vip_fd = create_and_get_cgroup(vip_path);
+	avoid_fd = create_and_get_cgroup(avoid_path);
+	victim_fd = create_and_get_cgroup(victim_path);
+	if (!ASSERT_GE(vip_fd, 0, "create_vip") ||
+	    !ASSERT_GE(avoid_fd, 0, "create_avoid") ||
+	    !ASSERT_GE(victim_fd, 0, "create_victim"))
+		goto cleanup;
+	victim_id = get_cgroup_id(victim_path);
+	if (!ASSERT_GT(victim_id, 0, "victim_id"))
+		goto cleanup;
+
+	if (!ASSERT_OK(fsetxattr(vip_fd, "user.oomd_omit", "1", 1, 0),
+		       "omit_vip") ||
+	    !ASSERT_OK(fsetxattr(avoid_fd, "user.oomd_avoid", "1", 1, 0),
+		       "avoid_batch"))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_spawn(&vip, 20 * MB, 0, 0, false),
+		       "spawn_vip") ||
+	    !ASSERT_OK(memory_holder_spawn(&avoid, 20 * MB, 0, 0, false),
+		       "spawn_avoid") ||
+	    !ASSERT_OK(memory_holder_spawn(&victim, 500 * MB, MB, 0, false),
+		       "spawn_victim"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", vip.pid);
+	if (!ASSERT_OK(write_cgroup_file(vip_path, "cgroup.procs", buf),
+		       "place_vip") ||
+	    !ASSERT_OK(memory_holder_start(&vip), "start_vip") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&vip), "wait_vip"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", avoid.pid);
+	if (!ASSERT_OK(write_cgroup_file(avoid_path, "cgroup.procs", buf),
+		       "place_avoid") ||
+	    !ASSERT_OK(memory_holder_start(&avoid), "start_avoid") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&avoid), "wait_avoid"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", victim.pid);
+	if (!ASSERT_OK(write_cgroup_file(victim_path, "cgroup.procs", buf),
+		       "place_victim"))
+		goto cleanup;
+
+	react_skel = test_oomd_reactive__open_and_load();
+	if (!ASSERT_OK_PTR(react_skel, "react_open_and_load"))
+		goto cleanup;
+
+	ops_link = bpf_map__attach_cgroup_opts(react_skel->maps.oomd_react_ops,
+					       root_cg_fd, &copts);
+	if (!ASSERT_OK_PTR(ops_link, "attach_react_ops"))
+		goto cleanup;
+
+	skel = test_oomd_psi__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	stats_fd = bpf_map__fd(skel->maps.stats);
+	thresh_fd = bpf_map__fd(skel->maps.pressure_threshold_pct);
+	base_oom = read_stat_fd(stats_fd, OOMD_PSI_STAT_OOM_DECLARED);
+
+	if (!ASSERT_OK(set_u64_map(bpf_map__fd(skel->maps.monitored_cgid),
+				   slice_id), "set_monitored_cgid") ||
+	    !ASSERT_OK(set_u64_map(bpf_map__fd(skel->maps.cooldown_ms), 500),
+		       "set_cooldown_ms") ||
+	    !ASSERT_OK(set_u64_map(thresh_fd, 5), "set_threshold_pct"))
+		goto cleanup;
+
+	tp_link = bpf_program__attach(skel->progs.oomd_psi_avgs);
+	if (!ASSERT_OK_PTR(tp_link, "attach_psi_tp"))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_start(&victim), "start_victim"))
+		goto cleanup;
+
+	if (!ASSERT_OK(wait_pid_sigkill(&victim), "victim_terminated"))
+		goto cleanup;
+
+	/* Disarm before checking stats/decisions so a second tick cannot overwrite them. */
+	set_u64_map(thresh_fd, 0);
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOMD_PSI_STAT_OOM_DECLARED,
+				    base_oom),
+		    "psi_oom_declared");
+	assert_survived(&vip, "vip_survived");
+	assert_survived(&avoid, "avoid_survived");
+	ASSERT_EQ(read_stat_fd(stats_fd,
+			       OOMD_PSI_STAT_LAST_PRESSURED_CGROUP),
+		  slice_id, "last_pressured_slice");
+	if (ASSERT_OK(read_decision(bpf_map__fd(react_skel->maps.oomd_decisions),
+				    &dec), "read_decision"))
+		ASSERT_EQ(dec.target_cgid, victim_id, "last_reclaimed_victim");
+
+cleanup:
+	if (skel && bpf_map__fd(skel->maps.pressure_threshold_pct) >= 0)
+		set_u64_map(bpf_map__fd(skel->maps.pressure_threshold_pct), 0);
+	bpf_link__destroy(tp_link);
+	test_oomd_psi__destroy(skel);
+	bpf_link__destroy(ops_link);
+	test_oomd_reactive__destroy(react_skel);
+	memory_holder_cleanup(&victim);
+	memory_holder_cleanup(&avoid);
+	memory_holder_cleanup(&vip);
+	if (victim_fd >= 0)
+		close(victim_fd);
+	if (avoid_fd >= 0)
+		close(avoid_fd);
+	if (vip_fd >= 0)
+		close(vip_fd);
+	if (slice_fd >= 0)
+		close(slice_fd);
+	if (root_cg_fd >= 0)
+		close(root_cg_fd);
+	cleanup_cgroup_environment();
+}
+
+/*
+ * Serialized because this test attaches to the global psi_avgs_work_tp
+ * tracepoint and drives real memory pressure under memory.high.
+ */
+void serial_test_oomd_psi(void)
+{
+	if (test__start_subtest("user_oomd_psi_slice_selection"))
+		run_user_oomd_psi_slice_test();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oomd_psi.c b/tools/testing/selftests/bpf/progs/test_oomd_psi.c
new file mode 100644
index 000000000000..8e069d44fdd0
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oomd_psi.c
@@ -0,0 +1,2 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "../../../../kernel/bpf/preload/oomd/oomd_psi.bpf.c"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

