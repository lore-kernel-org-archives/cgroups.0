Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550358;
	b=sLkoCLBb7+jE+rwefBKqQDabQR7zTDFxEcnbj32+X3QEoCjF0jscNZ6qjegE4bx6rjUG
	 dg4aPfZ47SMPnvw2FWX+dbTDNxm+PNNDc7/0V8eOs9YuhQAf6xNqlR9y1UGl2gjFzPH8u
	 /4tlxyu475UqUBLnTQES/D+w5fYxKX294Cp1gRzBRKPyTuAUZf4PnKmKvIGkFbAUfZ6+A
	 SFyv2GsIRLWUQzFd4MmgXFnEj0zcD5fFvKLrcX/7qtkbIcWPklmLH6VSZS7dpctfUXxhu
	 Nxc/vS/0DaZSCtkbOR0SPhra0YSFFjnJamceP2f06HdgUUsCpYr7eVPdr6BCjjSmN1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JEbqU8i4hQKh9CPndbof6tFiCSjRSuK0AuiOE35JUGg=;
	b=xpjdFYpQYqT9MJxE9Alo2DwULufc6Kuxkbjccn5whSRonIj7x26YUalEBPp8/Fnsgi1P
	 gBjQZN3wZkxquE/UYwGIczNCDPnxDF+x1tWxooPPQKj2PxkMoYXukgCRyUg6QYZ73o0Xa
	 +5SSuStFXzTRTiSAPCdxa+PBX0rShzM4V2KBr6KUEKrlImRgDBqFrVAJs8/OsN7Jy35JS
	 +r2iodoPV26wgP1aFPlPVYb9cb/E8oO6pT3EqnF9zjRhWL71/HtpEBdED44BhEq2JN1G2
	 m+5TdWIz2HbVG5NUHSM9pSSTghlqtZVdaU9eIPlzfqsdTN+rmxF+9NyyW9EvYU6zUIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R9ohWbuP;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95F560A381C
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95F560A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R9ohWbuP
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ea2c058e67so1963396b6e.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550357; x=1798155157; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEbqU8i4hQKh9CPndbof6tFiCSjRSuK0AuiOE35JUGg=;
        b=R9ohWbuP7OKXS8CT8AmyQ40zxX/qsUUmeZnydKOKWbnNqi9x+n0lSOoVYNkc2yrmKJ
         blz3hhTiyv9V30vcT/L2eigf+6yZsQrINDgmp4MMDaTJBW4olOBIwCL+CfrH3m3IuftQ
         HRDnw7Sa65wysv2fZwgF80KG7iWq0PB0qgZqG68j8idMIOsf7fHwb9Ck5OZhTw0vxJub
         si7+pEzGkjacy6ARbyOdfj4G4VFDLreiABbzNnnrrgjEcb8o7Ci44LoOUap2P5ZLI1/h
         CQhRiZa3CNW60inDDlighk6+WO7iBqGGrgvAOwBBAfpNy6Oz7N9hxLK7INElqk90D8fS
         KjNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550357; x=1798155157;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEbqU8i4hQKh9CPndbof6tFiCSjRSuK0AuiOE35JUGg=;
        b=PT3GmH7nVXB2AacTE+iKQUnl9h1EMbOYfQdKUmriLN9vpeln7KlRc9Z0UE9UbMuDHI
         ok7SItsTaEqchsZgLEgsoSjRFB3fxX5u+JNGj2Lq+/RfU1lZlUWtVh58+vqEto0WLagL
         XIML5PoWqj2cIB51P0fLSq2rKzeEUYFnIOpD5hPVRcOZGREjzK0yYkP2OdmfF99HNLXc
         5kKMtIm8wHEIh52XDxUGlRYteZ4Ko4E7ck8jZQm3+XpVfZk9E1bDyTSImXKkDzCc/TWz
         VgAmTfsOWvJAGpCBov1uA7jYa3JEUWKUOaJ5smx6iuNwdEk6Y4tK+xfkeeP35K+wgIDB
         H0sA==
X-Forwarded-Encrypted: i=1; AL+hErHKr+/nlXNRSYdUqvn4e2bn6ZN3NXYi0YKFSpXZc0T5NUMjJXOeXcPZ02jB5eGpxNppCGr/Dv8M@vger.kernel.org
X-Gm-Message-State: AB4q+uHPsgeePXkD1NxB3r7tzYmzEL7nkJtaScq+3sE6ka14XobFkBt7
	ibiSoNeshKmHBhJvW6/kFzUBh5SpJIcN9wHSf6ha8SP/GF/bu3lybKUhbKCaCTRJ83TenHtpSI1
	VyELRN2YiEA==
X-Received: from iobfj24.prod.google.com ([2002:a05:6602:658:b0:9eb:369f:34e7])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1522:b0:580:34f2:7f77
 with SMTP id 5614622812f47-58270fb9bf1mr2612416b6e.10.1797550356303; Thu, 17
 Dec 2026 15:32:36 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:41 -0800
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
Message-ID: <0bc69f7dd2af29fdb04ad980506362449b2f5f25.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 12/36] bpf, preload, oomd: add pgscan delta
 ranking to reactive policy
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

Add pgscan delta as a consideration in BPF OOMd cgroup selection,
similar to systemd-oomd. The pgscan delta ranking is considered ahead
of memory.current within each priority tier.

To avoid stale data, per-cgroup pgscan totals are tracked in a map and
updated asynchronously every second via a bpf_timer and sleepable
bpf_wq (helpers factored into oomd_pgscan.bpf.h). This way stale page
scans expire instead of lingering from old OOMs. The first sample
records a zero-delta baseline, and OOM evaluation folds in fresh scans
since the last sample while decaying entries older than 2s to zero.

Also add a shared memory_holder_trigger_pgscan() helper and new
subtests to test_oomd_reactive, verifying that a smaller, active cgroup
is selected over a larger idle cgroup, and that stale scans expire.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch split out from reactive policy adding periodic 1-second
  pgscan delta sampling (in oomd_pgscan.bpf.h, with stale baseline
  expiry) and ranking ahead of memory.current.
---
 kernel/bpf/preload/oomd/Makefile              |   2 +-
 .../preload/oomd/oomd_cgroup_selection.bpf.h  |  40 ++++-
 kernel/bpf/preload/oomd/oomd_common.bpf.h     |  12 ++
 kernel/bpf/preload/oomd/oomd_pgscan.bpf.h     | 151 ++++++++++++++++++
 kernel/bpf/preload/oomd/oomd_reactive.bpf.c   | 102 ++++++++++++
 tools/testing/selftests/bpf/Makefile.skel     |   1 +
 .../selftests/bpf/prog_tests/memory_holder.h  | 130 +++++++++++++++
 .../bpf/prog_tests/test_oomd_reactive.c       | 116 ++++++++++++++
 8 files changed, 547 insertions(+), 7 deletions(-)
 create mode 100644 kernel/bpf/preload/oomd/oomd_pgscan.bpf.h

diff --git a/kernel/bpf/preload/oomd/Makefile b/kernel/bpf/preload/oomd/Makefile
index 27612c4c6a37..5ea1ca34dc86 100644
--- a/kernel/bpf/preload/oomd/Makefile
+++ b/kernel/bpf/preload/oomd/Makefile
@@ -53,7 +53,7 @@ clean:
 	$(call msg,GEN-SKEL,$@)
 	$(Q)$(BPFTOOL) gen skeleton -L $< > $@
 
-OOMD_BPF_HDRS := oomd_common.bpf.h oomd_cgroup_priority.bpf.h oomd_cgroup_selection.bpf.h
+OOMD_BPF_HDRS := oomd_common.bpf.h oomd_cgroup_priority.bpf.h oomd_pgscan.bpf.h oomd_cgroup_selection.bpf.h
 
 $(OUTPUT)/little-endian/%.bpf.o: %.bpf.c %.h $(OOMD_BPF_HDRS) $(BPFOBJ) | $(OUTPUT)
 	$(call msg,BPF,$@)
diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
index b6f361b88940..9148f94e8e2d 100644
--- a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
+++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
@@ -17,10 +17,10 @@
 
 #include "oomd_common.bpf.h"
 #include "oomd_cgroup_priority.bpf.h"
+#include "oomd_pgscan.bpf.h"
 
 /* Kernel-internal constants not exposed in UAPI headers. */
 #define PF_KTHREAD		0x00200000
-#define CSS_ONLINE		(1U << 1)
 #define CSS_TASK_ITER_PROCS	(1U << 0)
 #define CSS_TASK_ITER_WITH_DEAD	(1U << 2)
 #define MMF_OOM_SKIP		21
@@ -218,14 +218,33 @@ struct oomd_select_stats {
 	__u64 skipped_ineligible;
 };
 
+static __always_inline bool oomd_better_candidate(int prio, __u64 delta,
+						  __u64 usage, int best_prio,
+						  __u64 best_delta,
+						  __u64 best_usage,
+						  bool have_best)
+{
+	if (!have_best)
+		return true;
+	if (prio != best_prio)
+		return prio > best_prio;
+	if (delta != best_delta)
+		return delta > best_delta;
+	return usage > best_usage;
+}
+
 struct oomd_select_opts {
 	void *visited_map;
+	void *pgscan_map;
+	__u64 now_ns;
+	__u64 pgscan_max_age_ns;
 	bool skip_base;
 	bool tiebreak_cgid;
 };
 
 struct oomd_best_child {
 	__u64 cgid;
+	__u64 delta;
 	__u64 usage;
 	int prio;
 	bool has_child;
@@ -243,6 +262,7 @@ oomd_select_best_child(struct mem_cgroup *cur, int cur_prio, __u64 gen,
 	struct cgroup_subsys_state *pos;
 
 	best->cgid = 0;
+	best->delta = 0;
 	best->usage = 0;
 	best->prio = OOMD_POLICY_OMIT;
 	best->has_child = false;
@@ -252,7 +272,7 @@ oomd_select_best_child(struct mem_cgroup *cur, int cur_prio, __u64 gen,
 	bpf_for_each(css, pos, &cur->css, BPF_CGROUP_ITER_CHILDREN) {
 		struct mem_cgroup *child;
 		struct cgroup *ccgrp;
-		__u64 ccgid, usage, *seen;
+		__u64 ccgid, usage, delta = 0, *seen;
 		int cprio = cur_prio;
 
 		if (!(BPF_CORE_READ(pos, flags) & CSS_ONLINE))
@@ -294,12 +314,20 @@ oomd_select_best_child(struct mem_cgroup *cur, int cur_prio, __u64 gen,
 			bpf_put_mem_cgroup(child);
 			continue;
 		}
-
-		if (!best->found || cprio > best->prio ||
-		    (cprio == best->prio && usage > best->usage) ||
-		    (opts->tiebreak_cgid && cprio == best->prio &&
+		if (opts->pgscan_map)
+			delta = oomd_pgscan_read(opts->pgscan_map, ccgrp,
+						 oomd_memcg_pgscan(child),
+						 opts->now_ns,
+						 opts->pgscan_max_age_ns);
+
+		if (oomd_better_candidate(cprio, delta, usage,
+					  best->prio, best->delta,
+					  best->usage, best->found) ||
+		    (opts->tiebreak_cgid && best->found &&
+		     cprio == best->prio && delta == best->delta &&
 		     usage == best->usage && ccgid > best->cgid)) {
 			best->prio = cprio;
+			best->delta = delta;
 			best->usage = usage;
 			best->cgid = ccgid;
 			best->found = true;
diff --git a/kernel/bpf/preload/oomd/oomd_common.bpf.h b/kernel/bpf/preload/oomd/oomd_common.bpf.h
index 80479434dc35..9535433bc7bd 100644
--- a/kernel/bpf/preload/oomd/oomd_common.bpf.h
+++ b/kernel/bpf/preload/oomd/oomd_common.bpf.h
@@ -19,6 +19,9 @@
 #include <bpf/bpf_tracing.h>
 #include <bpf/bpf_core_read.h>
 
+#ifndef CLOCK_MONOTONIC
+#define CLOCK_MONOTONIC		1
+#endif
 #ifndef OOM_SCORE_ADJ_MIN
 #define OOM_SCORE_ADJ_MIN	(-1000)
 #endif
@@ -26,6 +29,10 @@
 #define OOM_SCORE_ADJ_MAX	1000
 #endif
 
+#define CSS_ONLINE		(1U << 1)
+#define OOMD_NSEC_PER_MSEC	1000000ULL
+#define OOMD_NSEC_PER_SEC	1000000000ULL
+
 typedef struct {
 	__u32 val;
 } kuid_t;
@@ -83,6 +90,11 @@ struct mem_cgroup *bpf_get_root_mem_cgroup(void) __ksym;
 struct mem_cgroup *bpf_get_mem_cgroup(struct cgroup_subsys_state *css) __ksym;
 void bpf_put_mem_cgroup(struct mem_cgroup *memcg) __ksym;
 unsigned long bpf_mem_cgroup_usage(struct mem_cgroup *memcg) __ksym;
+int bpf_wq_init(struct bpf_wq *wq, void *p__const_map, unsigned int flags) __ksym;
+int bpf_wq_start(struct bpf_wq *wq, unsigned int flags) __ksym;
+int bpf_wq_set_callback(struct bpf_wq *wq,
+			int (callback_fn)(void *map, int *key, void *value),
+			unsigned int flags) __ksym;
 
 static __always_inline __u64 oomd_cgroup_id(struct cgroup *cgrp)
 {
diff --git a/kernel/bpf/preload/oomd/oomd_pgscan.bpf.h b/kernel/bpf/preload/oomd/oomd_pgscan.bpf.h
new file mode 100644
index 000000000000..172c7f5cbf9b
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_pgscan.bpf.h
@@ -0,0 +1,151 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Periodic memory.stat pgscan delta tracking for BPF OOMd candidate ranking.
+ */
+#ifndef __BPF_PRELOAD_OOMD_PGSCAN_BPF_H
+#define __BPF_PRELOAD_OOMD_PGSCAN_BPF_H
+
+#include "oomd_common.bpf.h"
+
+#define OOMD_PGSCAN_INTERVAL_NS	OOMD_NSEC_PER_SEC
+#define OOMD_PGSCAN_MAX_AGE_NS	(2ULL * OOMD_NSEC_PER_SEC)
+
+struct oomd_pgscan_entry {
+	struct bpf_spin_lock lock;
+	__u64 last_total;
+	__u64 last_delta;
+	__u64 sample_ns;
+};
+
+enum node_stat_item {
+	PGSCAN_KSWAPD,
+	PGSCAN_DIRECT,
+	PGSCAN_KHUGEPAGED,
+	PGSCAN_PROACTIVE,
+};
+
+unsigned long bpf_mem_cgroup_page_state(struct mem_cgroup *memcg, int idx) __ksym;
+void bpf_mem_cgroup_flush_stats(struct mem_cgroup *memcg) __ksym;
+
+static __always_inline __u64 oomd_memcg_pgscan(struct mem_cgroup *memcg)
+{
+	__u64 total = 0;
+
+	total += bpf_mem_cgroup_page_state(memcg,
+					   bpf_core_enum_value(enum node_stat_item,
+							       PGSCAN_KSWAPD));
+	total += bpf_mem_cgroup_page_state(memcg,
+					   bpf_core_enum_value(enum node_stat_item,
+							       PGSCAN_DIRECT));
+	if (bpf_core_enum_value_exists(enum node_stat_item, PGSCAN_KHUGEPAGED))
+		total += bpf_mem_cgroup_page_state(memcg,
+						   bpf_core_enum_value(enum node_stat_item,
+								       PGSCAN_KHUGEPAGED));
+	if (bpf_core_enum_value_exists(enum node_stat_item, PGSCAN_PROACTIVE))
+		total += bpf_mem_cgroup_page_state(memcg,
+						   bpf_core_enum_value(enum node_stat_item,
+								       PGSCAN_PROACTIVE));
+
+	return total;
+}
+
+/*
+ * Record a periodic pgscan snapshot for @cgrp in per-cgroup local storage.
+ * The first observation, or one following an idle gap longer than @max_age_ns,
+ * sets a fresh baseline with last_delta == 0 so stale scans are not considered.
+ */
+static __always_inline void oomd_pgscan_sample(void *state_map,
+					       struct cgroup *cgrp,
+					       __u64 pgscan, __u64 now_ns,
+					       __u64 max_age_ns)
+{
+	struct oomd_pgscan_entry *cur;
+
+	if (!cgrp)
+		return;
+	cur = bpf_cgrp_storage_get(state_map, cgrp, NULL,
+				   BPF_LOCAL_STORAGE_GET_F_CREATE);
+	if (!cur)
+		return;
+
+	bpf_spin_lock(&cur->lock);
+	if (cur->sample_ns && now_ns >= cur->sample_ns &&
+	    now_ns - cur->sample_ns <= max_age_ns &&
+	    pgscan >= cur->last_total)
+		cur->last_delta = pgscan - cur->last_total;
+	else
+		cur->last_delta = 0;
+	cur->last_total = pgscan;
+	cur->sample_ns = now_ns;
+	bpf_spin_unlock(&cur->lock);
+}
+
+/* Flush stats once and snapshot pgscan across @base_memcg's subtree. */
+static __always_inline void
+oomd_pgscan_sample_tree(void *state_map, struct mem_cgroup *base_memcg,
+			__u64 max_age_ns)
+{
+	struct cgroup_subsys_state *pos;
+	__u64 now_ns;
+
+	bpf_mem_cgroup_flush_stats(base_memcg);
+	now_ns = bpf_ktime_get_ns();
+
+	bpf_rcu_read_lock();
+	bpf_for_each(css, pos, &base_memcg->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *memcg;
+		struct cgroup *cgrp;
+
+		if (!(BPF_CORE_READ(pos, flags) & CSS_ONLINE))
+			continue;
+		if (!(BPF_CORE_READ(pos, nr_populated_csets) +
+		      BPF_CORE_READ(pos, nr_populated_children)))
+			continue;
+		cgrp = pos->cgroup;
+		if (!cgrp)
+			continue;
+		memcg = bpf_get_mem_cgroup(pos);
+		if (!memcg)
+			continue;
+		oomd_pgscan_sample(state_map, cgrp, oomd_memcg_pgscan(memcg),
+				   now_ns, max_age_ns);
+		bpf_put_mem_cgroup(memcg);
+	}
+	bpf_rcu_read_unlock();
+}
+
+/*
+ * Return recent pgscan activity (last periodic delta plus any scans since that
+ * sample), decaying to 0 once the stored sample is older than @max_age_ns.
+ */
+static __always_inline __u64 oomd_pgscan_read(void *state_map,
+					      struct cgroup *cgrp,
+					      __u64 pgscan, __u64 now_ns,
+					      __u64 max_age_ns)
+{
+	struct oomd_pgscan_entry *e;
+	__u64 last_total, last_delta, sample_ns, delta;
+
+	if (!cgrp)
+		return 0;
+	e = bpf_cgrp_storage_get(state_map, cgrp, NULL, 0);
+	if (!e)
+		return 0;
+
+	bpf_spin_lock(&e->lock);
+	sample_ns = e->sample_ns;
+	last_total = e->last_total;
+	last_delta = e->last_delta;
+	bpf_spin_unlock(&e->lock);
+
+	if (!sample_ns ||
+	    (now_ns > sample_ns && now_ns - sample_ns > max_age_ns))
+		return 0;
+
+	delta = last_delta;
+	if (pgscan > last_total)
+		delta += pgscan - last_total;
+	return delta;
+}
+
+#endif /* __BPF_PRELOAD_OOMD_PGSCAN_BPF_H */
diff --git a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
index 80f14f0d41ce..1e218eb2b339 100644
--- a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
+++ b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
@@ -8,6 +8,7 @@
  * - honors root-owned cgroup xattrs inherited from ancestors:
  *   user.oomd_omit=1 (ignored) and user.oomd_avoid=1 (deprioritized);
  * - non-avoided cgroups are selected ahead of avoided ones, breaking ties by
+ *   memory.stat pgscan delta (sampled asynchronously every second) and then
  *   memory.current;
  * - terminates all eligible tasks in the chosen cgroup (and descendants for
  *   memory.oom.group) via bpf_oom_kill_process().
@@ -31,8 +32,105 @@ struct {
 	__type(value, __u64);
 } visited_cgroups SEC(".maps");
 
+struct {
+	__uint(type, BPF_MAP_TYPE_CGRP_STORAGE);
+	__uint(map_flags, BPF_F_NO_PREALLOC);
+	__type(key, int);
+	__type(value, struct oomd_pgscan_entry);
+} oomd_pgscan_state SEC(".maps");
+
+struct pgscan_timer_elem {
+	struct bpf_timer timer;
+	struct bpf_wq wq;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct pgscan_timer_elem);
+} pgscan_timer SEC(".maps");
+
 /* Scratch state; handle_out_of_memory() runs serialized under oom_lock. */
 static struct oomd_select_state select_state;
+static __u32 sampler_running;
+__u64 pgscan_samples;
+
+static int pgscan_wq_cb(void *map, int *key, void *value)
+{
+	struct pgscan_timer_elem *elem = value;
+	struct mem_cgroup *root_memcg;
+
+	if (!sampler_running)
+		return 0;
+
+	root_memcg = bpf_get_root_mem_cgroup();
+	if (root_memcg) {
+		oomd_pgscan_sample_tree(&oomd_pgscan_state, root_memcg,
+					OOMD_PGSCAN_MAX_AGE_NS);
+		bpf_put_mem_cgroup(root_memcg);
+		__sync_fetch_and_add(&pgscan_samples, 1);
+	}
+
+	if (sampler_running)
+		bpf_timer_start(&elem->timer, OOMD_PGSCAN_INTERVAL_NS, 0);
+	return 0;
+}
+
+static int pgscan_timer_cb(void *map, int *key, struct pgscan_timer_elem *elem)
+{
+	if (!sampler_running)
+		return 0;
+
+	if (bpf_wq_start(&elem->wq, 0) && sampler_running)
+		bpf_timer_start(&elem->timer, OOMD_PGSCAN_INTERVAL_NS, 0);
+	return 0;
+}
+
+/* Start asynchronous 1-second pgscan sampling with an immediate baseline. */
+SEC("syscall")
+int start(void *ctx)
+{
+	struct pgscan_timer_elem *elem;
+	__u32 key = 0;
+	int err;
+
+	elem = bpf_map_lookup_elem(&pgscan_timer, &key);
+	if (!elem)
+		return -EINVAL;
+
+	err = bpf_timer_init(&elem->timer, &pgscan_timer, CLOCK_MONOTONIC);
+	if (err && err != -EBUSY)
+		return err;
+	err = bpf_timer_set_callback(&elem->timer, pgscan_timer_cb);
+	if (err)
+		return err;
+
+	err = bpf_wq_init(&elem->wq, &pgscan_timer, 0);
+	if (err && err != -EBUSY)
+		return err;
+	err = bpf_wq_set_callback(&elem->wq, pgscan_wq_cb, 0);
+	if (err)
+		return err;
+
+	sampler_running = 1;
+	return bpf_timer_start(&elem->timer, 0, 0);
+}
+
+/* Stop asynchronous pgscan sampling. */
+SEC("syscall")
+int stop(void *ctx)
+{
+	struct pgscan_timer_elem *elem;
+	__u32 key = 0;
+
+	sampler_running = 0;
+	elem = bpf_map_lookup_elem(&pgscan_timer, &key);
+	if (!elem)
+		return 0;
+	bpf_timer_cancel(&elem->timer);
+	return 0;
+}
 
 SEC("struct_ops.s/handle_out_of_memory")
 int BPF_PROG(oomd_reactive_oom, struct oom_control *oc,
@@ -42,6 +140,8 @@ int BPF_PROG(oomd_reactive_oom, struct oom_control *oc,
 	enum oom_constraint constraint = BPF_CORE_READ(oc, constraint);
 	struct oomd_select_opts opts = {
 		.visited_map = &visited_cgroups,
+		.pgscan_map = &oomd_pgscan_state,
+		.pgscan_max_age_ns = OOMD_PGSCAN_MAX_AGE_NS,
 		.skip_base = !oc->memcg,
 	};
 	struct oomd_select_stats sel_stats = {};
@@ -72,6 +172,8 @@ int BPF_PROG(oomd_reactive_oom, struct oom_control *oc,
 	}
 	bpf_rcu_read_unlock();
 
+	bpf_mem_cgroup_flush_stats(base_memcg);
+	opts.now_ns = bpf_ktime_get_ns();
 	chosen = oomd_select_victim_memcg(base_memcg, &select_state, &opts,
 					  &local.target_cgid, &sel_stats);
 	local.scanned_candidates = sel_stats.scanned_candidates;
diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 3627b7197b7e..b2725b3ffed2 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -100,6 +100,7 @@ $(RDIR)/test_oomd_reactive.bpf.o: ../../../../kernel/bpf/preload/oomd/oomd_react
 				  ../../../../kernel/bpf/preload/oomd/oomd_reactive.h \
 				  ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
 				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h \
+				  ../../../../kernel/bpf/preload/oomd/oomd_pgscan.bpf.h \
 				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
 
 GEN_SKEL := ./gen_bpf_skel.sh
diff --git a/tools/testing/selftests/bpf/prog_tests/memory_holder.h b/tools/testing/selftests/bpf/prog_tests/memory_holder.h
index 795d0d26be08..b72047d8ba98 100644
--- a/tools/testing/selftests/bpf/prog_tests/memory_holder.h
+++ b/tools/testing/selftests/bpf/prog_tests/memory_holder.h
@@ -9,11 +9,15 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/mman.h>
 #include <sys/prctl.h>
 #include <sys/socket.h>
+#include <sys/stat.h>
 #include <sys/wait.h>
 #include <unistd.h>
 
+#include "cgroup_helpers.h"
+
 
 struct memory_holder {
 	pid_t pid;
@@ -161,4 +165,130 @@ static inline int memory_holder_wait_ready(struct memory_holder *w)
 	return read(w->done_fd, &c, 1) == 1 ? 0 : -EIO;
 }
 
+static inline unsigned long long
+memory_holder_read_cg_pgscan(const char *cg_path)
+{
+	char stat_buf[8192] = {};
+	char *p;
+
+	if (read_cgroup_file(cg_path, "memory.stat", stat_buf,
+			     sizeof(stat_buf) - 1))
+		return 0;
+
+	p = strstr(stat_buf, "\npgscan ");
+	if (p)
+		return strtoull(p + strlen("\npgscan "), NULL, 10);
+	if (!strncmp(stat_buf, "pgscan ", strlen("pgscan ")))
+		return strtoull(stat_buf + strlen("pgscan "), NULL, 10);
+	return 0;
+}
+
+/*
+ * Fault clean file page cache from /proc/self/exe into @cg_path via mmap()
+ * (which populates the page cache even on filesystems where read() bypasses
+ * it, such as 9p cache=none), then reclaim part of it via memory.reclaim so
+ * @cg_path records a deterministic PGSCAN_PROACTIVE spike before evicting any
+ * remaining file cache. Returns -EOPNOTSUPP if the environment cannot reclaim
+ * clean file cache (e.g. tmpfs-only initramfs without swap).
+ */
+static inline int memory_holder_trigger_pgscan(const char *cg_path)
+{
+	int ready_pipe[2] = { -1, -1 };
+	int done_pipe[2] = { -1, -1 };
+	unsigned long long before, after;
+	char pbuf[32], c;
+	pid_t pid;
+	int fd;
+
+	before = memory_holder_read_cg_pgscan(cg_path);
+
+	if (pipe(ready_pipe) < 0)
+		return -errno;
+	if (pipe(done_pipe) < 0) {
+		int err = -errno;
+
+		close(ready_pipe[0]);
+		close(ready_pipe[1]);
+		return err;
+	}
+
+	pid = fork();
+	if (pid < 0) {
+		int err = -errno;
+
+		close(ready_pipe[0]);
+		close(ready_pipe[1]);
+		close(done_pipe[0]);
+		close(done_pipe[1]);
+		return err;
+	}
+
+	if (pid == 0) {
+		struct stat st;
+		size_t page_sz = (size_t)getpagesize();
+		size_t len, off;
+		void *map;
+
+		close(ready_pipe[0]);
+		close(done_pipe[1]);
+		if (read(done_pipe[0], &c, 1) != 1)
+			_exit(1);
+
+		fd = open("/proc/self/exe", O_RDONLY);
+		if (fd >= 0 && !fstat(fd, &st) && st.st_size > 0) {
+			len = (size_t)st.st_size;
+			if (len > 16UL * 1024 * 1024)
+				len = 16UL * 1024 * 1024;
+			len &= ~(page_sz - 1);
+			if (len > 0) {
+				posix_fadvise(fd, 0, len, POSIX_FADV_DONTNEED);
+				map = mmap(NULL, len, PROT_READ, MAP_PRIVATE,
+					   fd, 0);
+				if (map != MAP_FAILED) {
+					volatile unsigned char *p = map;
+					unsigned char sum = 0;
+
+					for (off = 0; off < len; off += page_sz)
+						sum += p[off];
+					asm volatile("" : : "r"(sum) : "memory");
+					munmap(map, len);
+				}
+			}
+			close(fd);
+		}
+
+		if (write(ready_pipe[1], "r", 1) != 1)
+			_exit(1);
+		_exit(0);
+	}
+
+	close(ready_pipe[1]);
+	close(done_pipe[0]);
+	snprintf(pbuf, sizeof(pbuf), "%d", pid);
+	if (write_cgroup_file(cg_path, "cgroup.procs", pbuf) ||
+	    write(done_pipe[1], "g", 1) != 1 ||
+	    read(ready_pipe[0], &c, 1) != 1) {
+		kill(pid, SIGKILL);
+		waitpid(pid, NULL, 0);
+		close(ready_pipe[0]);
+		close(done_pipe[1]);
+		return -EIO;
+	}
+	waitpid(pid, NULL, 0);
+	close(ready_pipe[0]);
+	close(done_pipe[1]);
+
+	write_cgroup_file(cg_path, "memory.reclaim", "4194304");
+
+	/* Evict leftover clean cache so memory.current reflects anon usage. */
+	fd = open("/proc/self/exe", O_RDONLY);
+	if (fd >= 0) {
+		posix_fadvise(fd, 0, 0, POSIX_FADV_DONTNEED);
+		close(fd);
+	}
+
+	after = memory_holder_read_cg_pgscan(cg_path);
+	return after > before ? 0 : -EOPNOTSUPP;
+}
+
 #endif /* __MEMORY_HOLDER_H */
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
index 0fe07cd1730e..0399879c2804 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
@@ -519,6 +519,118 @@ static void run_user_oomd_kill_whole_cgroup_test(void)
 	test_oomd_reactive__destroy(skel);
 }
 
+static int run_syscall_prog(struct bpf_program *prog)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, topts);
+	int err = bpf_prog_test_run_opts(bpf_program__fd(prog), &topts);
+
+	return err ? err : topts.retval;
+}
+
+static bool wait_pgscan_samples(struct test_oomd_reactive *skel, __u64 target)
+{
+	int i;
+
+	for (i = 0; i < 300; i++) {
+		if (__atomic_load_n(&skel->bss->pgscan_samples,
+				    __ATOMIC_ACQUIRE) >= target)
+			return true;
+		usleep(20000);
+	}
+	return false;
+}
+
+static void run_user_oomd_pgscan_delta_test(bool wait_stale)
+{
+	/*
+	 * large-idle.service holds 45 MB with zero reclaim activity.
+	 * reclaiming.service holds 15 MB of anon memory, then incurs page
+	 * scanning via memory.reclaim after the 1-second async sampler records
+	 * a baseline. When triggered immediately after the next sample,
+	 * reclaiming.service wins; after two quiet samples (wait_stale=true),
+	 * the delta expires and large-idle.service wins instead.
+	 */
+	struct oomd_cgroup_desc descs[] = {
+		{ .path = "/oomd_test", .max = 95 * MB },
+		{ .path = "/oomd_test/workload.slice" },
+		{ .path = "/oomd_test/workload.slice/large-idle.service",
+		  .target = 45 * MB, .expect_terminated = wait_stale },
+		{ .path = "/oomd_test/workload.slice/reclaiming.service",
+		  .target = 15 * MB, .expect_terminated = !wait_stale },
+		{ .path = "/oomd_test/workload.slice/trigger.service",
+		  .target = 40 * MB, .trigger = true },
+	};
+	LIBBPF_OPTS(bpf_cgroup_opts, root_opts, .flags = BPF_F_BEFORE);
+	struct bpf_link *root_link = NULL;
+	struct test_oomd_reactive *skel = NULL;
+	int root_cg_fd = -1, err;
+	bool started = false;
+
+	if (setup_hierarchy(descs, ARRAY_SIZE(descs)))
+		goto cleanup;
+
+	skel = test_oomd_reactive__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	root_cg_fd = get_root_cgroup();
+	if (!ASSERT_GE(root_cg_fd, 0, "get_root_cgroup"))
+		goto cleanup;
+
+	root_link = bpf_map__attach_cgroup_opts(skel->maps.oomd_react_ops,
+						root_cg_fd, &root_opts);
+	if (!ASSERT_OK_PTR(root_link, "attach_oomd_root"))
+		goto cleanup;
+
+	if (!ASSERT_OK(run_syscall_prog(skel->progs.start), "start_sampler"))
+		goto cleanup;
+	started = true;
+	if (!ASSERT_TRUE(wait_pgscan_samples(skel, 1), "baseline_sample"))
+		goto cleanup;
+
+	/*
+	 * Pause the sampler while triggering reclaim so sample 2 cannot race
+	 * with memory_holder_trigger_pgscan() and get skipped or zeroed.
+	 */
+	if (!ASSERT_OK(run_syscall_prog(skel->progs.stop), "pause_sampler"))
+		goto cleanup;
+	started = false;
+
+	err = memory_holder_trigger_pgscan(descs[3].path);
+	if (err == -EOPNOTSUPP) {
+		printf("%s:SKIP: clean file-cache reclaim unsupported\n",
+		       __func__);
+		test__skip();
+		goto cleanup;
+	}
+	if (!ASSERT_OK(err, "trigger_pgscan_on_reclaiming"))
+		goto cleanup;
+
+	if (!ASSERT_OK(run_syscall_prog(skel->progs.start), "resume_sampler"))
+		goto cleanup;
+	started = true;
+	if (!ASSERT_TRUE(wait_pgscan_samples(skel, wait_stale ? 3 : 2),
+			 "post_trigger_sample"))
+		goto cleanup;
+
+	if (!ASSERT_OK(run_syscall_prog(skel->progs.stop), "freeze_sampler"))
+		goto cleanup;
+	started = false;
+
+	ASSERT_OK(run_and_verify_oom(skel, descs, ARRAY_SIZE(descs), 0, 0),
+		  "run_and_verify_oom");
+
+cleanup:
+	if (started)
+		run_syscall_prog(skel->progs.stop);
+	bpf_link__destroy(root_link);
+	if (root_cg_fd >= 0)
+		close(root_cg_fd);
+	cleanup_workers(descs, ARRAY_SIZE(descs));
+	cleanup_cgroup_environment();
+	test_oomd_reactive__destroy(skel);
+}
+
 void serial_test_oomd_reactive(void)
 {
 	if (test__start_subtest("user_oomd_xattrs"))
@@ -527,4 +639,8 @@ void serial_test_oomd_reactive(void)
 		run_user_oomd_xattr_inheritance_and_root_only_test();
 	if (test__start_subtest("user_oomd_kill_whole_cgroup"))
 		run_user_oomd_kill_whole_cgroup_test();
+	if (test__start_subtest("user_oomd_pgscan_delta"))
+		run_user_oomd_pgscan_delta_test(false);
+	if (test__start_subtest("user_oomd_pgscan_stale"))
+		run_user_oomd_pgscan_delta_test(true);
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

