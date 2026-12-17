Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550356;
	b=bstZ8pAOFQTrmEc9mD0iXdGIhlN8ZGqEBiaN94USpPKuASUP/yiBiGHllfwsy6Ie4Rqr
	 j00Wvk15U5zEEmz6JJv4Bd5XjQFNQ3ku710PAR/HXnR+Bpnghajutr8uuXMtJTiq1jaTw
	 8QisUv0YK3U0sTHuR6FHzIwzRvo23vOdfyBKHL6R2AzPr3qYPu6eCAn0c7/np9Ab+QTCl
	 Kg+QPZb+caFe2iJmUDP0TF34EtzcOjexbJsoOJMawN0nukI3euNYqss3ntxjuKBkSJv29
	 YOOpq0A/8rM2ZD68r3q0ogT/hr/2VsKEzmogWtHINShPwOZVA7Z1S9v/5D+FAZEaM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=krJqRPp3JsRPRPt0KXagVf781cOmgzC/mIcO0FA8LVs=;
	b=g1VyVVLr4rCQR7QXSA3DGXvCjZEK4u/ebdK+fqaVynFp2LXXwmAwrVDchI27cL+tEmY1
	 QVMrolXSDxm73UN3PBuTYlROx9YMuhMd5+iKeB/JiZIqzamUYhueWdSyJwyrul6+BS/T9
	 BJvTrROMn8JHTgRlWtHe19Ow75WnIEM3gz1npUSxrmP/331M9sXYrU9ugDubaU/K1HITU
	 QDrwB8eum8Nos3tezbiATUmVX5H2h7LtV3XS/siT3E6GeGFHqGOzNRt5tAqii2513YsXr
	 /xupcvASX91mnTJLFroINcDbtkK6uN8tiPYh6p+bGsszbLGpVYx2w7I72+rgzd5Twxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kkd3oBNP;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DFA606A32F
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DFA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kkd3oBNP
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b37620eb73so1800349b6e.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550354; x=1798155154; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krJqRPp3JsRPRPt0KXagVf781cOmgzC/mIcO0FA8LVs=;
        b=kkd3oBNPsGB43UOgI/kuCx4jPawLtacjrko97REYp99lSiAnXqgprEHxKoLqqTt+3U
         FYpsAsAQKHm1fZ9pqbzhSJhAt04kKm9d1s0NtpiClRBGIfzaCuV5tvlIY8hoC6l9ry12
         mh9fzrPznHRbL2ctvWu8kmoC0ysEWFjNhAteA050ZYh6MNFgPDPXHFvf0IavBXx+gkHv
         hwdLKg14YGYCLkfY6cqCHGPI0T3knOsTjiioN+KV+/QcY7PmLCvpiyt3sK++caF0U007
         CKL8tOKqpLDQzKkG71kutE3EfoxaqSEaP90ChIjo8EYl5a2fy1EHrmnoKXqCT4wEkqIp
         qc5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550354; x=1798155154;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krJqRPp3JsRPRPt0KXagVf781cOmgzC/mIcO0FA8LVs=;
        b=YiK2aQtZYydraa0qtNCCFm2wrImr1bZozRfASO7fgWMhaEZbCTMiLyJW+5G3msVq3G
         fqAdI2jRSmmmT0zd8KeY7FdJQp8S0Lw5Boo02EB8Va4O8Q7e9Qbi0tjmwPXj6jy4GSbR
         K9UcRQEeiqIkBh1aCwD00kB8vFJjMd/CO5lEumpRrDn16zoCOq/lMOhX7YSLTO9Art6R
         NyN2jfhW8oiKxr1iB64iT8XScvlZYfiKgxv2rW62lgqVHqfrzIfL6wzI+HAWN3KKh21/
         zzj4gDtnJyxb9ZaZZGTEhID/HGfJFR44hkYyozeklyJhsB0e/fDdHzcEcx+nyCYwVXIV
         en7Q==
X-Forwarded-Encrypted: i=1; AL+hErG0pF8Xn0L2YrtVypiczsHOYkJwDQmhtYITR/53nkkNXUW6hmqVQEq7+08VJarIVSNQbj+lYzQO@vger.kernel.org
X-Gm-Message-State: AB4q+uEqo80zDjnQcwNj/bQ0jsXscIGzB9FrQVNAMMepPBir32oT9fwh
	JBY7g0n8shOWDvVNV7/ybcRQhAKlQP0rW138Bq92VC9OD1t+/b1ARjj+VJ9sQZ9TO6FbiqzoBbW
	HeR68lr6SwA==
X-Received: from ilbeu8-n1.prod.google.com ([2002:a05:6e02:2f08:10b0:53c:f2dd:1e17])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:250f:b0:4cb:f21b:6f91
 with SMTP id 5614622812f47-582716e289fmr2372825b6e.36.1797550354011; Thu, 17
 Dec 2026 15:32:34 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:39 -0800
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
Message-ID: <823033597b20cd1ac4a37ab3df0941966d06de3b.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 10/36] bpf, preload, oomd: add reactive policy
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

Add a standalone BPF OOMd reactive policy which selects cgroups to
terminate similar to systemd-oomd. It is called reactive because it is
invoked in response to the kernel declaring an OOM. Shared CO-RE stubs
and cgroup lookup helpers live in oomd_common.bpf.h, while xattr policy
parsing and cgroup selection/termination live in
oomd_cgroup_priority.bpf.h and oomd_cgroup_selection.bpf.h.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Suggested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Replaced the cgroup-ID-keyed oomd_policies BPF map with root-owned
  cgroup xattrs (user.oomd_omit, user.oomd_avoid) read via
  bpf_cgroup_read_xattr().
- Switched to greedy top-down DFS candidate selection with backtracking
  and whole-cgroup termination of all eligible tasks (dropping
  per-process oom_score_adj ranking), factored into
  kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h and
  oomd_cgroup_priority.bpf.h (keeping only minimal shared CO-RE stubs
  and cgroup lookup helpers in oomd_common.bpf.h).
- Included UAPI <linux/oom.h> and <asm-generic/errno-base.h> directly
  instead of redefining OOM_SCORE_ADJ_MIN and EINVAL.
- Renamed policy files to kernel/bpf/preload/oomd/oomd_reactive.* and
  split pgscan delta ranking and scalar user.oomd_priority into
  subsequent commits.

v4 -> v5:
- New patch adding the reactive BPF OOMd policy source (split out from
  the generated light skeleton headers and kernel loader for easier
  review).
---
 kernel/bpf/preload/oomd/.gitignore            |   1 +
 kernel/bpf/preload/oomd/Makefile              |  82 +++
 kernel/bpf/preload/oomd/README                |   9 +
 .../preload/oomd/oomd_cgroup_priority.bpf.h   | 139 +++++
 .../preload/oomd/oomd_cgroup_selection.bpf.h  | 541 ++++++++++++++++++
 kernel/bpf/preload/oomd/oomd_common.bpf.h     | 106 ++++
 kernel/bpf/preload/oomd/oomd_reactive.bpf.c   |  99 ++++
 kernel/bpf/preload/oomd/oomd_reactive.h       |  17 +
 8 files changed, 994 insertions(+)
 create mode 100644 kernel/bpf/preload/oomd/.gitignore
 create mode 100644 kernel/bpf/preload/oomd/Makefile
 create mode 100644 kernel/bpf/preload/oomd/README
 create mode 100644 kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_common.bpf.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_reactive.bpf.c
 create mode 100644 kernel/bpf/preload/oomd/oomd_reactive.h

diff --git a/kernel/bpf/preload/oomd/.gitignore b/kernel/bpf/preload/oomd/.gitignore
new file mode 100644
index 000000000000..b67c661cfb5c
--- /dev/null
+++ b/kernel/bpf/preload/oomd/.gitignore
@@ -0,0 +1 @@
+.output/
diff --git a/kernel/bpf/preload/oomd/Makefile b/kernel/bpf/preload/oomd/Makefile
new file mode 100644
index 000000000000..27612c4c6a37
--- /dev/null
+++ b/kernel/bpf/preload/oomd/Makefile
@@ -0,0 +1,82 @@
+# SPDX-License-Identifier: GPL-2.0
+OUTPUT := .output
+abs_out := $(abspath $(OUTPUT))
+
+CLANG ?= clang
+LLC ?= llc
+LLVM_STRIP ?= llvm-strip
+
+TOOLS_PATH := $(abspath ../../../../tools)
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
+POLICIES := oomd_reactive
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
+.PHONY: all big clean
+
+all: $(addsuffix .lskel-little-endian.h,$(POLICIES))
+
+big: $(addsuffix .lskel-big-endian.h,$(POLICIES))
+
+clean:
+	$(call msg,CLEAN)
+	$(Q)rm -rf $(OUTPUT)
+
+%.lskel-little-endian.h: $(OUTPUT)/little-endian/%.bpf.o | $(BPFTOOL)
+	$(call msg,GEN-SKEL,$@)
+	$(Q)$(BPFTOOL) gen skeleton -L $< > $@
+
+%.lskel-big-endian.h: $(OUTPUT)/big-endian/%.bpf.o | $(BPFTOOL)
+	$(call msg,GEN-SKEL,$@)
+	$(Q)$(BPFTOOL) gen skeleton -L $< > $@
+
+OOMD_BPF_HDRS := oomd_common.bpf.h oomd_cgroup_priority.bpf.h oomd_cgroup_selection.bpf.h
+
+$(OUTPUT)/little-endian/%.bpf.o: %.bpf.c %.h $(OOMD_BPF_HDRS) $(BPFOBJ) | $(OUTPUT)
+	$(call msg,BPF,$@)
+	$(Q)mkdir -p $(@D)
+	$(Q)$(CLANG) -g -O2 --target=bpf -mlittle-endian $(INCLUDES)	      \
+		 -c $(filter %.c,$^) -o $@ &&				      \
+	$(LLVM_STRIP) -g $@
+
+$(OUTPUT)/big-endian/%.bpf.o: %.bpf.c %.h $(OOMD_BPF_HDRS) $(BPFOBJ) | $(OUTPUT)
+	$(call msg,BPF,$@)
+	$(Q)mkdir -p $(@D)
+	$(Q)$(CLANG) -g -O2 --target=bpf -mbig-endian $(INCLUDES)	      \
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
diff --git a/kernel/bpf/preload/oomd/README b/kernel/bpf/preload/oomd/README
new file mode 100644
index 000000000000..7879df21e0f0
--- /dev/null
+++ b/kernel/bpf/preload/oomd/README
@@ -0,0 +1,9 @@
+BPF OOMd Built-in Policies (Preload Light Skeletons)
+====================================================
+
+If you change any `oomd_*.bpf.c` or `oomd_*.h` file in this directory, run:
+
+    make -C kernel/bpf/preload/oomd -j all big && make -C kernel/bpf/preload/oomd clean
+
+and commit the regenerated `*.lskel-{little,big}-endian.h` headers.
+See Documentation/bpf/bpf_devel_QA.rst.
diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h b/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
new file mode 100644
index 000000000000..a51183be7ea5
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
@@ -0,0 +1,139 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Root-owned cgroup xattr policy resolution for BPF OOMd.
+ *
+ * Reads systemd-oomd-style cgroup xattrs (user.oomd_omit, user.oomd_avoid)
+ * only on root-owned cgroups so unprivileged users cannot exempt delegated
+ * subtrees.
+ */
+#ifndef __BPF_PRELOAD_OOMD_CGROUP_PRIORITY_BPF_H
+#define __BPF_PRELOAD_OOMD_CGROUP_PRIORITY_BPF_H
+
+#include "oomd_common.bpf.h"
+
+#define OOMD_XATTR_BUF_SZ	16
+#define OOMD_S_IWGRP		00020
+#define OOMD_S_IWOTH		00002
+#define OOMD_S_ISVTX		01000
+
+int bpf_cgroup_read_xattr(struct cgroup *cgroup, const char *name__str,
+			  struct bpf_dynptr *value_p) __ksym;
+
+/*
+ * Only honor user.oomd_omit / user.oomd_avoid on root-owned cgroups that are
+ * not writable by non-root users via group/world permissions, so unprivileged
+ * users cannot exempt their own delegated subtrees.
+ * A NULL kernfs_iattrs means default ownership (UID 0, GID 0).
+ */
+static __always_inline bool oomd_cgroup_is_root_owned(struct cgroup *cgrp)
+{
+	struct kernfs_node *kn = NULL;
+	struct kernfs_iattrs *iattr = NULL;
+	__u32 uid = 0, gid = 0;
+	__u16 mode = 0;
+
+	if (!cgrp)
+		return false;
+	if (BPF_CORE_READ_INTO(&kn, cgrp, kn) < 0 || !kn)
+		return false;
+	if (BPF_CORE_READ_INTO(&mode, kn, mode) < 0)
+		return false;
+	if (BPF_CORE_READ_INTO(&iattr, kn, iattr) < 0)
+		return false;
+	if (iattr) {
+		if (BPF_CORE_READ_INTO(&uid, iattr, ia_uid.val) < 0)
+			return false;
+		if (BPF_CORE_READ_INTO(&gid, iattr, ia_gid.val) < 0)
+			return false;
+	}
+	if (uid != 0)
+		return false;
+	if (!(mode & OOMD_S_ISVTX)) {
+		if (mode & OOMD_S_IWOTH)
+			return false;
+		if ((mode & OOMD_S_IWGRP) && gid != 0)
+			return false;
+	}
+	return true;
+}
+
+static __always_inline bool oomd_cgroup_xattr_is_true(struct cgroup *cgrp,
+						      const char *name,
+						      char *buf, __u32 buf_sz)
+{
+	struct bpf_dynptr dptr;
+	int ret;
+
+	bpf_dynptr_from_mem(buf, buf_sz, 0, &dptr);
+	ret = bpf_cgroup_read_xattr(cgrp, name, &dptr);
+	if (ret <= 0)
+		return false;
+
+	/* Accept "1" with or without trailing NUL. */
+	return buf[0] == '1' && (ret == 1 || (ret == 2 && buf[1] == '\0'));
+}
+
+enum oomd_xattr_policy {
+	OOMD_POLICY_OMIT = -2,
+	OOMD_POLICY_AVOID = -1,
+	OOMD_POLICY_NONE = 0,
+};
+
+/*
+ * Read the local root-owned xattr policy on @cgrp. Returns true and stores
+ * the policy in @out if an xattr is set, or false if unset (caller inherits
+ * parent policy). Caller must hold bpf_rcu_read_lock().
+ */
+static __always_inline bool
+oomd_cgroup_xattr_policy(struct cgroup *cgrp, char *buf, __u32 buf_sz,
+			 int *out)
+{
+	if (!cgrp || !oomd_cgroup_is_root_owned(cgrp))
+		return false;
+	if (oomd_cgroup_xattr_is_true(cgrp, "user.oomd_omit", buf, buf_sz)) {
+		*out = OOMD_POLICY_OMIT;
+		return true;
+	}
+	if (oomd_cgroup_xattr_is_true(cgrp, "user.oomd_avoid", buf, buf_sz)) {
+		*out = OOMD_POLICY_AVOID;
+		return true;
+	}
+	return false;
+}
+
+/*
+ * Resolve the effective base policy for @css from @css and its root-owned
+ * ancestors. Returns false if @css or any root-owned ancestor is omitted;
+ * otherwise stores the nearest root-owned policy (default OOMD_POLICY_NONE)
+ * in @out_prio. Caller must hold bpf_rcu_read_lock().
+ */
+static __always_inline bool
+oomd_resolve_base_policy(struct cgroup_subsys_state *css,
+			 char *buf, __u32 buf_sz, int *out_prio)
+{
+	struct cgroup_subsys_state *pos;
+	bool found = false, omit = false;
+	int prio = OOMD_POLICY_NONE;
+
+	bpf_for_each(css, pos, css, BPF_CGROUP_ITER_ANCESTORS_UP) {
+		int val = 0;
+
+		if (!oomd_cgroup_xattr_policy(pos->cgroup, buf, buf_sz, &val))
+			continue;
+		if (val <= OOMD_POLICY_OMIT) {
+			omit = true;
+			break;
+		}
+		if (!found) {
+			prio = val;
+			found = true;
+		}
+	}
+	if (omit)
+		return false;
+	if (out_prio)
+		*out_prio = prio;
+	return true;
+}
+
+#endif /* __BPF_PRELOAD_OOMD_CGROUP_PRIORITY_BPF_H */
diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
new file mode 100644
index 000000000000..b6f361b88940
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
@@ -0,0 +1,541 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * BPF OOMd cgroup candidate selection and whole-cgroup termination.
+ *
+ * Candidate selection follows a systemd-oomd-style model:
+ *  - Special xattrs user.oomd_omit and user.oomd_avoid can be set on cgroups owned by root
+ *  - In case of an OOM, a search will be performed to select a cgroup to terminate
+ *  - Cgroups with user.oomd_omit and their children are exempt
+ *  - Cgroups with user.oomd_avoid will only be chosen if no unmarked candidates can be found
+ *  - Ties between cgroups with the same xattr annotation will be broken by memory usage
+ *  - The search will traverse the cgroup hierarchy, greedily descending into the best
+ *    non-leaf candidate at each level.
+ *  - If the best candidate is a leaf or has memory.oom.group set, it will be terminated.
+ */
+#ifndef __BPF_PRELOAD_OOMD_CGROUP_SELECTION_BPF_H
+#define __BPF_PRELOAD_OOMD_CGROUP_SELECTION_BPF_H
+
+#include "oomd_common.bpf.h"
+#include "oomd_cgroup_priority.bpf.h"
+
+/* Kernel-internal constants not exposed in UAPI headers. */
+#define PF_KTHREAD		0x00200000
+#define CSS_ONLINE		(1U << 1)
+#define CSS_TASK_ITER_PROCS	(1U << 0)
+#define CSS_TASK_ITER_WITH_DEAD	(1U << 2)
+#define MMF_OOM_SKIP		21
+
+/* Must be powers of two; indices are masked with (N - 1). */
+#define OOMD_MAX_DFS_DEPTH	32
+#define OOMD_MAX_DFS_STEPS	512
+#define OOMD_MAX_WALK_CGROUPS	64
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
+enum oom_constraint {
+	CONSTRAINT_NONE,
+	CONSTRAINT_CPUSET,
+	CONSTRAINT_MEMORY_POLICY,
+	CONSTRAINT_MEMCG,
+};
+
+struct oom_control {
+	struct mem_cgroup *memcg;
+	enum oom_constraint constraint;
+	bool bpf_declared;
+} __attribute__((preserve_access_index));
+
+struct bpf_oom_ops {
+	int (*handle_out_of_memory)(struct oom_control *oc,
+				    struct cgroup *cgrp);
+	char name[64];
+} __attribute__((preserve_access_index));
+
+struct bpf_iter_css_task {
+	__u64 __opaque[1];
+} __attribute__((aligned(8)));
+
+int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
+			  struct cgroup_subsys_state *css,
+			  unsigned int flags) __ksym;
+struct task_struct *bpf_iter_css_task_next(struct bpf_iter_css_task *it) __ksym;
+void bpf_iter_css_task_destroy(struct bpf_iter_css_task *it) __ksym;
+struct task_struct *bpf_task_acquire(struct task_struct *p) __ksym;
+void bpf_task_release(struct task_struct *p) __ksym;
+int bpf_oom_kill_process(struct oom_control *oc, struct task_struct *task,
+			 const char *message__str) __ksym;
+
+static __always_inline bool oomd_cgroup_populated(struct cgroup *cgrp)
+{
+	return BPF_CORE_READ(cgrp, self.nr_populated_csets) +
+	       BPF_CORE_READ(cgrp, self.nr_populated_children);
+}
+
+static __always_inline bool oomd_mm_is_active(struct mm_struct *mm)
+{
+	unsigned long flags = 0;
+
+	if (!mm)
+		return false;
+
+	if (BPF_CORE_READ_INTO(&flags, mm, flags.__mm_flags[0]) < 0)
+		return false;
+	return !(flags & (1UL << MMF_OOM_SKIP));
+}
+
+static __always_inline bool oomd_task_eligible(struct task_struct *task)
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
+	if (!oomd_mm_is_active(mm))
+		return false;
+
+	/* Skip tasks currently in vfork(), which bpf_oom_kill_process() rejects. */
+	if (BPF_CORE_READ(task, vfork_done) &&
+	    BPF_CORE_READ(task, real_parent, mm) == mm)
+		return false;
+
+	/* Skip tasks explicitly protected from OOM selection. */
+	if (BPF_CORE_READ(task, signal, oom_score_adj) <= OOM_SCORE_ADJ_MIN)
+		return false;
+
+	return true;
+}
+
+static __always_inline bool
+oomd_memcg_has_local_eligible_task(struct mem_cgroup *m)
+{
+	struct task_struct *task;
+
+	bpf_for_each(css_task, task, &m->css, 0) {
+		if (oomd_task_eligible(task))
+			return true;
+	}
+	return false;
+}
+
+/* Return true if memcg (or any descendant) contains at least one eligible task. */
+static __always_inline bool oomd_mem_cgroup_has_eligible_task(struct mem_cgroup *memcg)
+{
+	struct cgroup_subsys_state *pos;
+	bool has_eligible = false;
+
+	bpf_for_each(css, pos, &memcg->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m;
+
+		if (!(BPF_CORE_READ(pos, flags) & CSS_ONLINE) ||
+		    !BPF_CORE_READ(pos, nr_populated_csets))
+			continue;
+		m = bpf_get_mem_cgroup(pos);
+		if (!m)
+			continue;
+		has_eligible = oomd_memcg_has_local_eligible_task(m);
+		bpf_put_mem_cgroup(m);
+		if (has_eligible)
+			break;
+	}
+
+	return has_eligible;
+}
+
+/* Return true if any task in memcg (or its descendants) is already exiting via OOM. */
+static __always_inline bool oomd_mem_cgroup_has_oom_target(struct mem_cgroup *memcg)
+{
+	struct cgroup_subsys_state *pos;
+	struct task_struct *task;
+	bool has_target = false;
+
+	bpf_for_each(css, pos, &memcg->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m;
+
+		if (!(BPF_CORE_READ(pos, flags) & CSS_ONLINE) ||
+		    !BPF_CORE_READ(pos, nr_populated_csets))
+			continue;
+		m = bpf_get_mem_cgroup(pos);
+		if (!m)
+			continue;
+		bpf_for_each(css_task, task, &m->css,
+			     CSS_TASK_ITER_PROCS | CSS_TASK_ITER_WITH_DEAD) {
+			if (oomd_mm_is_active(BPF_CORE_READ(task, signal, oom_mm))) {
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
+/* Scratch state for oomd_select_victim_memcg(); caller supplies map-backed storage. */
+struct oomd_select_state {
+	__u64 gen;
+	__u64 stack_cgids[OOMD_MAX_DFS_DEPTH];
+	int stack_prios[OOMD_MAX_DFS_DEPTH];
+	__u64 walk_ids[OOMD_MAX_WALK_CGROUPS];
+	char xattr_buf[OOMD_XATTR_BUF_SZ];
+};
+
+struct oomd_select_stats {
+	__u64 scanned_candidates;
+	__u64 skipped_omit;
+	__u64 skipped_ineligible;
+};
+
+struct oomd_select_opts {
+	void *visited_map;
+	bool skip_base;
+	bool tiebreak_cgid;
+};
+
+struct oomd_best_child {
+	__u64 cgid;
+	__u64 usage;
+	int prio;
+	bool has_child;
+	bool found;
+};
+
+/* Scan online children of @cur and pick the highest-ranked unvisited one. */
+static __always_inline void
+oomd_select_best_child(struct mem_cgroup *cur, int cur_prio, __u64 gen,
+		       struct oomd_select_state *st,
+		       const struct oomd_select_opts *opts,
+		       struct oomd_select_stats *stats,
+		       struct oomd_best_child *best)
+{
+	struct cgroup_subsys_state *pos;
+
+	best->cgid = 0;
+	best->usage = 0;
+	best->prio = OOMD_POLICY_OMIT;
+	best->has_child = false;
+	best->found = false;
+
+	bpf_rcu_read_lock();
+	bpf_for_each(css, pos, &cur->css, BPF_CGROUP_ITER_CHILDREN) {
+		struct mem_cgroup *child;
+		struct cgroup *ccgrp;
+		__u64 ccgid, usage, *seen;
+		int cprio = cur_prio;
+
+		if (!(BPF_CORE_READ(pos, flags) & CSS_ONLINE))
+			continue;
+		child = bpf_get_mem_cgroup(pos);
+		if (!child)
+			continue;
+		best->has_child = true;
+
+		ccgrp = pos->cgroup;
+		ccgid = oomd_cgroup_id(ccgrp);
+		if (!ccgid) {
+			bpf_put_mem_cgroup(child);
+			continue;
+		}
+
+		seen = bpf_map_lookup_elem(opts->visited_map, &ccgid);
+		if (seen && *seen == gen) {
+			bpf_put_mem_cgroup(child);
+			continue;
+		}
+
+		if (!ccgrp || !oomd_cgroup_populated(ccgrp)) {
+			bpf_put_mem_cgroup(child);
+			continue;
+		}
+
+		oomd_cgroup_xattr_policy(ccgrp, st->xattr_buf,
+					 sizeof(st->xattr_buf), &cprio);
+		if (cprio <= OOMD_POLICY_OMIT) {
+			if (stats)
+				stats->skipped_omit++;
+			bpf_put_mem_cgroup(child);
+			continue;
+		}
+
+		usage = bpf_mem_cgroup_usage(child);
+		if (!usage) {
+			bpf_put_mem_cgroup(child);
+			continue;
+		}
+
+		if (!best->found || cprio > best->prio ||
+		    (cprio == best->prio && usage > best->usage) ||
+		    (opts->tiebreak_cgid && cprio == best->prio &&
+		     usage == best->usage && ccgid > best->cgid)) {
+			best->prio = cprio;
+			best->usage = usage;
+			best->cgid = ccgid;
+			best->found = true;
+		}
+
+		bpf_put_mem_cgroup(child);
+	}
+	bpf_rcu_read_unlock();
+}
+
+/*
+ * Select a target cgroup under @base_memcg via greedy DFS with
+ * backtracking (using a generation-tagged LRU hash map in @opts->visited_map).
+ * Stops immediately if @base_memcg or any root-owned ancestor is marked "omit".
+ * Treats leaf cgroups and non-root memory.oom.group cgroups as selectable units
+ * and backtracks when a unit has no eligible tasks.
+ *
+ * Caller must NOT hold bpf_rcu_read_lock(). Returns an acquired mem_cgroup
+ * reference (caller releases with bpf_put_mem_cgroup()) or NULL.
+ */
+static __always_inline struct mem_cgroup *
+oomd_select_victim_memcg(struct mem_cgroup *base_memcg,
+			 struct oomd_select_state *st,
+			 const struct oomd_select_opts *opts,
+			 __u64 *out_cgid, struct oomd_select_stats *stats)
+{
+	struct cgroup *base_cgrp;
+	struct mem_cgroup *chosen = NULL;
+	__u64 gen, base_cgid = 0;
+	int base_prio = OOMD_POLICY_NONE;
+	__u32 depth = 0;
+	int step;
+
+	bpf_rcu_read_lock();
+	base_cgrp = BPF_CORE_READ(base_memcg, css.cgroup);
+	if (!base_cgrp || !oomd_cgroup_populated(base_cgrp)) {
+		bpf_rcu_read_unlock();
+		return NULL;
+	}
+	if (!oomd_resolve_base_policy(&base_memcg->css, st->xattr_buf,
+				      sizeof(st->xattr_buf), &base_prio)) {
+		bpf_rcu_read_unlock();
+		if (stats)
+			stats->skipped_omit++;
+		return NULL;
+	}
+	base_cgid = oomd_cgroup_id(base_cgrp);
+	bpf_rcu_read_unlock();
+
+	if (!base_cgid)
+		return NULL;
+
+	gen = ++st->gen;
+	if (!gen)
+		gen = ++st->gen;
+
+	st->stack_cgids[0] = base_cgid;
+	st->stack_prios[0] = base_prio;
+
+	bpf_for(step, 0, OOMD_MAX_DFS_STEPS) {
+		__u32 d = depth & (OOMD_MAX_DFS_DEPTH - 1);
+		__u64 cur_cgid = st->stack_cgids[d];
+		int cur_prio = st->stack_prios[d];
+		struct oomd_best_child best = {};
+		struct mem_cgroup *cur;
+		bool is_oom_group, is_depth_cap;
+
+		if (depth == 0) {
+			bpf_rcu_read_lock();
+			cur = bpf_get_mem_cgroup(&base_memcg->css);
+			bpf_rcu_read_unlock();
+		} else {
+			cur = oomd_memcg_from_id(cur_cgid);
+		}
+		if (!cur) {
+			if (depth == 0)
+				break;
+			bpf_map_update_elem(opts->visited_map, &cur_cgid, &gen,
+					    BPF_ANY);
+			depth--;
+			continue;
+		}
+
+		is_oom_group = !(depth == 0 && opts->skip_base) &&
+			       BPF_CORE_READ(cur, oom_group);
+		is_depth_cap = depth + 1 >= OOMD_MAX_DFS_DEPTH;
+
+		/* If oom.group is not set and the depth cap not reached, traverse down a level. */
+		if (!is_oom_group && !is_depth_cap)
+			oomd_select_best_child(cur, cur_prio, gen, st, opts,
+					       stats, &best);
+
+		/* Descend into the highest-ranked unvisited child. */
+		if (best.found) {
+			bpf_put_mem_cgroup(cur);
+			if (depth + 1 < OOMD_MAX_DFS_DEPTH) {
+				depth++;
+				st->stack_cgids[depth & (OOMD_MAX_DFS_DEPTH - 1)] = best.cgid;
+				st->stack_prios[depth & (OOMD_MAX_DFS_DEPTH - 1)] = best.prio;
+			} else {
+				bpf_map_update_elem(opts->visited_map,
+						    &best.cgid, &gen, BPF_ANY);
+			}
+			continue;
+		}
+
+		/* Terminal candidate (oom.group or leaf within depth cap): select if eligible. */
+		if (is_oom_group ||
+		    (!is_depth_cap && !best.has_child &&
+		     !(depth == 0 && opts->skip_base))) {
+			bool has_elig;
+
+			bpf_rcu_read_lock();
+			has_elig = oomd_mem_cgroup_has_eligible_task(cur);
+			bpf_rcu_read_unlock();
+
+			if (has_elig) {
+				if (stats)
+					stats->scanned_candidates++;
+				if (out_cgid)
+					*out_cgid = cur_cgid;
+				chosen = cur;
+				break;
+			}
+			if (stats)
+				stats->skipped_ineligible++;
+		}
+
+		/* No eligible candidate here; mark visited and backtrack up a level. */
+		bpf_map_update_elem(opts->visited_map, &cur_cgid, &gen,
+				    BPF_ANY);
+		bpf_put_mem_cgroup(cur);
+		if (depth == 0)
+			break;
+		depth--;
+	}
+
+	return chosen;
+}
+
+static __always_inline __u32
+oomd_collect_populated_cgroups(struct mem_cgroup *root, __u64 *walk_ids)
+{
+	struct cgroup_subsys_state *pos;
+	__u32 nr = 0;
+
+	bpf_rcu_read_lock();
+	bpf_for_each(css, pos, &root->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct cgroup *cgrp = pos->cgroup;
+		struct mem_cgroup *m;
+		bool has_elig;
+		__u64 cgid;
+
+		if (nr >= OOMD_MAX_WALK_CGROUPS)
+			break;
+		if (!cgrp || !(BPF_CORE_READ(pos, flags) & CSS_ONLINE) ||
+		    !BPF_CORE_READ(pos, nr_populated_csets))
+			continue;
+		m = bpf_get_mem_cgroup(pos);
+		if (!m)
+			continue;
+		has_elig = oomd_memcg_has_local_eligible_task(m);
+		bpf_put_mem_cgroup(m);
+		if (!has_elig)
+			continue;
+		cgid = oomd_cgroup_id(cgrp);
+		if (cgid)
+			walk_ids[nr++] = cgid;
+	}
+	bpf_rcu_read_unlock();
+
+	return nr;
+}
+
+/*
+ * Terminate all eligible tasks in @chosen (and any populated descendants, e.g.
+ * for a non-leaf memory.oom.group unit) via bpf_oom_kill_process(). Skips tasks
+ * already carrying an active oom_mm so a memory.oom.group pass does not trigger
+ * duplicate reports, without returning early in case the first task exits via
+ * task_will_free_mem().
+ *
+ * Caller must be in sleepable context without bpf_rcu_read_lock(). Returns 1
+ * if at least one task was terminated or already exiting via OOM, else 0.
+ */
+static __always_inline int
+oomd_terminate_memcg(struct oom_control *oc, struct mem_cgroup *chosen,
+		     __u64 *walk_ids, const char *msg, __u64 *out_pid,
+		     __s32 *out_ret, __u32 *out_terminated)
+{
+	__u32 nr, terminated = 0;
+	int i, handled = 0;
+
+	nr = oomd_collect_populated_cgroups(chosen, walk_ids);
+
+	bpf_for(i, 0, nr) {
+		struct mem_cgroup *m;
+		struct task_struct *task;
+		__u64 cgid = walk_ids[i & (OOMD_MAX_WALK_CGROUPS - 1)];
+
+		m = oomd_memcg_from_id(cgid);
+		if (!m)
+			continue;
+
+		bpf_for_each(css_task, task, &m->css, 0) {
+			struct task_struct *t;
+			int err;
+
+			if (!oomd_task_eligible(task))
+				continue;
+			if (oomd_mm_is_active(BPF_CORE_READ(task, signal, oom_mm))) {
+				if (!terminated && out_pid && !*out_pid)
+					*out_pid = BPF_CORE_READ(task, pid);
+				handled = 1;
+				continue;
+			}
+
+			t = bpf_task_acquire(task);
+			if (!t)
+				continue;
+			err = bpf_oom_kill_process(oc, t, msg);
+			if (out_ret && !terminated)
+				*out_ret = err;
+			if (!err) {
+				if (out_pid && !*out_pid)
+					*out_pid = BPF_CORE_READ(t, pid);
+				terminated++;
+				handled = 1;
+			}
+			bpf_task_release(t);
+		}
+		bpf_put_mem_cgroup(m);
+	}
+
+	if (out_terminated)
+		*out_terminated = terminated;
+	return handled;
+}
+
+#endif /* __BPF_PRELOAD_OOMD_CGROUP_SELECTION_BPF_H */
diff --git a/kernel/bpf/preload/oomd/oomd_common.bpf.h b/kernel/bpf/preload/oomd/oomd_common.bpf.h
new file mode 100644
index 000000000000..80479434dc35
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_common.bpf.h
@@ -0,0 +1,106 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Minimal shared CO-RE kernel struct stubs, kfunc declarations, and cgroup
+ * lookup helpers used across built-in BPF OOMd policies.
+ *
+ * Built-in BPF OOMd policies build standalone (without vmlinux.h) so their
+ * light skeletons can be regenerated without a full kernel build.
+ * preserve_access_index relocates all field offsets against the target
+ * kernel's BTF at load time (works on both Clang and GCC-BPF).
+ */
+#ifndef __BPF_PRELOAD_OOMD_COMMON_BPF_H
+#define __BPF_PRELOAD_OOMD_COMMON_BPF_H
+
+#include <stdbool.h>
+#include <asm-generic/errno-base.h>
+#include <linux/bpf.h>
+#include <linux/types.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
+
+#ifndef OOM_SCORE_ADJ_MIN
+#define OOM_SCORE_ADJ_MIN	(-1000)
+#endif
+#ifndef OOM_SCORE_ADJ_MAX
+#define OOM_SCORE_ADJ_MAX	1000
+#endif
+
+typedef struct {
+	__u32 val;
+} kuid_t;
+
+typedef struct {
+	__u32 val;
+} kgid_t;
+
+struct kernfs_iattrs {
+	kuid_t ia_uid;
+	kgid_t ia_gid;
+} __attribute__((preserve_access_index));
+
+struct kernfs_node {
+	__u64 id;
+	__u16 mode;
+	struct kernfs_iattrs *iattr;
+} __attribute__((preserve_access_index));
+
+struct cgroup_subsys_state {
+	struct cgroup *cgroup;
+	unsigned int flags;
+	int nr_populated_csets;
+	int nr_populated_children;
+} __attribute__((preserve_access_index));
+
+struct cgroup {
+	struct cgroup_subsys_state self;
+	struct kernfs_node *kn;
+} __attribute__((preserve_access_index));
+
+struct page_counter {
+	unsigned long max;
+} __attribute__((preserve_access_index));
+
+struct mem_cgroup {
+	struct cgroup_subsys_state css;
+	bool oom_group;
+	struct page_counter memory;
+} __attribute__((preserve_access_index));
+
+struct bpf_iter_css {
+	__u64 __opaque[3];
+} __attribute__((aligned(8)));
+
+void bpf_rcu_read_lock(void) __ksym;
+void bpf_rcu_read_unlock(void) __ksym;
+int bpf_iter_css_new(struct bpf_iter_css *it, struct cgroup_subsys_state *start,
+		     unsigned int flags) __ksym;
+struct cgroup_subsys_state *bpf_iter_css_next(struct bpf_iter_css *it) __ksym;
+void bpf_iter_css_destroy(struct bpf_iter_css *it) __ksym;
+struct cgroup *bpf_cgroup_from_id(__u64 cgid) __ksym;
+void bpf_cgroup_release(struct cgroup *cgrp) __ksym;
+struct mem_cgroup *bpf_get_root_mem_cgroup(void) __ksym;
+struct mem_cgroup *bpf_get_mem_cgroup(struct cgroup_subsys_state *css) __ksym;
+void bpf_put_mem_cgroup(struct mem_cgroup *memcg) __ksym;
+unsigned long bpf_mem_cgroup_usage(struct mem_cgroup *memcg) __ksym;
+
+static __always_inline __u64 oomd_cgroup_id(struct cgroup *cgrp)
+{
+	return cgrp ? BPF_CORE_READ(cgrp, kn, id) : 0;
+}
+
+static __always_inline struct mem_cgroup *oomd_memcg_from_id(__u64 cgid)
+{
+	struct cgroup *cgrp = bpf_cgroup_from_id(cgid);
+	struct mem_cgroup *memcg;
+
+	if (!cgrp)
+		return NULL;
+	bpf_rcu_read_lock();
+	memcg = bpf_get_mem_cgroup(&cgrp->self);
+	bpf_rcu_read_unlock();
+	bpf_cgroup_release(cgrp);
+	return memcg;
+}
+
+#endif /* __BPF_PRELOAD_OOMD_COMMON_BPF_H */
diff --git a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
new file mode 100644
index 000000000000..80f14f0d41ce
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
@@ -0,0 +1,99 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * BPF OOMd reactive policy.
+ *
+ * Implements a systemd-oomd-style reactive OOM selector:
+ * - candidates are leaf cgroups, or cgroups marked with memory.oom.group,
+ *   selected via greedy top-down DFS with backtracking;
+ * - honors root-owned cgroup xattrs inherited from ancestors:
+ *   user.oomd_omit=1 (ignored) and user.oomd_avoid=1 (deprioritized);
+ * - non-avoided cgroups are selected ahead of avoided ones, breaking ties by
+ *   memory.current;
+ * - terminates all eligible tasks in the chosen cgroup (and descendants for
+ *   memory.oom.group) via bpf_oom_kill_process().
+ */
+#include "oomd_cgroup_selection.bpf.h"
+#include "oomd_reactive.h"
+
+char _license[] SEC("license") = "GPL";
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
+} visited_cgroups SEC(".maps");
+
+/* Scratch state; handle_out_of_memory() runs serialized under oom_lock. */
+static struct oomd_select_state select_state;
+
+SEC("struct_ops.s/handle_out_of_memory")
+int BPF_PROG(oomd_reactive_oom, struct oom_control *oc,
+	     struct cgroup *attached_cgrp)
+{
+	struct mem_cgroup *base_memcg = oc->memcg;
+	enum oom_constraint constraint = BPF_CORE_READ(oc, constraint);
+	struct oomd_select_opts opts = {
+		.visited_map = &visited_cgroups,
+		.skip_base = !oc->memcg,
+	};
+	struct oomd_select_stats sel_stats = {};
+	struct oomd_decision local = {};
+	struct mem_cgroup *chosen;
+	__u32 zero = 0;
+	int ret = 0;
+
+	/* Only handle global (CONSTRAINT_NONE) and memcg (CONSTRAINT_MEMCG) OOMs. */
+	if (constraint != bpf_core_enum_value(enum oom_constraint, CONSTRAINT_NONE) &&
+	    constraint != bpf_core_enum_value(enum oom_constraint, CONSTRAINT_MEMCG))
+		return 0;
+
+	if (base_memcg)
+		base_memcg = bpf_get_mem_cgroup(&base_memcg->css);
+	else
+		base_memcg = bpf_get_root_mem_cgroup();
+
+	if (!base_memcg)
+		return 0;
+
+	/* Back off without overwriting decision while a prior target exits */
+	bpf_rcu_read_lock();
+	if (oomd_mem_cgroup_has_oom_target(base_memcg)) {
+		bpf_rcu_read_unlock();
+		ret = 1;
+		goto out_put_base;
+	}
+	bpf_rcu_read_unlock();
+
+	chosen = oomd_select_victim_memcg(base_memcg, &select_state, &opts,
+					  &local.target_cgid, &sel_stats);
+	local.scanned_candidates = sel_stats.scanned_candidates;
+	local.skipped_omit = sel_stats.skipped_omit;
+	local.skipped_ineligible = sel_stats.skipped_ineligible;
+
+	if (chosen) {
+		ret = oomd_terminate_memcg(oc, chosen, select_state.walk_ids,
+					   "bpf oomd reactive policy",
+					   &local.terminated_pid,
+					   &local.terminate_ret, NULL);
+		bpf_put_mem_cgroup(chosen);
+	}
+	bpf_map_update_elem(&oomd_decisions, &zero, &local, BPF_ANY);
+
+out_put_base:
+	bpf_put_mem_cgroup(base_memcg);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops oomd_react_ops = {
+	.name = "bpf_oomd_reactive",
+	.handle_out_of_memory = (void *)oomd_reactive_oom,
+};
diff --git a/kernel/bpf/preload/oomd/oomd_reactive.h b/kernel/bpf/preload/oomd/oomd_reactive.h
new file mode 100644
index 000000000000..267cf95a94c7
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_reactive.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __BPF_PRELOAD_OOMD_REACTIVE_H
+#define __BPF_PRELOAD_OOMD_REACTIVE_H
+
+#include <linux/types.h>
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
+#endif /* __BPF_PRELOAD_OOMD_REACTIVE_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

