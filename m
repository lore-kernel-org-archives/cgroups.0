Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550370;
	b=2G4f+F4Z1dD3yNA1EJC+/btWqKtddnedJwFgNZ9bDBAd+Wyd2iD7YgOzd76XT4pkACMw
	 r3vpSeETTRLVtG4ZlY9xZaWVKCMxMauuD+qA6p7cSZqe8jXqSdss/rYaV8trpRjb6X+p0
	 24LUBQyoiVhhaI0sTPNcQYU2yTI2Ww8Pi152nPVG8++zM8CqJBW3CYyt20j0v+iHK7/hg
	 nrIxoll9CBp9HNOZDX+9SG7iAMWRzrLn5weE+NB8Dutsjdq6Xc/ZuJ8VLcvOdl2AwtVGA
	 wdxkKku5L/REQ5RCqY9e5jIsXwC4VR5uO6VS/wfE1dyfw8tCbRYrxKz0Nx/sjy13PJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=96035wOQbRKZpuDWlrKKoGFv3N2nRKGi7DdzY0Vg8x4=;
	b=f04lDCfwIMhesGx4hZOQX2MygWFcg7D2ykbIMmcSXcb8j//FcNIaFnB3dyvdeD/rgxcR
	 jy0pn+FgNblWtMECs/NT/qe3bP6bS0lx8w47NIyZTc2Udj/bAMtJmqEPhDU7GDuBT4WZW
	 2aQuUWtzFY3D9ql+d5S4pnb3ujCDR8nlQnebOrfkAuSvhu9ooYrL9OhR/rFYR4VPK2e4D
	 65d8ox1VLNUG/YtKb3IWEI4lu9lyTTwRdTLkkvs/uhxbnekP/baOICOPZpUakNlmkQ2jJ
	 XoOMSbL/zKTxy5xhdHNZjUVmUrJXvc2e+Oaqc1E/1yObjXNCMl7PAvWbOjwROu+TZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OW1BhSrt;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A6F606A6A6
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A6F606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OW1BhSrt
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-45e6091d8a1so1197268fac.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550368; x=1798155168; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=96035wOQbRKZpuDWlrKKoGFv3N2nRKGi7DdzY0Vg8x4=;
        b=OW1BhSrtpTbyQxr9nwyg0MH89hIIdlKvV3YEkZodK8rivIIVocSE+q5/e5NcqSJKrP
         ZYxECsqYSL6ROkMaSaMlnx9oMFSbJT/0h6acuSinJ4NYqA6iWVzdJCM8T1C9V9BfiNON
         jIAKY5kYCZEWTRva0GihGkUIXiIMqNPEfV/ALDS8+pZCkecqtWdMii+sa4ubFE8xXUA2
         2Cj3hvmObbuUoxsUabV4vDK0JwoJ8TA21np1zVPBihb5p5xdeqMz6XBlO48pqHhy7X4T
         AK93eA04WEE3Ox+u5frKAWTEUQQS2ZpH0kB39oEKCp9MWs18dBwbur/KIBHKxiMV4Oy4
         TlKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550368; x=1798155168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96035wOQbRKZpuDWlrKKoGFv3N2nRKGi7DdzY0Vg8x4=;
        b=HzwU4Hc2Y1ZrgWMghziu/lXw3QBxhrnfNxqWh77Wdu6TZg76gAy/p8Nj9WOi0tvPm+
         jVf67XDW5I8JH7RrpnBDqksh5gMcKd4dQrng3VXNCO6/9QuYuNbI1J+oV4onBNkk2lJz
         Kz8AvJQ+zXrcnT37mQOOugQJELdfwsjMEkOggoemYcqlX7xOha0jloovpBbXn7uk3pKJ
         JVFKKpaT8D/Y2p09yG0NJNLjtrEQgsA6/ubTvnn9MS8gGV1CYUwXbyrQKY7vZenIOb1F
         7lIn/9FG/Ce2daCbOthY/eNFBFBiV8lcl4eUIVgc+kd+S93dMjbycill4GMbY5VMX3Gz
         jXXg==
X-Forwarded-Encrypted: i=1; AL+hErGT25S3Wnx687CAk5wJ5AyrpHbCDIwJ/NxoYfge7zqFbSUMsIwgpMmIhE1XQzKqbEPYvJ6U9PAY@vger.kernel.org
X-Gm-Message-State: AB4q+uHxuK+Dush/2J3hkbUq7NBx3XWxkB6+c26SDJ873A4yFeCKlaCZ
	Kr+RmINwbKWiroPfsH5kQYUEQHKlJ/mITpzgtWQpryq6RIO8fwn9nPU43ikHCor8HYmoYL7t3qw
	eiRY2OYFQUw==
X-Received: from oabqo10.prod.google.com ([2002:a05:6870:ff4a:b0:494:a76c:527a])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:ab8e:b0:507:297c:87b6
 with SMTP id 586e51a60fabf-50c8ff79b4cmr2832102fac.47.1797550367615; Thu, 17
 Dec 2026 15:32:47 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:50 -0800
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
Message-ID: <263fd05aa80fb435eb4ac29fc72303ab272d3b07.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 21/36] bpf, preload, oomd: add free memory
 threshold policy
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

Add a proactive free memory threshold BPF OOMd trigger policy, along
with selftests in test_oomd_threshold.c pairing it with oomd_reactive.

The policy runs on a 1-second bpf_timer that checks free memory and
declares an OOM if it drops below a threshold. The initial check
happens in the non-sleepable timer callback, and if free memory drops
below free_mem_target (in bytes), it schedules a sleepable bpf_wq
callback to declare the OOM via bpf_out_of_memory() on the policy's
base memcg (or globally when base_cgid is 0). Candidate selection,
proactive_min_priority filtering, pgscan ranking, and whole-cgroup
termination are delegated to the attached bpf_oom_ops policy (such as
oomd_reactive).

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Simplified to a lightweight trigger delegating victim selection and
  termination to oomd_reactive (or any attached bpf_oom_ops policy).
- Derived PAGE_SIZE and PAGE_COUNTER_MAX via CO-RE and <stdint.h>
  limits, failing closed if vm_zone_stat is unavailable.
---
 kernel/bpf/preload/oomd/Makefile              |   2 +-
 kernel/bpf/preload/oomd/oomd_common.bpf.h     |  11 +
 kernel/bpf/preload/oomd/oomd_threshold.bpf.c  | 344 ++++++++++
 kernel/bpf/preload/oomd/oomd_threshold.h      |  31 +
 tools/testing/selftests/bpf/Makefile.skel     |   4 +
 .../bpf/prog_tests/test_oomd_threshold.c      | 642 ++++++++++++++++++
 .../selftests/bpf/progs/test_oomd_threshold.c |   2 +
 7 files changed, 1035 insertions(+), 1 deletion(-)
 create mode 100644 kernel/bpf/preload/oomd/oomd_threshold.bpf.c
 create mode 100644 kernel/bpf/preload/oomd/oomd_threshold.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd_threshold.c

diff --git a/kernel/bpf/preload/oomd/Makefile b/kernel/bpf/preload/oomd/Makefile
index e5dcd72e22c6..df8e82b2fff2 100644
--- a/kernel/bpf/preload/oomd/Makefile
+++ b/kernel/bpf/preload/oomd/Makefile
@@ -21,7 +21,7 @@ BPFOBJ := $(LIBBPF_OUTPUT)/libbpf.a
 INCLUDES := -I$(OUTPUT) -I$(LIBBPF_INCLUDE) -I$(TOOLS_PATH)/include/uapi
 CFLAGS := -g -Wall
 
-POLICIES := oomd_reactive
+POLICIES := oomd_reactive oomd_threshold
 
 ifeq ($(V),1)
 Q =
diff --git a/kernel/bpf/preload/oomd/oomd_common.bpf.h b/kernel/bpf/preload/oomd/oomd_common.bpf.h
index 9535433bc7bd..4997b546630f 100644
--- a/kernel/bpf/preload/oomd/oomd_common.bpf.h
+++ b/kernel/bpf/preload/oomd/oomd_common.bpf.h
@@ -59,6 +59,10 @@ struct cgroup_subsys_state {
 	int nr_populated_children;
 } __attribute__((preserve_access_index));
 
+enum page_size_enum {
+	__PAGE_SIZE,
+};
+
 struct cgroup {
 	struct cgroup_subsys_state self;
 	struct kernfs_node *kn;
@@ -96,6 +100,13 @@ int bpf_wq_set_callback(struct bpf_wq *wq,
 			int (callback_fn)(void *map, int *key, void *value),
 			unsigned int flags) __ksym;
 
+int bpf_out_of_memory(struct mem_cgroup *memcg, int order, __u64 flags) __ksym;
+
+static __always_inline __u64 oomd_page_size(void)
+{
+	return bpf_core_enum_value(enum page_size_enum, __PAGE_SIZE);
+}
+
 static __always_inline __u64 oomd_cgroup_id(struct cgroup *cgrp)
 {
 	return cgrp ? BPF_CORE_READ(cgrp, kn, id) : 0;
diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
new file mode 100644
index 000000000000..ca9ceddaffe8
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
@@ -0,0 +1,344 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * BPF OOMd proactive free memory threshold trigger policy.
+ *
+ * Polls free memory every 1 second in a non-sleepable bpf_timer callback.
+ * When free memory drops below free_mem_target (in bytes), schedules a
+ * sleepable bpf_wq callback to declare a proactive OOM via
+ * bpf_out_of_memory() on the policy's base memcg (or globally when base_cgid
+ * is 0). Victim selection and termination are delegated to the attached
+ * bpf_oom_ops policy (such as oomd_reactive).
+ */
+#include <stdint.h>
+#include "oomd_common.bpf.h"
+#include "oomd_threshold.h"
+
+char _license[] SEC("license") = "GPL";
+
+#define OOM_THRESHOLD_POLL_INTERVAL_NS	(OOM_THRESHOLD_POLL_INTERVAL_MS * OOMD_NSEC_PER_MSEC)
+
+enum zone_stat_item {
+	NR_FREE_PAGES,
+};
+
+extern const char vm_zone_stat __ksym __weak;
+
+/*
+ * Atomic trigger configuration: target free memory in bytes (0 disables
+ * proactive triggering) and optional base memory cgroup ID (0 targets
+ * host-wide memory).
+ */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct oomd_threshold_config);
+} config SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, OOM_THRESHOLD_STAT_COUNT);
+	__type(key, __u32);
+	__type(value, __u64);
+} stats SEC(".maps");
+
+struct timer_elem {
+	struct bpf_timer timer;
+	struct bpf_wq wq;
+	__u64 queued_gen;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct timer_elem);
+} reclaim_timer SEC(".maps");
+
+static __u64 next_gen;
+static __u64 active_gen;
+
+static __always_inline __u64 current_gen(void)
+{
+	return *(volatile __u64 *)&active_gen;
+}
+
+static __always_inline void bump_stat(__u32 index)
+{
+	__u64 *counter = bpf_map_lookup_elem(&stats, &index);
+
+	if (counter)
+		__sync_fetch_and_add(counter, 1);
+}
+
+static __always_inline void read_config(__u64 *target, __u64 *base_id)
+{
+	__u32 key = 0;
+	struct oomd_threshold_config *cfg = bpf_map_lookup_elem(&config, &key);
+
+	if (!cfg) {
+		*target = 0;
+		*base_id = 0;
+		return;
+	}
+	bpf_spin_lock(&cfg->lock);
+	*target = cfg->free_mem_target;
+	*base_id = cfg->base_cgid;
+	bpf_spin_unlock(&cfg->lock);
+}
+
+static __always_inline struct mem_cgroup *resolve_base_memcg(__u64 base_id)
+{
+	if (!base_id)
+		return NULL;
+	return oomd_memcg_from_id(base_id);
+}
+
+/*
+ * Match include/linux/page_counter.h PAGE_COUNTER_MAX: LONG_MAX on 32-bit
+ * kernels, LONG_MAX / PAGE_SIZE on 64-bit kernels.
+ */
+static __always_inline __u64 oomd_page_counter_max(__u64 page_size,
+						   __u32 long_sz)
+{
+	if (long_sz == 4)
+		return INT32_MAX;
+	return (__u64)INT64_MAX / page_size;
+}
+
+static __always_inline int oomd_read_memcg_max(struct mem_cgroup *memcg,
+					       __u32 long_sz, __u64 *out_max)
+{
+	int err;
+
+	if (long_sz == 4) {
+		__u32 max32 = 0;
+
+		err = bpf_core_read(&max32, sizeof(max32), &memcg->memory.max);
+		if (!err)
+			*out_max = max32;
+	} else {
+		__u64 max64 = 0;
+
+		err = bpf_core_read(&max64, sizeof(max64), &memcg->memory.max);
+		if (!err)
+			*out_max = max64;
+	}
+	return err;
+}
+
+static __always_inline int base_free_bytes(struct mem_cgroup *memcg,
+					   __u64 *out_free)
+{
+	__u64 page_size = oomd_page_size();
+	__u32 long_sz = bpf_core_field_size(memcg->memory.max);
+	__u32 index;
+	__s64 pages = 0;
+	int err;
+
+	*out_free = 0;
+	if (!page_size || (long_sz != 4 && long_sz != 8))
+		return -EINVAL;
+
+	if (memcg) {
+		__u64 pc_max = oomd_page_counter_max(page_size, long_sz);
+		struct cgroup_subsys_state *pos;
+		bool has_limit = false;
+		__u64 min_free = 0;
+
+		bpf_rcu_read_lock();
+		bpf_for_each(css, pos, &memcg->css,
+			     BPF_CGROUP_ITER_ANCESTORS_UP) {
+			struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+			__u64 max = 0;
+
+			if (!m)
+				continue;
+			if (!oomd_read_memcg_max(m, long_sz, &max) &&
+			    max < pc_max) {
+				__u64 usage = bpf_mem_cgroup_usage(m);
+				__u64 limit = max * page_size;
+				__u64 avail = limit > usage ? limit - usage : 0;
+
+				if (!has_limit || avail < min_free) {
+					min_free = avail;
+					has_limit = true;
+				}
+			}
+			bpf_put_mem_cgroup(m);
+		}
+		bpf_rcu_read_unlock();
+
+		if (has_limit) {
+			*out_free = min_free;
+			return 0;
+		}
+	}
+
+	if (!bpf_ksym_exists(&vm_zone_stat))
+		return -ENOENT;
+
+	index = bpf_core_enum_value(enum zone_stat_item, NR_FREE_PAGES);
+	if (long_sz == 4) {
+		__s32 pages32 = 0;
+
+		err = bpf_probe_read_kernel(&pages32, sizeof(pages32),
+					    &vm_zone_stat +
+					    index * sizeof(pages32));
+		pages = pages32;
+	} else {
+		err = bpf_probe_read_kernel(&pages, sizeof(pages),
+					    &vm_zone_stat +
+					    index * sizeof(pages));
+	}
+	if (err)
+		return err;
+
+	*out_free = pages > 0 ? (__u64)pages * page_size : 0;
+	return 0;
+}
+
+static int reclaim_wq_cb(void *map, int *key, void *value)
+{
+	struct timer_elem *elem = value;
+	struct mem_cgroup *base;
+	__u64 gen = *(volatile __u64 *)&elem->queued_gen;
+	__u64 target, base_id, free_bytes = 0;
+	int ret;
+
+	if (!gen || current_gen() != gen)
+		return 0;
+
+	read_config(&target, &base_id);
+	if (!target)
+		goto rearm;
+
+	base = resolve_base_memcg(base_id);
+	if (base_id && !base)
+		goto rearm;
+	if (base_free_bytes(base, &free_bytes) || free_bytes >= target) {
+		if (base)
+			bpf_put_mem_cgroup(base);
+		goto rearm;
+	}
+
+	if (current_gen() != gen) {
+		if (base)
+			bpf_put_mem_cgroup(base);
+		return 0;
+	}
+
+	bump_stat(OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS);
+	bump_stat(OOM_THRESHOLD_STAT_RECLAIM_RUNS);
+
+	ret = bpf_out_of_memory(base, 0, 0);
+	if (base)
+		bpf_put_mem_cgroup(base);
+	if (ret > 0)
+		bump_stat(OOM_THRESHOLD_STAT_OOM_DECLARED);
+
+rearm:
+	if (current_gen() == gen)
+		bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
+	return 0;
+}
+
+static int timer_cb(void *map, int *key, struct timer_elem *elem)
+{
+	struct mem_cgroup *base;
+	__u64 gen = current_gen();
+	__u64 target, base_id, free_bytes = 0;
+	int err;
+
+	if (!gen)
+		return 0;
+
+	bump_stat(OOM_THRESHOLD_STAT_TIMER_TICKS);
+
+	read_config(&target, &base_id);
+	if (!target) {
+		if (current_gen() == gen)
+			bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
+		return 0;
+	}
+
+	base = resolve_base_memcg(base_id);
+	if (base_id && !base) {
+		if (current_gen() == gen)
+			bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
+		return 0;
+	}
+	err = base_free_bytes(base, &free_bytes);
+	if (base)
+		bpf_put_mem_cgroup(base);
+	if (err || free_bytes >= target) {
+		if (current_gen() == gen)
+			bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
+		return 0;
+	}
+
+	__sync_lock_test_and_set(&elem->queued_gen, gen);
+	if (current_gen() != gen)
+		return 0;
+
+	if (bpf_wq_start(&elem->wq, 0) && current_gen() == gen)
+		bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
+	return 0;
+}
+
+/*
+ * Initialize the periodic bpf_timer and sleepable bpf_wq and arm the first
+ * poll. Safe to invoke again after stop() to restart polling.
+ */
+SEC("syscall")
+int start(void *ctx)
+{
+	struct timer_elem *elem;
+	__u32 key = 0;
+	__u64 gen;
+	int err;
+
+	elem = bpf_map_lookup_elem(&reclaim_timer, &key);
+	if (!elem)
+		return -EINVAL;
+
+	err = bpf_timer_init(&elem->timer, &reclaim_timer, CLOCK_MONOTONIC);
+	if (err && err != -EBUSY)
+		return err;
+	err = bpf_timer_set_callback(&elem->timer, timer_cb);
+	if (err)
+		return err;
+
+	err = bpf_wq_init(&elem->wq, &reclaim_timer, 0);
+	if (err && err != -EBUSY)
+		return err;
+	err = bpf_wq_set_callback(&elem->wq, reclaim_wq_cb, 0);
+	if (err)
+		return err;
+
+	gen = __sync_add_and_fetch(&next_gen, 1);
+	if (!gen)
+		gen = __sync_add_and_fetch(&next_gen, 1);
+	__sync_lock_test_and_set(&active_gen, gen);
+	err = bpf_timer_start(&elem->timer, OOM_THRESHOLD_POLL_INTERVAL_NS, 0);
+	if (err) {
+		__sync_bool_compare_and_swap(&active_gen, gen, 0);
+		return err;
+	}
+	return 0;
+}
+
+/* Cancel the periodic polling timer and prevent pending callbacks from rearming. */
+SEC("syscall")
+int stop(void *ctx)
+{
+	struct timer_elem *elem;
+	__u32 key = 0;
+
+	__sync_lock_test_and_set(&active_gen, 0);
+	elem = bpf_map_lookup_elem(&reclaim_timer, &key);
+	if (!elem)
+		return 0;
+	bpf_timer_cancel(&elem->timer);
+	return 0;
+}
diff --git a/kernel/bpf/preload/oomd/oomd_threshold.h b/kernel/bpf/preload/oomd/oomd_threshold.h
new file mode 100644
index 000000000000..7ec2489dfb6c
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_threshold.h
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __BPF_PRELOAD_OOMD_THRESHOLD_H
+#define __BPF_PRELOAD_OOMD_THRESHOLD_H
+
+#include <linux/bpf.h>
+#include <linux/types.h>
+
+#define OOM_THRESHOLD_POLL_INTERVAL_MS 1000
+
+/*
+ * Atomic trigger configuration. Userspace updates with BPF_F_LOCK so
+ * free_mem_target and base_cgid change together and a cgroup-scoped target
+ * cannot race into a global OOM.
+ */
+struct oomd_threshold_config {
+	struct bpf_spin_lock lock;
+	__u32 __pad;
+	__u64 free_mem_target;
+	__u64 base_cgid;
+};
+
+/* Counters exported for tests and observability. */
+enum oom_threshold_stat {
+	OOM_THRESHOLD_STAT_TIMER_TICKS,
+	OOM_THRESHOLD_STAT_RECLAIM_RUNS,
+	OOM_THRESHOLD_STAT_OOM_DECLARED,
+	OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS,
+	OOM_THRESHOLD_STAT_COUNT,
+};
+
+#endif /* __BPF_PRELOAD_OOMD_THRESHOLD_H */
diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 007e913edbc8..e7da61dd5245 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -103,6 +103,10 @@ $(RDIR)/test_oomd_reactive.bpf.o: ../../../../kernel/bpf/preload/oomd/oomd_react
 				  ../../../../kernel/bpf/preload/oomd/oomd_pgscan.bpf.h \
 				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h \
 				  ../../../../kernel/bpf/preload/oomd/oomd_priority.h
+$(RDIR)/test_oomd_threshold.bpf.o: ../../../../kernel/bpf/preload/oomd/oomd_threshold.bpf.c \
+				   ../../../../kernel/bpf/preload/oomd/oomd_threshold.h \
+				   ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
+				   ../../../../kernel/bpf/preload/oomd/oomd_priority.h
 
 GEN_SKEL := ./gen_bpf_skel.sh
 
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
new file mode 100644
index 000000000000..af88394cb0ad
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
@@ -0,0 +1,642 @@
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
+#include "../../../../kernel/bpf/preload/oomd/oomd_reactive.h"
+#include "../../../../kernel/bpf/preload/oomd/oomd_threshold.h"
+#include "test_oomd_reactive.skel.h"
+#include "test_oomd_threshold.skel.h"
+
+#define MB			(1024UL * 1024UL)
+#define TEST_BASE_LIMIT		(256UL * MB)
+#define TEST_BASE_CG		"/oom_threshold_base"
+
+struct threshold_ctx {
+	struct test_oomd_threshold *skel;
+	struct test_oomd_reactive *react_skel;
+	struct bpf_link *react_link;
+	int root_cg_fd;
+	int test_base_fd;
+	unsigned long long test_base_id;
+};
+
+struct holder {
+	struct memory_holder worker;
+	char path[128];
+	int fd;
+	unsigned long long id;
+};
+
+static int set_cgroup_omit(int fd)
+{
+	return fsetxattr(fd, "user.oomd_omit", "1", 1, 0);
+}
+
+static int set_cgroup_avoid(int fd)
+{
+	return fsetxattr(fd, "user.oomd_avoid", "1", 1, 0);
+}
+
+static int set_cgroup_priority(int fd, int prio)
+{
+	char buf[16];
+	int len = snprintf(buf, sizeof(buf), "%d", prio);
+
+	return fsetxattr(fd, "user.oomd_priority", buf, len, 0);
+}
+
+static int set_proactive_min_priority(int fd, __s32 prio)
+{
+	__u32 key = 0;
+
+	return bpf_map_update_elem(fd, &key, &prio, BPF_ANY);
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
+static unsigned long long read_cg_usage(const char *rel_path)
+{
+	char buf[64] = {};
+
+	if (read_cgroup_file(rel_path, "memory.current", buf, sizeof(buf)))
+		return 0;
+	return strtoull(buf, NULL, 10);
+}
+
+static unsigned long long base_free_bytes(void)
+{
+	unsigned long long usage = read_cg_usage(TEST_BASE_CG);
+
+	return usage < TEST_BASE_LIMIT ? TEST_BASE_LIMIT - usage : 0;
+}
+
+static unsigned long long read_stat_fd(int stats_fd, __u32 idx)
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
+static int set_threshold_config(int cfg_fd, unsigned long long target_bytes,
+				unsigned long long base_cgid)
+{
+	__u32 key = 0;
+	struct oomd_threshold_config cfg = {
+		.free_mem_target = target_bytes,
+		.base_cgid = base_cgid,
+	};
+
+	return bpf_map_update_elem(cfg_fd, &key, &cfg, BPF_F_LOCK);
+}
+
+static int run_syscall_prog(struct bpf_program *prog)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, topts);
+	int err;
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(prog), &topts);
+	if (err)
+		return err;
+	return topts.retval;
+}
+
+static void holder_init(struct holder *h)
+{
+	memset(h, 0, sizeof(*h));
+	memory_holder_init(&h->worker);
+	h->fd = -1;
+}
+
+static void holder_cleanup(struct holder *h)
+{
+	memory_holder_cleanup(&h->worker);
+	if (h->fd >= 0) {
+		close(h->fd);
+		h->fd = -1;
+	}
+}
+
+static int spawn_holder(struct holder *h, const char *name, size_t bytes,
+			int oom_score_adj)
+{
+	char pbuf[32];
+
+	holder_init(h);
+	snprintf(h->path, sizeof(h->path), "%s/%s", TEST_BASE_CG, name);
+	h->fd = create_and_get_cgroup(h->path);
+	if (!ASSERT_GE(h->fd, 0, "create_holder_cg"))
+		return -1;
+	h->id = get_cgroup_id(h->path);
+	if (!ASSERT_GT(h->id, 0, "holder_cg_id"))
+		return -1;
+	if (!ASSERT_OK(memory_holder_spawn(&h->worker, bytes, 0,
+					   oom_score_adj, false),
+		       "spawn_holder"))
+		return -1;
+	snprintf(pbuf, sizeof(pbuf), "%d", h->worker.pid);
+	if (!ASSERT_OK(write_cgroup_file(h->path, "cgroup.procs", pbuf),
+		       "place_holder") ||
+	    !ASSERT_OK(memory_holder_start(&h->worker), "start_holder") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&h->worker), "wait_holder"))
+		return -1;
+	return 0;
+}
+
+static int create_deficit(int cfg_fd, unsigned long long base_id,
+			  unsigned long long deficit)
+{
+	unsigned long long free_now = base_free_bytes();
+
+	if (!ASSERT_GT(free_now, 0, "base_free_positive"))
+		return -1;
+	if (!ASSERT_OK(set_threshold_config(cfg_fd, free_now + deficit, base_id),
+		       "set_target"))
+		return -1;
+	return 0;
+}
+
+static int wait_terminated(struct holder *h)
+{
+	int status = 0, i;
+
+	if (h->worker.pid <= 0)
+		return -EINVAL;
+
+	for (i = 0; i < 300; i++) {
+		pid_t w = waitpid(h->worker.pid, &status, WNOHANG);
+
+		if (w == h->worker.pid) {
+			h->worker.pid = -1;
+			return (WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL) ? 0 : -1;
+		}
+		usleep(20000);
+	}
+	return -ETIMEDOUT;
+}
+
+static void assert_survived(struct holder *h, const char *label)
+{
+	int status = 0;
+	pid_t w;
+
+	if (!ASSERT_GT(h->worker.pid, 0, label))
+		return;
+	w = waitpid(h->worker.pid, &status, WNOHANG);
+	if (w == h->worker.pid)
+		h->worker.pid = -1;
+	ASSERT_EQ(w, 0, label);
+}
+
+static void ctx_cleanup(struct threshold_ctx *ctx)
+{
+	if (ctx->skel)
+		run_syscall_prog(ctx->skel->progs.stop);
+	if (ctx->react_skel)
+		run_syscall_prog(ctx->react_skel->progs.stop);
+	test_oomd_threshold__destroy(ctx->skel);
+	bpf_link__destroy(ctx->react_link);
+	test_oomd_reactive__destroy(ctx->react_skel);
+	if (ctx->test_base_fd >= 0)
+		close(ctx->test_base_fd);
+	if (ctx->root_cg_fd >= 0)
+		close(ctx->root_cg_fd);
+	cleanup_cgroup_environment();
+}
+
+static int ctx_setup(struct threshold_ctx *ctx, bool start_pgscan)
+{
+	LIBBPF_OPTS(bpf_cgroup_opts, copts, .flags = BPF_F_BEFORE);
+	char limit_buf[32];
+
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->root_cg_fd = -1;
+	ctx->test_base_fd = -1;
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		return -1;
+
+	ctx->root_cg_fd = get_root_cgroup();
+	ctx->test_base_fd = create_and_get_cgroup(TEST_BASE_CG);
+	if (!ASSERT_GE(ctx->root_cg_fd, 0, "root_cg_fd") ||
+	    !ASSERT_GE(ctx->test_base_fd, 0, "test_base_fd"))
+		goto err;
+
+	snprintf(limit_buf, sizeof(limit_buf), "%lu", TEST_BASE_LIMIT);
+	if (!ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "memory.max", limit_buf),
+		       "set_base_max") ||
+	    !ASSERT_OK(write_cgroup_file(TEST_BASE_CG, "cgroup.subtree_control",
+					 "+memory"), "enable_memory"))
+		goto err;
+	write_cgroup_file(TEST_BASE_CG, "memory.swap.max", "0");
+
+	ctx->test_base_id = get_cgroup_id(TEST_BASE_CG);
+	if (!ASSERT_GT(ctx->test_base_id, 0, "test_base_id"))
+		goto err;
+
+	ctx->react_skel = test_oomd_reactive__open_and_load();
+	if (!ASSERT_OK_PTR(ctx->react_skel, "react_open_and_load"))
+		goto err;
+
+	ctx->react_link = bpf_map__attach_cgroup_opts(
+		ctx->react_skel->maps.oomd_react_ops, ctx->root_cg_fd, &copts);
+	if (!ASSERT_OK_PTR(ctx->react_link, "attach_react_ops"))
+		goto err;
+
+	if (start_pgscan &&
+	    !ASSERT_OK(run_syscall_prog(ctx->react_skel->progs.start),
+		       "start_pgscan"))
+		goto err;
+
+	ctx->skel = test_oomd_threshold__open_and_load();
+	if (!ASSERT_OK_PTR(ctx->skel, "open_and_load"))
+		goto err;
+
+	if (!ASSERT_OK(set_threshold_config(bpf_map__fd(ctx->skel->maps.config),
+					    0, ctx->test_base_id),
+		       "set_base_cgid"))
+		goto err;
+
+	if (!ASSERT_OK(run_syscall_prog(ctx->skel->progs.start),
+		       "start_timer"))
+		goto err;
+
+	return 0;
+err:
+	ctx_cleanup(ctx);
+	return -1;
+}
+
+static void test_no_reclaim_above_target(void)
+{
+	struct threshold_ctx ctx;
+	struct holder h;
+	__u64 base_ticks;
+	int stats_fd, cfg_fd;
+
+	if (ctx_setup(&ctx, false))
+		return;
+	holder_init(&h);
+	stats_fd = bpf_map__fd(ctx.skel->maps.stats);
+	cfg_fd = bpf_map__fd(ctx.skel->maps.config);
+
+	if (spawn_holder(&h, "batch_a", 32 * MB, 0))
+		goto out;
+	if (!ASSERT_OK(set_threshold_config(cfg_fd, 16 * MB, ctx.test_base_id),
+		       "low_target"))
+		goto out;
+	base_ticks = read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_TIMER_TICKS);
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOM_THRESHOLD_STAT_TIMER_TICKS,
+				    base_ticks + 1),
+		    "timer_ticked");
+
+	ASSERT_EQ(read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_BELOW_THRESHOLD_EVENTS),
+		  0, "no_below_events");
+	ASSERT_EQ(read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_RECLAIM_RUNS),
+		  0, "no_reclaim_runs");
+	assert_survived(&h, "holder_survived");
+out:
+	holder_cleanup(&h);
+	ctx_cleanup(&ctx);
+}
+
+static void test_default_min_priority_protects_avoid_and_omit(void)
+{
+	struct threshold_ctx ctx;
+	struct holder avoided, omitted;
+	struct oomd_decision dec;
+	__u64 base_oom;
+	int stats_fd, cfg_fd, dec_fd;
+
+	if (ctx_setup(&ctx, false))
+		return;
+	holder_init(&avoided);
+	holder_init(&omitted);
+	stats_fd = bpf_map__fd(ctx.skel->maps.stats);
+	cfg_fd = bpf_map__fd(ctx.skel->maps.config);
+	dec_fd = bpf_map__fd(ctx.react_skel->maps.oomd_decisions);
+
+	if (spawn_holder(&avoided, "avoid_cg", 24 * MB, 0) ||
+	    spawn_holder(&omitted, "omit_cg", 24 * MB, 0))
+		goto out;
+	if (!ASSERT_OK(set_cgroup_avoid(avoided.fd), "set_avoid") ||
+	    !ASSERT_OK(set_cgroup_omit(omitted.fd), "set_omit"))
+		goto out;
+
+	base_oom = read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_OOM_DECLARED);
+	if (create_deficit(cfg_fd, ctx.test_base_id, 8 * MB))
+		goto out;
+
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOM_THRESHOLD_STAT_OOM_DECLARED,
+				    base_oom),
+		    "reclaim_ran");
+	assert_survived(&avoided, "avoid_spared_by_default_min_prio");
+	assert_survived(&omitted, "omit_spared");
+	if (ASSERT_OK(read_decision(dec_fd, &dec), "read_decision")) {
+		ASSERT_EQ(dec.target_cgid, 0, "no_target_chosen");
+		ASSERT_GE(dec.skipped_omit, 1, "skipped_omit");
+		ASSERT_GE(dec.skipped_min_priority, 1, "skipped_min_priority");
+	}
+out:
+	holder_cleanup(&omitted);
+	holder_cleanup(&avoided);
+	ctx_cleanup(&ctx);
+}
+
+static void test_priority_xattr_selection(void)
+{
+	struct threshold_ctx ctx;
+	struct holder prio_hi, unmarked, nonroot, inherited_child;
+	struct oomd_decision dec;
+	int slice_fd = -1, stats_fd, cfg_fd, dec_fd, min_prio_fd;
+	char slice_path[128];
+
+	if (ctx_setup(&ctx, false))
+		return;
+	holder_init(&prio_hi);
+	holder_init(&unmarked);
+	holder_init(&nonroot);
+	holder_init(&inherited_child);
+	stats_fd = bpf_map__fd(ctx.skel->maps.stats);
+	cfg_fd = bpf_map__fd(ctx.skel->maps.config);
+	dec_fd = bpf_map__fd(ctx.react_skel->maps.oomd_decisions);
+	min_prio_fd = bpf_map__fd(ctx.react_skel->maps.proactive_min_priority);
+
+	/*
+	 * Create a parent slice marked avoid (-500) with an unmarked child
+	 * (inherits -500), a non-root cgroup attempting to set omit (ignored),
+	 * an unmarked cgroup (0, 32 MB), and a prioritized cgroup (+200, 12 MB).
+	 */
+	snprintf(slice_path, sizeof(slice_path), "%s/avoid.slice", TEST_BASE_CG);
+	slice_fd = create_and_get_cgroup(slice_path);
+	if (!ASSERT_GE(slice_fd, 0, "create_avoid_slice") ||
+	    !ASSERT_OK(write_cgroup_file(slice_path, "cgroup.subtree_control",
+					 "+memory"), "slice_memory") ||
+	    !ASSERT_OK(set_cgroup_avoid(slice_fd), "set_slice_avoid"))
+		goto out;
+
+	if (spawn_holder(&inherited_child, "avoid.slice/svc", 32 * MB, 0) ||
+	    spawn_holder(&unmarked, "unmarked_big", 32 * MB, 0) ||
+	    spawn_holder(&nonroot, "nonroot_omit", 20 * MB, 0) ||
+	    spawn_holder(&prio_hi, "prio_small", 12 * MB, 0))
+		goto out;
+
+	if (!ASSERT_OK(set_cgroup_priority(prio_hi.fd, 200), "set_prio_200") ||
+	    !ASSERT_OK(set_cgroup_omit(nonroot.fd), "set_nonroot_omit") ||
+	    !ASSERT_OK(fchown(nonroot.fd, 65534, 65534), "chown_nonroot"))
+		goto out;
+
+	/* First reclaim picks prio_small (+200) over larger unmarked_big (0). */
+	{
+		__u64 base_oom = read_stat_fd(stats_fd,
+					      OOM_THRESHOLD_STAT_OOM_DECLARED);
+
+		if (create_deficit(cfg_fd, ctx.test_base_id, 4 * MB))
+			goto out;
+		if (!ASSERT_OK(wait_terminated(&prio_hi), "prio_small_killed"))
+			goto out;
+		ASSERT_TRUE(wait_stat_above(stats_fd,
+					    OOM_THRESHOLD_STAT_OOM_DECLARED,
+					    base_oom),
+			    "prio_small_oom_declared");
+	}
+	if (ASSERT_OK(read_decision(dec_fd, &dec), "read_decision_prio"))
+		ASSERT_EQ(dec.target_cgid, prio_hi.id, "target_was_prio_small");
+	assert_survived(&unmarked, "unmarked_survived_round1");
+	assert_survived(&nonroot, "nonroot_survived_round1");
+	assert_survived(&inherited_child, "inherited_avoid_survived");
+
+	/* Raise proactive_min_priority to +100: remaining 0/-500 cgroups spared. */
+	if (!ASSERT_OK(set_threshold_config(cfg_fd, 0, ctx.test_base_id),
+		       "pause_target") ||
+	    !ASSERT_OK(set_proactive_min_priority(min_prio_fd, 100), "raise_min_prio"))
+		goto out;
+	{
+		__u64 base_oom = read_stat_fd(stats_fd,
+					      OOM_THRESHOLD_STAT_OOM_DECLARED);
+
+		if (create_deficit(cfg_fd, ctx.test_base_id, 4 * MB))
+			goto out;
+		ASSERT_TRUE(wait_stat_above(stats_fd,
+					    OOM_THRESHOLD_STAT_OOM_DECLARED,
+					    base_oom),
+			    "runs_with_high_min");
+		assert_survived(&unmarked, "unmarked_spared_under_min_100");
+		assert_survived(&nonroot, "nonroot_spared_under_min_100");
+		assert_survived(&inherited_child, "inherited_spared_under_min_100");
+	}
+out:
+	if (slice_fd >= 0)
+		close(slice_fd);
+	holder_cleanup(&inherited_child);
+	holder_cleanup(&nonroot);
+	holder_cleanup(&unmarked);
+	holder_cleanup(&prio_hi);
+	ctx_cleanup(&ctx);
+}
+
+static void test_pgscan_delta_ranking(void)
+{
+	struct threshold_ctx ctx;
+	struct holder idle_big, thrash_small;
+	struct oomd_decision dec;
+	__u64 base_oom;
+	int stats_fd, cfg_fd, dec_fd, err, i;
+
+	if (ctx_setup(&ctx, false))
+		return;
+	holder_init(&idle_big);
+	holder_init(&thrash_small);
+	stats_fd = bpf_map__fd(ctx.skel->maps.stats);
+	cfg_fd = bpf_map__fd(ctx.skel->maps.config);
+	dec_fd = bpf_map__fd(ctx.react_skel->maps.oomd_decisions);
+
+	if (spawn_holder(&idle_big, "idle_big", 40 * MB, 0) ||
+	    spawn_holder(&thrash_small, "thrash_small", 12 * MB, 0))
+		goto out;
+
+	/* Start pgscan sampler after holders exist so sample 1 baselines them. */
+	if (!ASSERT_OK(run_syscall_prog(ctx.react_skel->progs.start),
+		       "start_pgscan"))
+		goto out;
+	for (i = 0; i < 100 &&
+	     __atomic_load_n(&ctx.react_skel->bss->pgscan_samples,
+			     __ATOMIC_ACQUIRE) < 1; i++)
+		usleep(20000);
+	if (!ASSERT_GE(__atomic_load_n(&ctx.react_skel->bss->pgscan_samples,
+				       __ATOMIC_ACQUIRE), 1, "baseline_sample"))
+		goto out;
+	if (!ASSERT_OK(run_syscall_prog(ctx.react_skel->progs.stop),
+		       "pause_pgscan"))
+		goto out;
+
+	err = memory_holder_trigger_pgscan(thrash_small.path);
+	if (err == -EOPNOTSUPP) {
+		printf("%s:SKIP: clean file-cache reclaim unsupported\n",
+		       __func__);
+		test__skip();
+		goto out;
+	}
+	if (!ASSERT_OK(err, "trigger_pgscan"))
+		goto out;
+
+	if (!ASSERT_OK(run_syscall_prog(ctx.react_skel->progs.start),
+		       "resume_pgscan"))
+		goto out;
+	for (i = 0; i < 100 &&
+	     __atomic_load_n(&ctx.react_skel->bss->pgscan_samples,
+			     __ATOMIC_ACQUIRE) < 2; i++)
+		usleep(20000);
+	if (!ASSERT_GE(__atomic_load_n(&ctx.react_skel->bss->pgscan_samples,
+				       __ATOMIC_ACQUIRE), 2,
+		       "post_trigger_sample"))
+		goto out;
+	/* Freeze the recorded delta so a quiet next tick cannot clear it before the 1s poll. */
+	if (!ASSERT_OK(run_syscall_prog(ctx.react_skel->progs.stop),
+		       "stop_pgscan"))
+		goto out;
+
+	base_oom = read_stat_fd(stats_fd, OOM_THRESHOLD_STAT_OOM_DECLARED);
+	if (create_deficit(cfg_fd, ctx.test_base_id, 4 * MB))
+		goto out;
+	if (!ASSERT_OK(wait_terminated(&thrash_small), "thrash_small_killed"))
+		goto out;
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOM_THRESHOLD_STAT_OOM_DECLARED,
+				    base_oom),
+		    "pgscan_oom_declared");
+	assert_survived(&idle_big, "idle_big_survived");
+	if (ASSERT_OK(read_decision(dec_fd, &dec), "read_decision_pgscan"))
+		ASSERT_EQ(dec.target_cgid, thrash_small.id, "target_was_thrash");
+out:
+	holder_cleanup(&thrash_small);
+	holder_cleanup(&idle_big);
+	ctx_cleanup(&ctx);
+}
+
+static void test_oom_group_and_reactive_allocation_oom(void)
+{
+	struct threshold_ctx ctx;
+	struct holder leaf_a, leaf_b, exempt_task;
+	struct memory_holder reactive_alloc;
+	int grp_fd = -1, alloc_fd = -1, cfg_fd, status = 0;
+	char grp_path[128], alloc_path[128], pbuf[32];
+
+	memory_holder_init(&reactive_alloc);
+	if (ctx_setup(&ctx, false))
+		return;
+	holder_init(&leaf_a);
+	holder_init(&leaf_b);
+	holder_init(&exempt_task);
+	cfg_fd = bpf_map__fd(ctx.skel->maps.config);
+
+	/*
+	 * Create a memory.oom.group=1 parent with two child cgroups and verify
+	 * proactive threshold OOM terminates both children while sparing an
+	 * OOM_SCORE_ADJ_MIN task in a sibling cgroup.
+	 */
+	snprintf(grp_path, sizeof(grp_path), "%s/group.slice", TEST_BASE_CG);
+	grp_fd = create_and_get_cgroup(grp_path);
+	if (!ASSERT_GE(grp_fd, 0, "create_group_slice") ||
+	    !ASSERT_OK(write_cgroup_file(grp_path, "cgroup.subtree_control",
+					 "+memory"), "group_memory") ||
+	    !ASSERT_OK(write_cgroup_file(grp_path, "memory.oom.group", "1"),
+		       "set_oom_group"))
+		goto out;
+
+	if (spawn_holder(&leaf_a, "group.slice/a", 20 * MB, 0) ||
+	    spawn_holder(&leaf_b, "group.slice/b", 20 * MB, 0) ||
+	    spawn_holder(&exempt_task, "exempt_cg", 12 * MB, -1000))
+		goto out;
+
+	if (create_deficit(cfg_fd, ctx.test_base_id, 4 * MB))
+		goto out;
+	ASSERT_OK(wait_terminated(&leaf_a), "group_leaf_a_killed");
+	ASSERT_OK(wait_terminated(&leaf_b), "group_leaf_b_killed");
+	assert_survived(&exempt_task, "exempt_survived");
+
+	/*
+	 * Pause threshold and verify a reactive allocation OOM inside a
+	 * user.oomd_avoid=1 (-500) cgroup is still handled by oomd_reactive
+	 * even though proactive_min_priority defaults to 0.
+	 */
+	if (!ASSERT_OK(set_threshold_config(cfg_fd, 0, ctx.test_base_id),
+		       "pause_target"))
+		goto out;
+
+	snprintf(alloc_path, sizeof(alloc_path), "%s/avoid_alloc", TEST_BASE_CG);
+	alloc_fd = create_and_get_cgroup(alloc_path);
+	if (!ASSERT_GE(alloc_fd, 0, "create_alloc_cg") ||
+	    !ASSERT_OK(set_cgroup_avoid(alloc_fd), "set_alloc_avoid"))
+		goto out;
+	snprintf(pbuf, sizeof(pbuf), "%lu", 16 * MB);
+	if (!ASSERT_OK(write_cgroup_file(alloc_path, "memory.max", pbuf),
+		       "set_alloc_max"))
+		goto out;
+	write_cgroup_file(alloc_path, "memory.swap.max", "0");
+
+	if (!ASSERT_OK(memory_holder_spawn(&reactive_alloc, 64 * MB, MB, 0, false),
+		       "spawn_reactive_alloc"))
+		goto out;
+	snprintf(pbuf, sizeof(pbuf), "%d", reactive_alloc.pid);
+	if (!ASSERT_OK(write_cgroup_file(alloc_path, "cgroup.procs", pbuf),
+		       "place_reactive_alloc") ||
+	    !ASSERT_OK(memory_holder_start(&reactive_alloc), "start_reactive_alloc"))
+		goto out;
+
+	if (ASSERT_EQ(waitpid(reactive_alloc.pid, &status, 0),
+		      reactive_alloc.pid, "wait_reactive_alloc")) {
+		reactive_alloc.pid = -1;
+		ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			    "reactive_alloc_killed");
+	}
+out:
+	memory_holder_cleanup(&reactive_alloc);
+	if (alloc_fd >= 0)
+		close(alloc_fd);
+	if (grp_fd >= 0)
+		close(grp_fd);
+	holder_cleanup(&exempt_task);
+	holder_cleanup(&leaf_b);
+	holder_cleanup(&leaf_a);
+	ctx_cleanup(&ctx);
+}
+
+void serial_test_oomd_threshold(void)
+{
+	if (test__start_subtest("no_reclaim_above_target"))
+		test_no_reclaim_above_target();
+	if (test__start_subtest("default_min_priority_protects_avoid_and_omit"))
+		test_default_min_priority_protects_avoid_and_omit();
+	if (test__start_subtest("priority_xattr_selection"))
+		test_priority_xattr_selection();
+	if (test__start_subtest("pgscan_delta_ranking"))
+		test_pgscan_delta_ranking();
+	if (test__start_subtest("oom_group_and_reactive_allocation_oom"))
+		test_oom_group_and_reactive_allocation_oom();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oomd_threshold.c b/tools/testing/selftests/bpf/progs/test_oomd_threshold.c
new file mode 100644
index 000000000000..b89577b1e5a0
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oomd_threshold.c
@@ -0,0 +1,2 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "../../../../kernel/bpf/preload/oomd/oomd_threshold.bpf.c"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

