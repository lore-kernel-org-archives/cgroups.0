Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550360;
	b=JUvV5IQBVHpYrgU2P5BWkT2rO+MuQJzcxEF0cNoKTd9QMuW2J1hMR78C48/kV1PbbNR1
	 dxBdlbgqbs4951o/iaQWvpIYRqXbqHABU4TNeRyl1WQzLnZmumF5shsC/buNS1N6Uv4Zh
	 ZeD+T2nPoOmugoiMtQnXDI6Ci+iVTW1nilV4zX7ULxVet1TIj03VCymZD+79C9w/rPCtB
	 +OFxn8MBhgwVko3FXUNpbmN6GER4EH3ALR2l+1j2GA+X6zr+vXp6AujahyqrOZ0oTG4Uk
	 yiNvrR+OESQAitG9uPf8pY6U4j2dnoU1aKOiX9XTDurYm5QvF+8oRSF2gCnzEL+NndA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=u4BnRlIZYoi2UwCBvHPZlRHTmjZNRKW5F73SMSiTnwU=;
	b=GC2Yliw2qzNz6x2V0eDtfjSxm/lh34+2Rqj4XQrg2euPfUC+M9ye/4aP/P1gD4hw3xWY
	 PylGQgCYtFizekOi5pwakRxIAkZRERKNRtJtmYD0XbWfBiNvzOal+kIGa8P7ur2VpWxwL
	 F4n7chFpHu7JMrEeigaZN2GWH4D8jYX657relbe9kX3aDQi3vkMJbDs7osnyS2Ls/nuTa
	 3qzRO2LT2RToiUwLz8GNYFzc7FfgDLgaeuLlqMuDmiv+le0Whfx93laxRUKnBijjL2YFu
	 FH/YE8xKCQRpXwhDS4+E/g2DFskJ29KGboJW1TUzrdHOo39yjrtFznFNzKJiuA1Z1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QjAkQqqG;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C3860A3832
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C3860A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QjAkQqqG
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71f9ad7a095so1856280eaf.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550358; x=1798155158; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u4BnRlIZYoi2UwCBvHPZlRHTmjZNRKW5F73SMSiTnwU=;
        b=QjAkQqqGbjSUVMB8sigVszbQOa7oeMlKD7Vvo9EGVZsg47RLVDYr9aJEGlYAsWm7iz
         3/hWDHqld+eFBJCRX4CiWY23gY89tdz6+YDm98RoxgKhn7Wa4g3vufFemJdalo1WkFYR
         +E8yPeucVRxEKaIbaYp+FApFng+2dqdrock9sqEO6RzkazTQLJEic8Ou1bw7fIXnX9YY
         90kx5qsFH5IwL82kxr4CswhE48HZga2Ek9ZlheRu+rrNy6HBo2rcAQhzvK0ZhzqOhvgP
         m7dEZFNvVfn9bn/OgKn78izjX8kz0UaEeRDiZj6ppeUbthDhdAyLNhHy65ugr2DafHdJ
         l5HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550358; x=1798155158;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4BnRlIZYoi2UwCBvHPZlRHTmjZNRKW5F73SMSiTnwU=;
        b=vszR7E9b/1Cmij0AuS/opqvvMErTnUljISaUexEckz6vex5Cc3vZk40on6pdJoZFho
         Ham7NQ2ubAnbRrzLMJD7X2fZ4xQgkeROpboxkZ/d3tDLLKfSL13zFLmgmGN0NLPIGsm0
         AJ4W2G2kAJRqkWknA3/S/9RwqxR39TdOuIDRWsmjOGQJLZnEaTp0BX8SaRhIHxwamt/D
         VPTFFnlcSkfjbzYexR8XsrgSFZYGv7QhEn5Sz8Y1nglAq9XanXN5IrTjhJDuMEiGVl1A
         bTthPFCTlhWpPdWo0va9Ze+h9FZd//zSaZGIfkZRNBux0fvtQpSi+drTk/ZUJTmGT5bk
         Kk/w==
X-Forwarded-Encrypted: i=1; AL+hErHqwCOY+EAfyG7nLSEOlx3vOXq8pjG2YjFujRH1PnyEeJPmVrrkclp6Banqmvvh/kfgv0L1uS1Z@vger.kernel.org
X-Gm-Message-State: AB4q+uFE3gPxZqRVuJW4qby+tWkpd2GWXzp3h5I/NZpjc28eLgfdAXAO
	QQJjK3DULDO5Xr3Ot7phpBESWxyP0awP9ImzpJ48gng1ugUUoPd1ovk9T/qgYldvZmm3KtZ66Mo
	lh24KjbdYlQ==
X-Received: from jabe16-n1.prod.google.com ([2002:a05:6638:e150:10b0:624:4cc5:bbac])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:150b:b0:57e:9c9d:d3d2
 with SMTP id 5614622812f47-5826c55444fmr2665478b6e.0.1797550357753; Thu, 17
 Dec 2026 15:32:37 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:42 -0800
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
Message-ID: <70e826f4e892c4a9fcd3707b3f8b3e76c14a42f1.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 13/36] bpf, preload, oomd: generalize oomd xattrs
 to OOM_SCORE_ADJ scale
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

Add kernel/bpf/preload/oomd/oomd_priority.h and map cgroup OOM xattrs to
a scalar priority on the oom_score_adj scale [-1000, 1000] (higher
values are terminated first):

  - user.oomd_omit="1" (or user.oomd_priority="-1000") -> -1000 (exempt
    from OOM termination)
  - user.oomd_avoid="1" -> -500 (deprioritized)
  - user.oomd_priority="<int>" -> parsed integer in [-1000, 1000]
    (out-of-range or malformed values fail with -EINVAL and are treated
    as unset)
  - unmarked -> inherits parent priority (default 0 at root)

If multiple of the above xattrs are applied to a cgroup, the lowest
(most protective) priority wins.

Non-root-owned cgroups continue to have their xattrs ignored so
unprivileged users cannot exempt delegated subtrees. Add a min_priority
floor to oomd_select_victim_memcg(), update oomd_reactive.bpf.c to rank
by priority, pgscan delta, then memory.current, and add the
user_oomd_scalar_priority selftest (covering -1000, out-of-range
rejection, and user.oomd_avoid precedence).

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch generalizing oomd xattrs to the scalar [-1000, 1000]
  oom_score_adj scale with lowest-wins precedence across xattrs.
---
 kernel/bpf/preload/oomd/Makefile              |   2 +-
 .../preload/oomd/oomd_cgroup_priority.bpf.h   | 142 ++++++++++++++----
 .../preload/oomd/oomd_cgroup_selection.bpf.h  |  42 +++---
 kernel/bpf/preload/oomd/oomd_priority.h       |  23 +++
 kernel/bpf/preload/oomd/oomd_reactive.bpf.c   |  10 +-
 kernel/bpf/preload/oomd/oomd_reactive.h       |   2 +-
 tools/testing/selftests/bpf/Makefile.skel     |   3 +-
 .../bpf/prog_tests/test_oomd_reactive.c       |  81 +++++++++-
 8 files changed, 247 insertions(+), 58 deletions(-)
 create mode 100644 kernel/bpf/preload/oomd/oomd_priority.h

diff --git a/kernel/bpf/preload/oomd/Makefile b/kernel/bpf/preload/oomd/Makefile
index 5ea1ca34dc86..e5dcd72e22c6 100644
--- a/kernel/bpf/preload/oomd/Makefile
+++ b/kernel/bpf/preload/oomd/Makefile
@@ -53,7 +53,7 @@ clean:
 	$(call msg,GEN-SKEL,$@)
 	$(Q)$(BPFTOOL) gen skeleton -L $< > $@
 
-OOMD_BPF_HDRS := oomd_common.bpf.h oomd_cgroup_priority.bpf.h oomd_pgscan.bpf.h oomd_cgroup_selection.bpf.h
+OOMD_BPF_HDRS := oomd_priority.h oomd_common.bpf.h oomd_cgroup_priority.bpf.h oomd_pgscan.bpf.h oomd_cgroup_selection.bpf.h
 
 $(OUTPUT)/little-endian/%.bpf.o: %.bpf.c %.h $(OOMD_BPF_HDRS) $(BPFOBJ) | $(OUTPUT)
 	$(call msg,BPF,$@)
diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h b/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
index a51183be7ea5..fa4bdca0b9b5 100644
--- a/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
+++ b/kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
@@ -1,15 +1,21 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * Root-owned cgroup xattr policy resolution for BPF OOMd.
+ * Root-owned cgroup xattr priority resolution for BPF OOMd.
  *
- * Reads systemd-oomd-style cgroup xattrs (user.oomd_omit, user.oomd_avoid)
- * only on root-owned cgroups so unprivileged users cannot exempt delegated
- * subtrees.
+ * Maps root-owned cgroup xattrs onto the oom_score_adj scale [-1000, 1000]
+ * (higher values are selected first):
+ *   - user.oomd_omit="1" -> OOMD_PRIORITY_OMIT (-1000)
+ *   - user.oomd_avoid="1" -> OOMD_PRIORITY_AVOID (-500)
+ *   - user.oomd_priority="<int>" -> parsed value (out-of-range ignored)
+ * When multiple xattrs are set, the lowest (most protective) value wins.
+ * Non-root-owned cgroups have their xattrs ignored so unprivileged users
+ * cannot exempt delegated subtrees.
  */
 #ifndef __BPF_PRELOAD_OOMD_CGROUP_PRIORITY_BPF_H
 #define __BPF_PRELOAD_OOMD_CGROUP_PRIORITY_BPF_H
 
 #include "oomd_common.bpf.h"
+#include "oomd_priority.h"
 
 #define OOMD_XATTR_BUF_SZ	16
 #define OOMD_S_IWGRP		00020
@@ -20,9 +26,9 @@ int bpf_cgroup_read_xattr(struct cgroup *cgroup, const char *name__str,
 			  struct bpf_dynptr *value_p) __ksym;
 
 /*
- * Only honor user.oomd_omit / user.oomd_avoid on root-owned cgroups that are
- * not writable by non-root users via group/world permissions, so unprivileged
- * users cannot exempt their own delegated subtrees.
+ * Only honor user.oomd_* xattrs on root-owned cgroups that are not writable
+ * by non-root users via group/world permissions, so unprivileged users cannot
+ * exempt their own delegated subtrees.
  * A NULL kernfs_iattrs means default ownership (UID 0, GID 0).
  */
 static __always_inline bool oomd_cgroup_is_root_owned(struct cgroup *cgrp)
@@ -73,54 +79,130 @@ static __always_inline bool oomd_cgroup_xattr_is_true(struct cgroup *cgrp,
 	return buf[0] == '1' && (ret == 1 || (ret == 2 && buf[1] == '\0'));
 }
 
-enum oomd_xattr_policy {
-	OOMD_POLICY_OMIT = -2,
-	OOMD_POLICY_AVOID = -1,
-	OOMD_POLICY_NONE = 0,
-};
+static __always_inline int oomd_parse_priority(const char *buf, int len,
+					       int *out)
+{
+	__s64 val = 0;
+	bool neg = false, have_digit = false;
+	int i;
+
+	if (len <= 0 || len > OOMD_XATTR_BUF_SZ)
+		return -EINVAL;
+
+	for (i = 0; i < OOMD_XATTR_BUF_SZ; i++) {
+		char c;
+
+		if (i >= len)
+			break;
+		c = buf[i];
+		if (c == '\0') {
+			if (i + 1 != len)
+				return -EINVAL;
+			break;
+		}
+		if (c == '\n') {
+			if (i + 1 != len &&
+			    !(i + 2 == len && i + 1 < OOMD_XATTR_BUF_SZ &&
+			      buf[i + 1] == '\0'))
+				return -EINVAL;
+			break;
+		}
+		if (i == 0 && c == '-') {
+			neg = true;
+			continue;
+		}
+		if (i == 0 && c == '+')
+			continue;
+		if (c < '0' || c > '9')
+			return -EINVAL;
+		have_digit = true;
+		if (val < 10000)
+			val = val * 10 + (c - '0');
+	}
+	if (!have_digit)
+		return -EINVAL;
+
+	if (neg)
+		val = -val;
+	if (val < OOMD_PRIORITY_OMIT || val > OOMD_PRIORITY_MAX)
+		return -EINVAL;
+	*out = (int)val;
+	return 0;
+}
+
+static __always_inline int oomd_cgroup_read_priority(struct cgroup *cgrp,
+						     char *buf, __u32 buf_sz,
+						     int *out)
+{
+	struct bpf_dynptr dptr;
+	int ret;
+
+	bpf_dynptr_from_mem(buf, buf_sz, 0, &dptr);
+	ret = bpf_cgroup_read_xattr(cgrp, "user.oomd_priority", &dptr);
+	if (ret <= 0)
+		return ret < 0 ? ret : -EINVAL;
+
+	return oomd_parse_priority(buf, ret, out);
+}
 
 /*
- * Read the local root-owned xattr policy on @cgrp. Returns true and stores
- * the policy in @out if an xattr is set, or false if unset (caller inherits
- * parent policy). Caller must hold bpf_rcu_read_lock().
+ * Read the local root-owned priority on @cgrp in [-1000, 1000]:
+ *   - user.oomd_omit="1" -> OOMD_PRIORITY_OMIT (-1000)
+ *   - user.oomd_avoid="1" -> OOMD_PRIORITY_AVOID (-500)
+ *   - user.oomd_priority="<int>" -> parsed value (out-of-range ignored)
+ * When multiple xattrs are set, the lowest (most protective) value wins.
+ *
+ * Returns true and stores the priority in @out when set, or false if unset
+ * (caller inherits parent priority). Caller must hold bpf_rcu_read_lock().
  */
 static __always_inline bool
-oomd_cgroup_xattr_policy(struct cgroup *cgrp, char *buf, __u32 buf_sz,
-			 int *out)
+oomd_cgroup_priority(struct cgroup *cgrp, char *buf, __u32 buf_sz, int *out)
 {
+	bool set = false;
+	int prio = OOMD_PRIORITY_MAX;
+	int val = 0;
+
 	if (!cgrp || !oomd_cgroup_is_root_owned(cgrp))
 		return false;
 	if (oomd_cgroup_xattr_is_true(cgrp, "user.oomd_omit", buf, buf_sz)) {
-		*out = OOMD_POLICY_OMIT;
+		*out = OOMD_PRIORITY_OMIT;
 		return true;
 	}
 	if (oomd_cgroup_xattr_is_true(cgrp, "user.oomd_avoid", buf, buf_sz)) {
-		*out = OOMD_POLICY_AVOID;
-		return true;
+		prio = OOMD_PRIORITY_AVOID;
+		set = true;
+	}
+	if (!oomd_cgroup_read_priority(cgrp, buf, buf_sz, &val)) {
+		if (!set || val < prio)
+			prio = val;
+		set = true;
 	}
-	return false;
+	if (set)
+		*out = prio;
+	return set;
 }
 
 /*
- * Resolve the effective base policy for @css from @css and its root-owned
- * ancestors. Returns false if @css or any root-owned ancestor is omitted;
- * otherwise stores the nearest root-owned policy (default OOMD_POLICY_NONE)
- * in @out_prio. Caller must hold bpf_rcu_read_lock().
+ * Resolve the effective base priority for @css from @css and its root-owned
+ * ancestors. Returns false if @css or any root-owned ancestor is omitted
+ * (priority <= OOMD_PRIORITY_OMIT); otherwise stores the nearest root-owned
+ * priority (default OOMD_PRIORITY_DEFAULT) in @out_prio. Caller must hold
+ * bpf_rcu_read_lock().
  */
 static __always_inline bool
-oomd_resolve_base_policy(struct cgroup_subsys_state *css,
-			 char *buf, __u32 buf_sz, int *out_prio)
+oomd_resolve_base_priority(struct cgroup_subsys_state *css,
+			   char *buf, __u32 buf_sz, int *out_prio)
 {
 	struct cgroup_subsys_state *pos;
 	bool found = false, omit = false;
-	int prio = OOMD_POLICY_NONE;
+	int prio = OOMD_PRIORITY_DEFAULT;
 
 	bpf_for_each(css, pos, css, BPF_CGROUP_ITER_ANCESTORS_UP) {
 		int val = 0;
 
-		if (!oomd_cgroup_xattr_policy(pos->cgroup, buf, buf_sz, &val))
+		if (!oomd_cgroup_priority(pos->cgroup, buf, buf_sz, &val))
 			continue;
-		if (val <= OOMD_POLICY_OMIT) {
+		if (val <= OOMD_PRIORITY_OMIT) {
 			omit = true;
 			break;
 		}
diff --git a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
index 9148f94e8e2d..0fa14611a1e4 100644
--- a/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
+++ b/kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
@@ -2,15 +2,17 @@
 /*
  * BPF OOMd cgroup candidate selection and whole-cgroup termination.
  *
- * Candidate selection follows a systemd-oomd-style model:
- *  - Special xattrs user.oomd_omit and user.oomd_avoid can be set on cgroups owned by root
- *  - In case of an OOM, a search will be performed to select a cgroup to terminate
- *  - Cgroups with user.oomd_omit and their children are exempt
- *  - Cgroups with user.oomd_avoid will only be chosen if no unmarked candidates can be found
- *  - Ties between cgroups with the same xattr annotation will be broken by memory usage
- *  - The search will traverse the cgroup hierarchy, greedily descending into the best
- *    non-leaf candidate at each level.
- *  - If the best candidate is a leaf or has memory.oom.group set, it will be terminated.
+ * Candidate selection follows a systemd-oomd-style model mapped to a scalar
+ * priority on the oom_score_adj scale [-1000, 1000] (higher is chosen first):
+ *  - Special xattrs user.oomd_omit (-1000), user.oomd_avoid (-500), and
+ *    user.oomd_priority=<int> can be set on cgroups owned by root (if multiple
+ *    are set on a cgroup, the lowest / most protective priority wins).
+ *  - Unmarked cgroups inherit their parent's priority (default 0 at root).
+ *  - Cgroups with priority <= -1000 and their children are exempt.
+ *  - Ties within a priority tier are broken by pgscan delta, then memory usage.
+ *  - The search traverses the cgroup hierarchy, greedily descending into the
+ *    best non-leaf candidate at each level; a leaf or non-root
+ *    memory.oom.group cgroup is terminated.
  */
 #ifndef __BPF_PRELOAD_OOMD_CGROUP_SELECTION_BPF_H
 #define __BPF_PRELOAD_OOMD_CGROUP_SELECTION_BPF_H
@@ -238,6 +240,7 @@ struct oomd_select_opts {
 	void *pgscan_map;
 	__u64 now_ns;
 	__u64 pgscan_max_age_ns;
+	int min_priority;
 	bool skip_base;
 	bool tiebreak_cgid;
 };
@@ -264,7 +267,7 @@ oomd_select_best_child(struct mem_cgroup *cur, int cur_prio, __u64 gen,
 	best->cgid = 0;
 	best->delta = 0;
 	best->usage = 0;
-	best->prio = OOMD_POLICY_OMIT;
+	best->prio = OOMD_PRIORITY_OMIT;
 	best->has_child = false;
 	best->found = false;
 
@@ -300,9 +303,9 @@ oomd_select_best_child(struct mem_cgroup *cur, int cur_prio, __u64 gen,
 			continue;
 		}
 
-		oomd_cgroup_xattr_policy(ccgrp, st->xattr_buf,
-					 sizeof(st->xattr_buf), &cprio);
-		if (cprio <= OOMD_POLICY_OMIT) {
+		oomd_cgroup_priority(ccgrp, st->xattr_buf,
+				     sizeof(st->xattr_buf), &cprio);
+		if (cprio <= OOMD_PRIORITY_OMIT) {
 			if (stats)
 				stats->skipped_omit++;
 			bpf_put_mem_cgroup(child);
@@ -357,7 +360,7 @@ oomd_select_victim_memcg(struct mem_cgroup *base_memcg,
 	struct cgroup *base_cgrp;
 	struct mem_cgroup *chosen = NULL;
 	__u64 gen, base_cgid = 0;
-	int base_prio = OOMD_POLICY_NONE;
+	int base_prio = OOMD_PRIORITY_DEFAULT;
 	__u32 depth = 0;
 	int step;
 
@@ -367,8 +370,8 @@ oomd_select_victim_memcg(struct mem_cgroup *base_memcg,
 		bpf_rcu_read_unlock();
 		return NULL;
 	}
-	if (!oomd_resolve_base_policy(&base_memcg->css, st->xattr_buf,
-				      sizeof(st->xattr_buf), &base_prio)) {
+	if (!oomd_resolve_base_priority(&base_memcg->css, st->xattr_buf,
+					sizeof(st->xattr_buf), &base_prio)) {
 		bpf_rcu_read_unlock();
 		if (stats)
 			stats->skipped_omit++;
@@ -435,9 +438,10 @@ oomd_select_victim_memcg(struct mem_cgroup *base_memcg,
 		}
 
 		/* Terminal candidate (oom.group or leaf within depth cap): select if eligible. */
-		if (is_oom_group ||
-		    (!is_depth_cap && !best.has_child &&
-		     !(depth == 0 && opts->skip_base))) {
+		if ((is_oom_group ||
+		     (!is_depth_cap && !best.has_child &&
+		      !(depth == 0 && opts->skip_base))) &&
+		    cur_prio >= opts->min_priority) {
 			bool has_elig;
 
 			bpf_rcu_read_lock();
diff --git a/kernel/bpf/preload/oomd/oomd_priority.h b/kernel/bpf/preload/oomd/oomd_priority.h
new file mode 100644
index 000000000000..0d78f3f1869a
--- /dev/null
+++ b/kernel/bpf/preload/oomd/oomd_priority.h
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __BPF_PRELOAD_OOMD_PRIORITY_H
+#define __BPF_PRELOAD_OOMD_PRIORITY_H
+
+#include <linux/types.h>
+
+#ifndef OOM_SCORE_ADJ_MIN
+#define OOM_SCORE_ADJ_MIN	(-1000)
+#endif
+#ifndef OOM_SCORE_ADJ_MAX
+#define OOM_SCORE_ADJ_MAX	1000
+#endif
+
+/*
+ * Cgroup OOM priority scale matching oom_score_adj [-1000, 1000]
+ * (higher values are terminated first; <= OOMD_PRIORITY_OMIT are omitted).
+ */
+#define OOMD_PRIORITY_OMIT	OOM_SCORE_ADJ_MIN
+#define OOMD_PRIORITY_AVOID	(-500)
+#define OOMD_PRIORITY_DEFAULT	0
+#define OOMD_PRIORITY_MAX	OOM_SCORE_ADJ_MAX
+
+#endif /* __BPF_PRELOAD_OOMD_PRIORITY_H */
diff --git a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
index 1e218eb2b339..8d95a05284ba 100644
--- a/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
+++ b/kernel/bpf/preload/oomd/oomd_reactive.bpf.c
@@ -5,9 +5,12 @@
  * Implements a systemd-oomd-style reactive OOM selector:
  * - candidates are leaf cgroups, or cgroups marked with memory.oom.group,
  *   selected via greedy top-down DFS with backtracking;
- * - honors root-owned cgroup xattrs inherited from ancestors:
- *   user.oomd_omit=1 (ignored) and user.oomd_avoid=1 (deprioritized);
- * - non-avoided cgroups are selected ahead of avoided ones, breaking ties by
+ * - honors root-owned cgroup xattrs inherited from ancestors on the
+ *   oom_score_adj scale [-1000, 1000]: user.oomd_omit=1 (-1000, ignored),
+ *   user.oomd_avoid=1 (-500, deprioritized), and user.oomd_priority=<int>
+ *   (out-of-range values ignored); when multiple xattrs are set, the lowest
+ *   (most protective) value wins;
+ * - higher priority cgroups are selected first, breaking ties by
  *   memory.stat pgscan delta (sampled asynchronously every second) and then
  *   memory.current;
  * - terminates all eligible tasks in the chosen cgroup (and descendants for
@@ -142,6 +145,7 @@ int BPF_PROG(oomd_reactive_oom, struct oom_control *oc,
 		.visited_map = &visited_cgroups,
 		.pgscan_map = &oomd_pgscan_state,
 		.pgscan_max_age_ns = OOMD_PGSCAN_MAX_AGE_NS,
+		.min_priority = OOMD_PRIORITY_OMIT + 1,
 		.skip_base = !oc->memcg,
 	};
 	struct oomd_select_stats sel_stats = {};
diff --git a/kernel/bpf/preload/oomd/oomd_reactive.h b/kernel/bpf/preload/oomd/oomd_reactive.h
index 267cf95a94c7..041a15a36cb9 100644
--- a/kernel/bpf/preload/oomd/oomd_reactive.h
+++ b/kernel/bpf/preload/oomd/oomd_reactive.h
@@ -2,7 +2,7 @@
 #ifndef __BPF_PRELOAD_OOMD_REACTIVE_H
 #define __BPF_PRELOAD_OOMD_REACTIVE_H
 
-#include <linux/types.h>
+#include "oomd_priority.h"
 
 struct oomd_decision {
 	__u64 target_cgid;
diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index b2725b3ffed2..007e913edbc8 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -101,7 +101,8 @@ $(RDIR)/test_oomd_reactive.bpf.o: ../../../../kernel/bpf/preload/oomd/oomd_react
 				  ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
 				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h \
 				  ../../../../kernel/bpf/preload/oomd/oomd_pgscan.bpf.h \
-				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
+				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h \
+				  ../../../../kernel/bpf/preload/oomd/oomd_priority.h
 
 GEN_SKEL := ./gen_bpf_skel.sh
 
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
index 0399879c2804..aa9293aa4758 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
@@ -1,7 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #include <sys/stat.h>
 #include <sys/wait.h>
-#include <linux/oom.h>
 #include <sys/xattr.h>
 #include <unistd.h>
 #include <test_progs.h>
@@ -19,6 +18,7 @@ enum xattr_kind {
 	XATTR_NONE,
 	XATTR_OMIT,
 	XATTR_AVOID,
+	XATTR_PRIORITY,
 };
 
 struct oomd_cgroup_desc {
@@ -30,6 +30,7 @@ struct oomd_cgroup_desc {
 	size_t max;
 	int oom_score_adj;
 	enum xattr_kind xattr;
+	int priority;
 	uid_t owner_uid;
 	gid_t owner_gid;
 	mode_t mode;
@@ -37,12 +38,19 @@ struct oomd_cgroup_desc {
 	bool expect_terminated;
 };
 
-static int set_cgroup_oomd_xattr(int fd, enum xattr_kind kind)
+static int set_cgroup_oomd_xattr(int fd, enum xattr_kind kind, int prio)
 {
+	char buf[16];
+
 	if (kind == XATTR_OMIT)
 		return fsetxattr(fd, "user.oomd_omit", "1", 1, 0);
 	if (kind == XATTR_AVOID)
 		return fsetxattr(fd, "user.oomd_avoid", "1", 1, 0);
+	if (kind == XATTR_PRIORITY) {
+		int len = snprintf(buf, sizeof(buf), "%d", prio);
+
+		return fsetxattr(fd, "user.oomd_priority", buf, len, 0);
+	}
 	return 0;
 }
 
@@ -112,7 +120,8 @@ static int setup_hierarchy(struct oomd_cgroup_desc *descs, size_t n)
 
 		if (descs[i].xattr != XATTR_NONE) {
 			err = set_cgroup_oomd_xattr(descs[i].fd,
-						    descs[i].xattr);
+						    descs[i].xattr,
+						    descs[i].priority);
 			if (!ASSERT_OK(err, "set oomd xattr"))
 				return -1;
 		}
@@ -519,6 +528,70 @@ static void run_user_oomd_kill_whole_cgroup_test(void)
 	test_oomd_reactive__destroy(skel);
 }
 
+static void run_user_oomd_scalar_priority_test(void)
+{
+	/*
+	 * Verify scalar user.oomd_priority on [-1000, 1000]:
+	 *  - omitted.service (40 MB, priority=-1000) is omitted;
+	 *  - out_of_range.service (35 MB, priority=2000) is rejected (-EINVAL)
+	 *    and treated as unset (0), not clamped to 1000;
+	 *  - avoid_and_prio.service (35 MB, avoid=1 + priority=500) resolves
+	 *    to min(-500, 500) = -500 (most protective xattr wins);
+	 *  - prioritized.service (15 MB, priority=500) is chosen ahead of all.
+	 */
+	struct oomd_cgroup_desc descs[] = {
+		{ .path = "/oomd_test", .max = 145 * MB },
+		{ .path = "/oomd_test/workload.slice" },
+		{ .path = "/oomd_test/workload.slice/omitted.service",
+		  .target = 40 * MB, .xattr = XATTR_PRIORITY,
+		  .priority = OOMD_PRIORITY_OMIT },
+		{ .path = "/oomd_test/workload.slice/out_of_range.service",
+		  .target = 35 * MB, .xattr = XATTR_PRIORITY, .priority = 2000 },
+		{ .path = "/oomd_test/workload.slice/avoid_and_prio.service",
+		  .target = 35 * MB, .xattr = XATTR_PRIORITY, .priority = 500 },
+		{ .path = "/oomd_test/workload.slice/prioritized.service",
+		  .target = 15 * MB, .xattr = XATTR_PRIORITY, .priority = 500,
+		  .expect_terminated = true },
+		{ .path = "/oomd_test/workload.slice/trigger.service",
+		  .target = 25 * MB, .trigger = true },
+	};
+	LIBBPF_OPTS(bpf_cgroup_opts, root_opts, .flags = BPF_F_BEFORE);
+	struct bpf_link *root_link = NULL;
+	struct test_oomd_reactive *skel = NULL;
+	int root_cg_fd = -1;
+
+	if (setup_hierarchy(descs, ARRAY_SIZE(descs)))
+		goto cleanup;
+
+	if (!ASSERT_OK(fsetxattr(descs[4].fd, "user.oomd_avoid", "1", 1, 0),
+		       "set avoid on avoid_and_prio"))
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
+	ASSERT_OK(run_and_verify_oom(skel, descs, ARRAY_SIZE(descs), 1, 0),
+		  "run_and_verify_oom");
+
+cleanup:
+	bpf_link__destroy(root_link);
+	if (root_cg_fd >= 0)
+		close(root_cg_fd);
+	cleanup_workers(descs, ARRAY_SIZE(descs));
+	cleanup_cgroup_environment();
+	test_oomd_reactive__destroy(skel);
+}
+
 static int run_syscall_prog(struct bpf_program *prog)
 {
 	LIBBPF_OPTS(bpf_test_run_opts, topts);
@@ -637,6 +710,8 @@ void serial_test_oomd_reactive(void)
 		run_user_oomd_xattrs_test();
 	if (test__start_subtest("user_oomd_xattr_inheritance_and_root_only"))
 		run_user_oomd_xattr_inheritance_and_root_only_test();
+	if (test__start_subtest("user_oomd_scalar_priority"))
+		run_user_oomd_scalar_priority_test();
 	if (test__start_subtest("user_oomd_kill_whole_cgroup"))
 		run_user_oomd_kill_whole_cgroup_test();
 	if (test__start_subtest("user_oomd_pgscan_delta"))
-- 
2.98.0.rc1.299.g237ac43ce3-goog

