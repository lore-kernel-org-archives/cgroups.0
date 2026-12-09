Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841192;
	b=fjKhhRWNbk0xvMIFkM9ERIMs00d43Hu35OWUr8ZbGYRFVTq5EBGfnCyJ1bscOXUQAfUY
	 QpDLXQsuDjC+uHwcmdOExHtU32BEWVwgc0rfrQBz+FgJ4hn/+48BvyhtPjKhTJ69t7l1E
	 x80tcTXOER6oVLW6VDOmlrzN6tPo0WWp8iwOksSerAOEU32iwPANXm9k/KqtiaCTclNps
	 lmK5MXPgGNW8vKYWNnKLyEuhPgoAUSOpF6H46+w5vy5OhOgH6GOpysaFnHCq4djR8AXTp
	 c25aGWRLI9UY8I46QTrr1Nf8DMXE9aFWUgCd1FzmT0XuAv4Vdj7nQzmlIHGx41tKBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HapHZ+3r42GlDnn/BAxXrQtWC2RrtXRF6U+FNVKVYD4=;
	b=yWBeLVq9qn5DJ+idhlZADwCoyCxCc4Tvit9PPTZALvq+JM33rkY3A8C+ebLhx19lQS/y
	 R37ogqtvme0WsV6r1ezhJu6KH6WD9uWIdNmDpb//1r+7iiTBfgvFTsugmb2ZBxLiDX3FI
	 whAvljp2DgrkCbrNYqn1kCs9t/IpEh/CAzWbAD9pggezSBNbTJzvd8caQ2za3Zf0ot4hN
	 MffgvNq6idReZpI8JZbl/R148Xl7QB66Ej3Fg9wbnLZ53iWXLzVl1aCENgLpcR0M+enMZ
	 R5gm7FGALOe8B+KqlvCcyHeliH1gZrTFkT+c3optj2qidNufTDJGCOxSdn3LGDioZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YPGtNbUm;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CDE60A3829
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CDE60A3829
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YPGtNbUm
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b597558c4cso1599636b6e.1
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 10:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841190; x=1797445990; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HapHZ+3r42GlDnn/BAxXrQtWC2RrtXRF6U+FNVKVYD4=;
        b=YPGtNbUm+VUmMJrfwvNpmcIH4S0Mzs32+t0meTeA7wGpvrfQG8iUBynPjDr22p3pOI
         Z9L+StrAEyXcQUodhMmS2/qmrrOdFW+Fs/FklHbPMwDtKEEWetcx8wuU7jH0gAojuUld
         vtfAFg7Jrzymu+sG0a9BZabc8s0MW+kzl6zyLFSqsKrTLyocfVcO2udYYy2nLim8PNzh
         IP5mBEOeErOan7+TK4x8Q8o92zl1DRCAGuAtqK1anPBO6+1V3EOtoktuvs4mG5gzl9OB
         5HHAlNC4tjV2Dg6w5xQicaUp9QoXsX4C4vKOdCVlgRADa+7y2gslagMYk1TKI3gogi5h
         kAUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841190; x=1797445990;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HapHZ+3r42GlDnn/BAxXrQtWC2RrtXRF6U+FNVKVYD4=;
        b=gxY1/gQWAE3bXX5HWYekG+Z9X+JhlcsIZxDuSOp+utAhJIMYtayXFSVgF/QibrPvO2
         LyhK3QcMsTGFjWGl/f5pvO1u5fQVtavWRtVZUJu4EDh3RSCGfi63r4ON871QdbVYy/j4
         fi5i5eDrWXAC+dupg1qS73TWuLyZJgj1barQtT84xB9LQtzNMejEnOide/fb5tB+0CUl
         hQGLCgdjSyz90DnBvNT90JEDsn+QHmfg+8U8MHeGNiZRmOePVpdHdjDMsUX7yfrWc01R
         GwpU4ViZdfiuKKRUH4v+yFO47DvvGefYsGCSqMwN9Ky2AWVYx4OsvSmUupzXxmuCcGWn
         fS0Q==
X-Forwarded-Encrypted: i=1; AL+hErFoW2Y5q58P8iA5XPyB3qXDJkdSr7kfAqpcMJvyeA8e5bdXs3DnWXDwGe1IWLmkwPzfg44c63Iu@vger.kernel.org
X-Gm-Message-State: APuU4Z+pEcvQ3Nfxmmp/C214S+iqLNvVF+zXay/8gmVhbD6GlCEkFKkc
	WT9r132gYnt7UX7ZYjx0xDAGyPLb+5ProrwWkdg0QfnPfDDcfGuTpTWJR2cEZX5yVNJ3Y7UvP4g
	gGwDPTSNuIw==
X-Received: from iopd7.prod.google.com ([2002:a05:6602:25c7:b0:9c7:7f8f:934f])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f4d:b0:57f:2520:a55e
 with SMTP id 5614622812f47-57f93de83efmr2889844b6e.44.1796841190248; Wed, 09
 Dec 2026 10:33:10 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:28 -0800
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
Message-ID: <20261209183232.2129429-10-bgardon@google.com>
Subject: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style BPF
 OOM policy source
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

Add a standalone systemd-oomd style BPF OOM policy under
kernel/bpf/preload/oom/reactive-systemd-oomd/.

The policy evaluates leaf cgroups and memory.oom.group cgroups, honors
optional per-cgroup preferences (OMIT/AVOID) from oomd_policies, and
ranks candidates by pgscan delta with memory.current as a tie-breaker.
With an empty oomd_policies map, it works out of the box.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New patch adding the systemd-oomd style BPF OOM policy source under
  kernel/bpf/preload/oom/reactive-systemd-oomd/ (split out from the
  generated light skeleton headers and kernel loader for easier review).

---
 .../oom/reactive-systemd-oomd/.gitignore      |   1 +
 .../oom/reactive-systemd-oomd/Makefile        |  67 +++
 .../preload/oom/reactive-systemd-oomd/README  |   5 +
 .../oom/reactive-systemd-oomd/oomd.bpf.c      | 555 ++++++++++++++++++
 .../preload/oom/reactive-systemd-oomd/oomd.h  |  30 +
 5 files changed, 658 insertions(+)
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/.gitignore
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/Makefile
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/README
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.h

diff --git a/kernel/bpf/preload/oom/reactive-systemd-oomd/.gitignore b/kernel/bpf/preload/oom/reactive-systemd-oomd/.gitignore
new file mode 100644
index 000000000000..16ff3c79ed15
--- /dev/null
+++ b/kernel/bpf/preload/oom/reactive-systemd-oomd/.gitignore
@@ -0,0 +1 @@
+.output
diff --git a/kernel/bpf/preload/oom/reactive-systemd-oomd/Makefile b/kernel/bpf/preload/oom/reactive-systemd-oomd/Makefile
new file mode 100644
index 000000000000..3b9908e24072
--- /dev/null
+++ b/kernel/bpf/preload/oom/reactive-systemd-oomd/Makefile
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: GPL-2.0
+OUTPUT := .output
+abs_out := $(abspath $(OUTPUT))
+
+CLANG ?= clang
+LLC ?= llc
+LLVM_STRIP ?= llvm-strip
+
+TOOLS_PATH := $(abspath ../../../../../tools)
+BPFTOOL_SRC := $(TOOLS_PATH)/bpf/bpftool
+BPFTOOL_OUTPUT := $(abs_out)/bpftool
+DEFAULT_BPFTOOL := $(BPFTOOL_OUTPUT)/bootstrap/bpftool
+BPFTOOL ?= $(DEFAULT_BPFTOOL)
+
+LIBBPF_SRC := $(TOOLS_PATH)/lib/bpf
+LIBBPF_OUTPUT := $(abs_out)/libbpf
+LIBBPF_DESTDIR := $(LIBBPF_OUTPUT)
+LIBBPF_INCLUDE := $(LIBBPF_DESTDIR)/include
+BPFOBJ := $(LIBBPF_OUTPUT)/libbpf.a
+
+INCLUDES := -I$(OUTPUT) -I$(LIBBPF_INCLUDE) -I$(TOOLS_PATH)/include/uapi
+CFLAGS := -g -Wall
+
+ifeq ($(V),1)
+Q =
+msg =
+else
+Q = @
+msg = @printf '  %-8s %s%s\n' "$(1)" "$(notdir $(2))" "$(if $(3), $(3))";
+MAKEFLAGS += --no-print-directory
+submake_extras := feature_display=0
+endif
+
+.DELETE_ON_ERROR:
+
+.PHONY: all clean
+
+all: oomd.lskel-little-endian.h
+
+big: oomd.lskel-big-endian.h
+
+clean:
+	$(call msg,CLEAN)
+	$(Q)rm -rf $(OUTPUT)
+
+oomd.lskel-%.h: $(OUTPUT)/%/oomd.bpf.o | $(BPFTOOL)
+	$(call msg,GEN-SKEL,$@)
+	$(Q)$(BPFTOOL) gen skeleton -L $< > $@
+
+$(OUTPUT)/%/oomd.bpf.o: oomd.bpf.c oomd.h $(BPFOBJ) | $(OUTPUT)
+	$(call msg,BPF,$@)
+	$(Q)mkdir -p $(@D)
+	$(Q)$(CLANG) -g -O2 --target=bpf -m$* $(INCLUDES)		      \
+		 -c $(filter %.c,$^) -o $@ &&				      \
+	$(LLVM_STRIP) -g $@
+
+$(OUTPUT) $(LIBBPF_OUTPUT) $(BPFTOOL_OUTPUT):
+	$(call msg,MKDIR,$@)
+	$(Q)mkdir -p $@
+
+$(BPFOBJ): $(wildcard $(LIBBPF_SRC)/*.[ch] $(LIBBPF_SRC)/Makefile) | $(LIBBPF_OUTPUT)
+	$(Q)$(MAKE) $(submake_extras) -C $(LIBBPF_SRC)			       \
+		    OUTPUT=$(abspath $(dir $@))/ prefix=		       \
+		    DESTDIR=$(LIBBPF_DESTDIR) $(abspath $@) install_headers
+
+$(DEFAULT_BPFTOOL): | $(BPFTOOL_OUTPUT)
+	$(Q)$(MAKE) $(submake_extras) -C $(BPFTOOL_SRC)	OUTPUT=$(BPFTOOL_OUTPUT)/ bootstrap
diff --git a/kernel/bpf/preload/oom/reactive-systemd-oomd/README b/kernel/bpf/preload/oom/reactive-systemd-oomd/README
new file mode 100644
index 000000000000..688b2f7d2989
--- /dev/null
+++ b/kernel/bpf/preload/oom/reactive-systemd-oomd/README
@@ -0,0 +1,5 @@
+WARNING:
+If you change "oomd.bpf.c" or "oomd.h", run "make -j" in this directory to
+rebuild "oomd.lskel-little-endian.h", and "make -j big" to rebuild
+"oomd.lskel-big-endian.h". Commit both resulting headers.
+See Documentation/bpf/bpf_devel_QA.rst
diff --git a/kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c b/kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c
new file mode 100644
index 000000000000..c89d7560886d
--- /dev/null
+++ b/kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c
@@ -0,0 +1,555 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <stdbool.h>
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
+#include "oomd.h"
+
+/*
+ * Kernel-internal constants not exposed in UAPI <linux/bpf.h>. This program
+ * builds standalone (without vmlinux.h) so its light skeletons can be
+ * regenerated without a full kernel build, matching preload/iterators.
+ */
+#define PF_KTHREAD		0x00200000
+#define CSS_TASK_ITER_PROCS	(1U << 0)
+#define MMF_OOM_SKIP		21
+#define OOMD_MAX_ANCESTOR_DEPTH	16
+#define OOMD_MAX_RETRY_TASKS	4
+
+/*
+ * Minimal CO-RE kernel struct stubs for the fields accessed below.
+ * preserve_access_index relocates all field offsets against the target
+ * kernel's BTF at load time (works on both Clang and GCC-BPF).
+ */
+struct kernfs_node {
+	__u64 id;
+} __attribute__((preserve_access_index));
+
+struct cgroup {
+	struct kernfs_node *kn;
+	int nr_descendants;
+} __attribute__((preserve_access_index));
+
+struct cgroup_subsys_state {
+	struct cgroup *cgroup;
+	struct cgroup_subsys_state *parent;
+} __attribute__((preserve_access_index));
+
+struct mem_cgroup {
+	struct cgroup_subsys_state css;
+	bool oom_group;
+} __attribute__((preserve_access_index));
+
+typedef struct {
+	unsigned long __mm_flags[1];
+} __attribute__((preserve_access_index)) mm_flags_t;
+
+struct mm_struct {
+	mm_flags_t flags;
+} __attribute__((preserve_access_index));
+
+struct signal_struct {
+	short oom_score_adj;
+	struct mm_struct *oom_mm;
+} __attribute__((preserve_access_index));
+
+struct task_struct {
+	unsigned int flags;
+	int pid;
+	int tgid;
+	struct mm_struct *mm;
+	struct task_struct *real_parent;
+	void *vfork_done;
+	struct signal_struct *signal;
+} __attribute__((preserve_access_index));
+
+struct oom_control {
+	struct mem_cgroup *memcg;
+} __attribute__((preserve_access_index));
+
+struct bpf_oom_ops {
+	int (*handle_out_of_memory)(struct oom_control *oc,
+				    struct cgroup *cgrp);
+	char name[64];
+} __attribute__((preserve_access_index));
+
+enum node_stat_item {
+	PGSCAN_KSWAPD,
+	PGSCAN_DIRECT,
+	PGSCAN_KHUGEPAGED,
+	PGSCAN_PROACTIVE,
+};
+
+struct bpf_iter_css {
+	__u64 __opaque[3];
+} __attribute__((aligned(8)));
+
+struct bpf_iter_css_task {
+	__u64 __opaque[1];
+} __attribute__((aligned(8)));
+
+void bpf_rcu_read_lock(void) __ksym;
+void bpf_rcu_read_unlock(void) __ksym;
+int bpf_iter_css_new(struct bpf_iter_css *it, struct cgroup_subsys_state *start,
+		     unsigned int flags) __ksym;
+struct cgroup_subsys_state *bpf_iter_css_next(struct bpf_iter_css *it) __ksym;
+void bpf_iter_css_destroy(struct bpf_iter_css *it) __ksym;
+int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
+			  struct cgroup_subsys_state *css,
+			  unsigned int flags) __ksym;
+struct task_struct *bpf_iter_css_task_next(struct bpf_iter_css_task *it) __ksym;
+void bpf_iter_css_task_destroy(struct bpf_iter_css_task *it) __ksym;
+struct task_struct *bpf_task_acquire(struct task_struct *p) __ksym;
+void bpf_task_release(struct task_struct *p) __ksym;
+struct mem_cgroup *bpf_get_root_mem_cgroup(void) __ksym;
+struct mem_cgroup *bpf_get_mem_cgroup(struct cgroup_subsys_state *css) __ksym;
+void bpf_put_mem_cgroup(struct mem_cgroup *memcg) __ksym;
+unsigned long bpf_mem_cgroup_usage(struct mem_cgroup *memcg) __ksym;
+unsigned long bpf_mem_cgroup_page_state(struct mem_cgroup *memcg, int idx) __ksym;
+void bpf_mem_cgroup_flush_stats(struct mem_cgroup *memcg) __ksym;
+int bpf_oom_kill_process(struct oom_control *oc, struct task_struct *task,
+			 const char *message__str) __ksym;
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	__uint(type, BPF_MAP_TYPE_HASH);
+	__uint(max_entries, 1024);
+	__type(key, __u64);
+	__type(value, struct oomd_policy);
+} oomd_policies SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, struct oomd_decision);
+} oomd_decisions SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_LRU_HASH);
+	__uint(max_entries, 4096);
+	__type(key, __u64);
+	__type(value, __u64);
+} oomd_pgscan_state SEC(".maps");
+
+static __u64 cgroup_id(struct cgroup *cgrp)
+{
+	return cgrp ? BPF_CORE_READ(cgrp, kn, id) : 0;
+}
+
+static bool oom_mm_is_active(struct mm_struct *mm)
+{
+	unsigned long flags = 0;
+
+	if (!mm)
+		return false;
+
+	BPF_CORE_READ_INTO(&flags, mm, flags.__mm_flags[0]);
+	return !(flags & (1UL << MMF_OOM_SKIP));
+}
+
+static __u8 oomd_effective_preference(struct cgroup_subsys_state *css,
+				      struct cgroup_subsys_state *root_css)
+{
+	__u8 pref = OOMD_PREFERENCE_NONE;
+	struct cgroup_subsys_state *cur = css;
+	int i;
+
+	for (i = 0; i < OOMD_MAX_ANCESTOR_DEPTH && cur; i++) {
+		struct cgroup *cgrp = BPF_CORE_READ(cur, cgroup);
+		__u64 cgid = cgroup_id(cgrp);
+		struct oomd_policy *policy;
+
+		if (cgid) {
+			policy = bpf_map_lookup_elem(&oomd_policies, &cgid);
+			if (policy &&
+			    policy->preference <= OOMD_PREFERENCE_OMIT &&
+			    policy->preference > pref) {
+				pref = policy->preference;
+				if (pref == OOMD_PREFERENCE_OMIT)
+					return pref;
+			}
+		}
+
+		if (cur == root_css)
+			break;
+		cur = BPF_CORE_READ(cur, parent);
+	}
+
+	return pref;
+}
+
+static bool task_eligible(struct task_struct *task)
+{
+	struct mm_struct *mm;
+
+	if (!task)
+		return false;
+
+	/* Skip kernel threads. */
+	if (BPF_CORE_READ(task, flags) & PF_KTHREAD)
+		return false;
+
+	/* Skip init (PID 1). */
+	if (BPF_CORE_READ(task, tgid) == 1)
+		return false;
+
+	/* Skip tasks without a live address space or already reaped (MMF_OOM_SKIP). */
+	mm = BPF_CORE_READ(task, mm);
+	if (!oom_mm_is_active(mm))
+		return false;
+
+	/* Skip tasks currently in vfork(), which bpf_oom_kill_process() rejects. */
+	if (BPF_CORE_READ(task, vfork_done) &&
+	    BPF_CORE_READ(task, real_parent, mm) == mm)
+		return false;
+
+	/* Skip tasks explicitly protected from OOM selection. */
+	if (BPF_CORE_READ(task, signal, oom_score_adj) == OOM_SCORE_ADJ_MIN)
+		return false;
+
+	return true;
+}
+
+/* Return true if memcg (or any descendant) contains at least one eligible task. */
+static bool mem_cgroup_has_eligible_task(struct mem_cgroup *memcg)
+{
+	struct cgroup_subsys_state *pos;
+	struct task_struct *task;
+	bool has_eligible = false;
+
+	bpf_for_each(css, pos, &memcg->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+
+		if (!m)
+			continue;
+		bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
+			if (task_eligible(task)) {
+				has_eligible = true;
+				break;
+			}
+		}
+		bpf_put_mem_cgroup(m);
+		if (has_eligible)
+			break;
+	}
+
+	return has_eligible;
+}
+
+/* Return true if any task in memcg (or its descendants) is already exiting via OOM. */
+static bool mem_cgroup_has_oom_target(struct mem_cgroup *memcg)
+{
+	struct cgroup_subsys_state *pos;
+	struct task_struct *task;
+	bool has_target = false;
+
+	bpf_for_each(css, pos, &memcg->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+
+		if (!m)
+			continue;
+		bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
+			if (oom_mm_is_active(BPF_CORE_READ(task, signal, oom_mm))) {
+				has_target = true;
+				break;
+			}
+		}
+		bpf_put_mem_cgroup(m);
+		if (has_target)
+			break;
+	}
+
+	return has_target;
+}
+
+static __u64 memcg_pgscan(struct mem_cgroup *memcg)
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
+static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
+{
+	__u64 *last = bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
+	__u64 delta = pgscan;
+
+	if (last) {
+		if (pgscan >= *last)
+			delta = pgscan - *last;
+		*last = pgscan;
+	} else {
+		bpf_map_update_elem(&oomd_pgscan_state, &cgid, &pgscan, BPF_ANY);
+	}
+
+	return delta;
+}
+
+static bool oomd_better_candidate(__u8 pref, __u64 delta, __u64 usage,
+				  __u8 best_pref, __u64 best_delta,
+				  __u64 best_usage, bool have_best)
+{
+	if (!have_best)
+		return true;
+
+	if (pref != best_pref)
+		return pref < best_pref;
+
+	if (delta != best_delta)
+		return delta > best_delta;
+
+	return usage > best_usage;
+}
+
+static int oomd_terminate_task(struct oom_control *oc, struct task_struct *task,
+			       struct oomd_decision *decision)
+{
+	int ret;
+
+	ret = bpf_oom_kill_process(oc, task, "bpf systemd-oomd policy");
+	if (decision) {
+		decision->terminate_ret = ret;
+		if (!ret)
+			decision->terminated_pid = BPF_CORE_READ(task, pid);
+	}
+
+	return ret ? 0 : 1;
+}
+
+static bool tgid_already_tried(int tgid, int *tried, int nr_tried)
+{
+	int i;
+
+	for (i = 0; i < OOMD_MAX_RETRY_TASKS; i++) {
+		if (i >= nr_tried)
+			break;
+		if (tried[i] == tgid)
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * Terminate an eligible task in the chosen cgroup. When memory.oom.group is
+ * enabled on chosen (or an ancestor), bpf_oom_kill_process() delegates
+ * recursive group termination to the kernel OOM handler; otherwise it
+ * terminates an eligible task in the chosen leaf cgroup, retrying up to
+ * OOMD_MAX_RETRY_TASKS thread groups if bpf_oom_kill_process() rejects a
+ * candidate (e.g., -EBUSY on vfork or -ESRCH if it just exited).
+ */
+static int oomd_terminate_memcg(struct oom_control *oc, struct mem_cgroup *chosen,
+				struct oomd_decision *decision)
+{
+	int tried_tgids[OOMD_MAX_RETRY_TASKS] = {};
+	int attempt, nr_tried = 0;
+
+	for (attempt = 0; attempt < OOMD_MAX_RETRY_TASKS; attempt++) {
+		struct cgroup_subsys_state *pos;
+		struct task_struct *task, *target = NULL;
+		int tgid = 0;
+		int ret;
+
+		/*
+		 * Walk descendants as well as chosen itself so non-leaf
+		 * memory.oom.group candidates (which hold no direct tasks in
+		 * cgroup v2) still yield an eligible task for
+		 * bpf_oom_kill_process().
+		 */
+		bpf_rcu_read_lock();
+		bpf_for_each(css, pos, &chosen->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+			struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+
+			if (!m)
+				continue;
+			bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
+				if (!task_eligible(task))
+					continue;
+				tgid = BPF_CORE_READ(task, tgid);
+				if (tgid_already_tried(tgid, tried_tgids, nr_tried))
+					continue;
+				target = bpf_task_acquire(task);
+				if (target)
+					break;
+			}
+			bpf_put_mem_cgroup(m);
+			if (target)
+				break;
+		}
+		bpf_rcu_read_unlock();
+
+		if (!target)
+			return 0;
+
+		if (oom_mm_is_active(BPF_CORE_READ(target, signal, oom_mm))) {
+			if (decision)
+				decision->terminated_pid = BPF_CORE_READ(target, pid);
+			bpf_task_release(target);
+			return 1;
+		}
+
+		ret = oomd_terminate_task(oc, target, decision);
+		bpf_task_release(target);
+		if (ret)
+			return ret;
+
+		if (nr_tried < OOMD_MAX_RETRY_TASKS)
+			tried_tgids[nr_tried++] = tgid;
+	}
+
+	return 0;
+}
+
+/*
+ * A systemd-oomd-style OOM policy:
+ *
+ * - candidates are leaf cgroups, or cgroups marked with memory.oom.group;
+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs can be
+ *   supplied through oomd_policies, keyed by cgroup id;
+ * - "omit" cgroups are ignored and "avoid" cgroups are ranked last;
+ * - the primary score is memory.stat pgscan delta, with memory.current as the
+ *   tie breaker;
+ * - when memory.oom.group is set, bpf_oom_kill_process() delegates recursive
+ *   group behavior to the kernel OOM handler for the selected task;
+ * - at hard OOM we still allow the memory.current tie breaker to select a
+ *   cgroup when all pgscan deltas are zero, so the kernel can make progress.
+ */
+SEC("struct_ops.s/handle_out_of_memory")
+int BPF_PROG(oomd_out_of_memory, struct oom_control *oc,
+	     struct cgroup *attached_cgrp)
+{
+	struct mem_cgroup *root_memcg = oc->memcg;
+	struct mem_cgroup *memcg, *chosen = NULL;
+	struct cgroup_subsys_state *css_pos;
+	struct oomd_decision *decision;
+	__u8 preference, best_preference = OOMD_PREFERENCE_NONE;
+	__u64 usage, pgscan, delta, cgid;
+	__u64 best_usage = 0, best_delta = 0;
+	bool have_best = false;
+	__u32 zero = 0;
+	int ret = 0;
+
+	if (root_memcg)
+		root_memcg = bpf_get_mem_cgroup(&root_memcg->css);
+	else
+		root_memcg = bpf_get_root_mem_cgroup();
+
+	if (!root_memcg)
+		return 0;
+
+	/* Back off without overwriting decision while a prior target exits */
+	bpf_rcu_read_lock();
+	if (mem_cgroup_has_oom_target(root_memcg)) {
+		bpf_rcu_read_unlock();
+		ret = 1;
+		goto out_put_root;
+	}
+	bpf_rcu_read_unlock();
+
+	decision = bpf_map_lookup_elem(&oomd_decisions, &zero);
+	if (decision)
+		__builtin_memset(decision, 0, sizeof(*decision));
+
+	bpf_mem_cgroup_flush_stats(root_memcg);
+
+	bpf_rcu_read_lock();
+	bpf_for_each(css, css_pos, &root_memcg->css,
+		     BPF_CGROUP_ITER_DESCENDANTS_POST) {
+		struct cgroup *cgrp = BPF_CORE_READ(css_pos, cgroup);
+		bool is_leaf, is_oom_group;
+
+		/* A cgroup is a live leaf when it has no live descendants. */
+		is_leaf = BPF_CORE_READ(cgrp, nr_descendants) == 0;
+
+		memcg = bpf_get_mem_cgroup(css_pos);
+		if (!memcg)
+			continue;
+
+		is_oom_group = BPF_CORE_READ(memcg, oom_group);
+		if (!is_leaf && !is_oom_group) {
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		cgid = cgroup_id(cgrp);
+		preference = oomd_effective_preference(css_pos, &root_memcg->css);
+
+		if (preference == OOMD_PREFERENCE_OMIT) {
+			if (decision)
+				decision->skipped_omit++;
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		usage = bpf_mem_cgroup_usage(memcg);
+		pgscan = memcg_pgscan(memcg);
+		if (pgscan == 0 && usage == 0) {
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		if (!mem_cgroup_has_eligible_task(memcg)) {
+			if (decision)
+				decision->skipped_ineligible++;
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		delta = oomd_pgscan_delta(cgid, pgscan);
+
+		if (decision)
+			decision->scanned_candidates++;
+
+		if (oomd_better_candidate(preference, delta, usage,
+					  best_preference, best_delta,
+					  best_usage, have_best)) {
+			best_preference = preference;
+			best_delta = delta;
+			best_usage = usage;
+			have_best = true;
+
+			if (chosen)
+				bpf_put_mem_cgroup(chosen);
+			chosen = bpf_get_mem_cgroup(&memcg->css);
+
+			if (decision)
+				decision->target_cgid = cgid;
+		}
+
+		bpf_put_mem_cgroup(memcg);
+	}
+	bpf_rcu_read_unlock();
+
+	if (chosen) {
+		ret = oomd_terminate_memcg(oc, chosen, decision);
+		bpf_put_mem_cgroup(chosen);
+	}
+
+out_put_root:
+	bpf_put_mem_cgroup(root_memcg);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops bpf_oomd_ops = {
+	.name = "bpf_oomd",
+	.handle_out_of_memory = (void *)oomd_out_of_memory,
+};
diff --git a/kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.h b/kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.h
new file mode 100644
index 000000000000..9bcb4bef0a5f
--- /dev/null
+++ b/kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __BPF_PRELOAD_OOMD_H
+#define __BPF_PRELOAD_OOMD_H
+
+#include <linux/types.h>
+
+#define OOM_SCORE_ADJ_MIN	(-1000)
+
+enum oomd_preference {
+	OOMD_PREFERENCE_NONE,
+	OOMD_PREFERENCE_AVOID,
+	OOMD_PREFERENCE_OMIT,
+};
+
+struct oomd_policy {
+	__u8 preference;
+	__u8 _pad[7];
+};
+
+struct oomd_decision {
+	__u64 target_cgid;
+	__u64 terminated_pid;
+	__u64 scanned_candidates;
+	__u64 skipped_omit;
+	__u64 skipped_ineligible;
+	__s32 terminate_ret;
+	__u32 _pad;
+};
+
+#endif /* __BPF_PRELOAD_OOMD_H */
-- 
2.56.1.987.g2ec0ab4260-goog

