Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550356;
	b=nC3fixOtCn5qRKu0Vm3nBzKRSde1mNDzzUcv3fCNRONdkArh+ZvCTGrFWvwRab7Jv7CG
	 JRF85CqLUArl7NiTlbce4KCvsflSh+PyI7CKcwJfsga5gwf8HoQQytkTZtj133W1lCn10
	 RER9fCRoPmMKdWU4EJMFTDkNK9uDMF9UoOclBT9Wo66QdT3HkB6FVtNjBCwOtKct41GlO
	 wTkUr1lVJ0Su3Rw6FTd/amy5awc9gz5jFe57E16DlenVWEmQv3qu67eS8tDCLoKoFetHt
	 OHKTRnSYChGMvmzur3BdUYRcAb86vtUrnhh0qSI2+CbdecQFkRKvRCtHStGB+ZSTf/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YzWIiv7gcGuTDAGtQX9yzlAoDVEf1ePkYn+NN01YbMs=;
	b=sPZz3SaIvGctmusNFS+OKAWgy0s91mBqeGz0UnQ8PydQORd5cXBhfy+2uIdJfcylj0MU
	 6GCcKfUhxhW1tXGWGFeoVF1tXSgqj31oWNcHC4tFIqz7EgXIvqldn3k+jGfVFdG7G9sGb
	 OqkyXBicCfsBicsPvnQb9DZDcwRZe3QdAQiSDLgdo0HnTcJVu2/QuuWCAak9i1TXA70Rb
	 bUK/jQu0pEJPJ1ZAAWAbNJyN98/79eWfa6l7HNaemwMAGol76LmaO/RG140s1t+YPrYPU
	 WBPgtBB8TBWZ2uBxzzJYCdeG+qt2y3xY2r8/VRAs0qW2KWp8pdZNUwsPrvZ0ZVcxn+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iuATn1UR;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50117606A337
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50117606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iuATn1UR
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-720bbdbba3eso1500247eaf.0
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550355; x=1798155155; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzWIiv7gcGuTDAGtQX9yzlAoDVEf1ePkYn+NN01YbMs=;
        b=iuATn1UR3hLvPpV7GNEEWMW5CTMnmCFgFfQmNNoq1WEg/rL4UVdXnsJwE2piudiivY
         Sxr+u7YAmckvVCfbPZBHzgK2JqjttQBAeWbjBdX8C0NF9AceEBDC49Z1T7egtD/iUsfw
         3oR2nKj1H7KzAXbeomHInwW4vV17EdSIDYZ4p6myjGXYM/6SFxR+H7iNdLpyGs8R+SNC
         P6FZRhE/ZXn+Qgx/cVgb9PH22LvY+3BwKgNRzTcieEIIf5mp770eT1IZT4PJaBBvL2y6
         6ICayJWsYc5+SJ6i+9yNDMOCryCRnhSAT5aVqJULqyEtqDm6sXcw5Kf4DkmDWMoYXnfw
         cfZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550355; x=1798155155;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YzWIiv7gcGuTDAGtQX9yzlAoDVEf1ePkYn+NN01YbMs=;
        b=HLHR51s+thBY6xNrQVtj0m9vcsSFrVWJlMip3ZeJYM85TK4Dkcyir+k5TkambrPzC+
         nGKm4mF+c6BTqli+DU5carhnl27Zk6+w6VT4b32TMFh01oicFhuF0KsIugmkwyesxBHU
         zTxh/MnOZExME309Y9SF5fB7gwS8YJcrZFfpyMYppS7LCJIFWD+TydqXJ2ZkJuUQN+xo
         dJK5rA0VoyDw9jP89ecxpIjB4Yurv9WNkDkklq5yu28a2IYR4lJlslv49Hje4BvHibEh
         DMmPX6C8qaqnFD7lpjykLipttOYU//KSl5y3Cl0fKKh6ugQDk2vpyA/VUP8ohEKz6S7E
         3V6Q==
X-Forwarded-Encrypted: i=1; AL+hErG/JwBtc31oTHKY5h1C6MhJRpdDQ1Wsl9W/Y7WH5DpwlINj2Tz/iHNn7zLo7nidF6pnQ3NbSqtA@vger.kernel.org
X-Gm-Message-State: AB4q+uHv1jEOzliOj+T3zg7XrfCUfa7QUElHQocOStviUlEHW58DAt5f
	QyZDe25aKNF+oLsJd2MkrvbM9Xt782QoU0jlJWkx48qiA2qrKOMroPalw5jsyGX4Kmx0BeXXDMm
	pZE+HLUONlw==
X-Received: from jaan28-n2.prod.google.com ([2002:a05:6638:aadc:20b0:624:431a:23ce])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5198:b0:57b:4eec:7e78
 with SMTP id 5614622812f47-583c00daab4mr316473b6e.40.1797550355164; Thu, 17
 Dec 2026 15:32:35 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:40 -0800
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
Message-ID: <da988d97ca076117a0479f87f940f2ec82968a0c.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 11/36] selftests/bpf: Add BPF OOMd reactive policy
 xattr tests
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

Add BPF selftests for the BPF OOMd reactive policy verifying root-owned
user.oomd_omit and user.oomd_avoid cgroup xattrs, ancestor inheritance,
ignoring xattrs on non-root-owned cgroups, and whole-cgroup termination
of eligible tasks while sparing OOM_SCORE_ADJ_MIN tasks.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Renamed test files to test_oomd_reactive.c.
- Replaced oomd_policies map setup with user.oomd_omit / user.oomd_avoid
  cgroup xattrs, ancestor inheritance, non-root-owned ignore checks, and
  whole-cgroup termination testing.
---
 tools/testing/selftests/bpf/Makefile.skel     |   6 +
 .../bpf/prog_tests/test_oomd_reactive.c       | 530 ++++++++++++++++++
 .../selftests/bpf/progs/test_oomd_reactive.c  |   2 +
 3 files changed, 538 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd_reactive.c

diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 84f12e9a008f..3627b7197b7e 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -96,6 +96,12 @@ $(BPF_OBJS): $(RDIR)/%.bpf.o: progs/%.c progs/*.h			\
 	$(call msg,$(BPF_CC_MSG),$(BINARY),$@)
 	$(Q)$(cmd_bpf_compile)
 
+$(RDIR)/test_oomd_reactive.bpf.o: ../../../../kernel/bpf/preload/oomd/oomd_reactive.bpf.c \
+				  ../../../../kernel/bpf/preload/oomd/oomd_reactive.h \
+				  ../../../../kernel/bpf/preload/oomd/oomd_common.bpf.h \
+				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h \
+				  ../../../../kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
+
 GEN_SKEL := ./gen_bpf_skel.sh
 
 cmd_bpf_gen_skel = $(call skip_if_missing,SKEL,$<,$(@:.skel.h=.subskel.h))printf \
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
new file mode 100644
index 000000000000..0fe07cd1730e
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
@@ -0,0 +1,530 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <linux/oom.h>
+#include <sys/xattr.h>
+#include <unistd.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+#include <bpf/btf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+
+#define MB (1024UL * 1024UL)
+#include "../../../../kernel/bpf/preload/oomd/oomd_reactive.h"
+#include "test_oomd_reactive.skel.h"
+
+enum xattr_kind {
+	XATTR_NONE,
+	XATTR_OMIT,
+	XATTR_AVOID,
+};
+
+struct oomd_cgroup_desc {
+	const char *path;
+	int fd;
+	unsigned long long id;
+	struct memory_holder worker;
+	size_t target;
+	size_t max;
+	int oom_score_adj;
+	enum xattr_kind xattr;
+	uid_t owner_uid;
+	gid_t owner_gid;
+	mode_t mode;
+	bool trigger;
+	bool expect_terminated;
+};
+
+static int set_cgroup_oomd_xattr(int fd, enum xattr_kind kind)
+{
+	if (kind == XATTR_OMIT)
+		return fsetxattr(fd, "user.oomd_omit", "1", 1, 0);
+	if (kind == XATTR_AVOID)
+		return fsetxattr(fd, "user.oomd_avoid", "1", 1, 0);
+	return 0;
+}
+
+static void reset_cgroups(struct oomd_cgroup_desc *descs, size_t n)
+{
+	size_t i;
+
+	for (i = 0; i < n; i++) {
+		descs[i].fd = -1;
+		descs[i].id = 0;
+		memory_holder_init(&descs[i].worker);
+	}
+}
+
+static void cleanup_workers(struct oomd_cgroup_desc *descs, size_t n)
+{
+	size_t i;
+
+	for (i = 0; i < n; i++) {
+		memory_holder_cleanup(&descs[i].worker);
+		if (descs[i].fd >= 0) {
+			close(descs[i].fd);
+			descs[i].fd = -1;
+		}
+	}
+}
+
+static int setup_hierarchy(struct oomd_cgroup_desc *descs, size_t n)
+{
+	size_t i;
+	int err;
+
+	reset_cgroups(descs, n);
+
+	err = setup_cgroup_environment();
+	if (!ASSERT_OK(err, "setup_cgroup_environment"))
+		return -1;
+
+	for (i = 0; i < n; i++) {
+		char buf[64];
+
+		descs[i].fd = create_and_get_cgroup(descs[i].path);
+		if (!ASSERT_GE(descs[i].fd, 0, "create_and_get_cgroup"))
+			return -1;
+
+		descs[i].id = get_cgroup_id(descs[i].path);
+		if (!ASSERT_GT(descs[i].id, 0, "get_cgroup_id"))
+			return -1;
+
+		if (descs[i].target == 0) {
+			err = write_cgroup_file(descs[i].path,
+						"cgroup.subtree_control",
+						"+memory");
+			if (!ASSERT_OK(err, "enable memory controller"))
+				return -1;
+		}
+
+		if (descs[i].max) {
+			snprintf(buf, sizeof(buf), "%zu", descs[i].max);
+			err = write_cgroup_file(descs[i].path, "memory.max",
+						buf);
+			if (!ASSERT_OK(err, "set memory.max"))
+				return -1;
+			write_cgroup_file(descs[i].path, "memory.swap.max",
+					  "0");
+		}
+
+		if (descs[i].xattr != XATTR_NONE) {
+			err = set_cgroup_oomd_xattr(descs[i].fd,
+						    descs[i].xattr);
+			if (!ASSERT_OK(err, "set oomd xattr"))
+				return -1;
+		}
+
+		if (descs[i].owner_uid || descs[i].owner_gid) {
+			gid_t gid = descs[i].owner_gid ?: descs[i].owner_uid;
+
+			err = fchown(descs[i].fd, descs[i].owner_uid, gid);
+			if (!ASSERT_OK(err, "fchown cgroup"))
+				return -1;
+		}
+
+		if (descs[i].mode) {
+			err = fchmod(descs[i].fd, descs[i].mode);
+			if (!ASSERT_OK(err, "fchmod cgroup"))
+				return -1;
+		}
+
+		if (descs[i].target) {
+			err = memory_holder_spawn(&descs[i].worker,
+						  descs[i].target, 0,
+						  descs[i].oom_score_adj,
+						  false);
+			if (!ASSERT_OK(err, "spawn task"))
+				return -1;
+
+			snprintf(buf, sizeof(buf), "%d", descs[i].worker.pid);
+			err = write_cgroup_file(descs[i].path, "cgroup.procs",
+						buf);
+			if (!ASSERT_OK(err, "put child into cgroup"))
+				return -1;
+		}
+	}
+
+	/* Pre-allocate all baseline workers under memory.max */
+	for (i = 0; i < n; i++) {
+		if (!descs[i].target || descs[i].trigger)
+			continue;
+
+		if (!ASSERT_OK(memory_holder_start(&descs[i].worker),
+			       "start baseline task"))
+			return -1;
+		if (!ASSERT_OK(memory_holder_wait_ready(&descs[i].worker),
+			       "wait baseline task"))
+			return -1;
+	}
+
+	return 0;
+}
+
+static int wait_pid_terminated(pid_t pid, int *status)
+{
+	int i;
+
+	for (i = 0; i < 200; i++) {
+		pid_t w = waitpid(pid, status, WNOHANG);
+
+		if (w == pid)
+			return 0;
+		if (w < 0)
+			return -errno;
+		usleep(20000);
+	}
+
+	return -ETIMEDOUT;
+}
+
+static int run_and_verify_oom(struct test_oomd_reactive *skel,
+			      struct oomd_cgroup_desc *descs, size_t n,
+			      __u64 min_skipped_omit,
+			      __u64 min_skipped_ineligible)
+{
+	int map_fd = bpf_map__fd(skel->maps.oomd_decisions);
+	struct oomd_decision decision = {};
+	struct oomd_cgroup_desc *trigger = NULL, *target = NULL;
+	__u32 key = 0;
+	pid_t target_pid;
+	int status = 0;
+	size_t i;
+	int err;
+
+	for (i = 0; i < n; i++) {
+		if (descs[i].trigger)
+			trigger = &descs[i];
+		if (descs[i].expect_terminated)
+			target = &descs[i];
+	}
+	if (!ASSERT_OK_PTR(trigger, "find trigger cgroup") ||
+	    !ASSERT_OK_PTR(target, "find target cgroup"))
+		return -1;
+
+	target_pid = target->worker.pid;
+
+	if (!ASSERT_OK(memory_holder_start(&trigger->worker),
+		       "start trigger task"))
+		return -1;
+
+	if (!ASSERT_OK(wait_pid_terminated(target_pid, &status),
+		       "wait target terminated"))
+		return -1;
+	target->worker.pid = -1;
+
+	if (!ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			 "expected process was terminated"))
+		return -1;
+
+	/*
+	 * When trigger != target, wait for the trigger worker to finish its
+	 * allocation after OOM recovery so oomd_reactive_oom() has finished
+	 * updating oomd_decisions and no second OOM is still in flight.
+	 */
+	if (trigger != target &&
+	    !ASSERT_OK(memory_holder_wait_ready(&trigger->worker),
+		       "wait trigger task finished"))
+		return -1;
+
+	for (i = 0; i < n; i++) {
+		if (descs[i].worker.pid > 0) {
+			pid_t w = waitpid(descs[i].worker.pid, &status,
+					  WNOHANG);
+
+			if (w == descs[i].worker.pid)
+				descs[i].worker.pid = -1;
+			if (!ASSERT_EQ(w, 0, "non-target task survived"))
+				return -1;
+		}
+	}
+
+	err = bpf_map_lookup_elem(map_fd, &key, &decision);
+	if (!ASSERT_OK(err, "lookup oomd decision"))
+		return -1;
+
+	if (!ASSERT_EQ(decision.target_cgid, target->id, "selected cgroup"))
+		return -1;
+	if (!ASSERT_EQ(decision.terminated_pid, target_pid, "selected task"))
+		return -1;
+	if (!ASSERT_GE(decision.scanned_candidates, 1, "scanned candidates"))
+		return -1;
+	if (!ASSERT_GE(decision.skipped_omit, min_skipped_omit,
+		       "skipped omitted cgroup"))
+		return -1;
+	if (!ASSERT_GE(decision.skipped_ineligible, min_skipped_ineligible,
+		       "skipped exempt cgroup"))
+		return -1;
+	if (!ASSERT_OK(decision.terminate_ret, "bpf oom terminate"))
+		return -1;
+
+	return 0;
+}
+
+static void run_user_oomd_xattrs_test(void)
+{
+	/*
+	 * Baseline workers total 200 MB (critical 120 + batch-a 35 + batch-c 15
+	 * + exempt 30) under the 225 MB memory.max. Once idle, batch-b
+	 * allocates 35 MB and crosses 225 MB at ~25 MB. system.slice (120 MB)
+	 * is larger than workload.slice (~105 MB), so DFS visits system.slice
+	 * first, skips critical (user.oomd_omit=1), backtracks into
+	 * workload.slice, skips exempt (OOM_SCORE_ADJ_MIN) and deprioritized
+	 * batch-a (user.oomd_avoid=1), and picks batch-b (~25 MB) over batch-c.
+	 */
+	struct oomd_cgroup_desc descs[] = {
+		{ .path = "/oomd_test", .max = 225 * MB },
+		{ .path = "/oomd_test/system.slice" },
+		{ .path = "/oomd_test/system.slice/critical.service",
+		  .target = 120 * MB, .xattr = XATTR_OMIT },
+		{ .path = "/oomd_test/workload.slice" },
+		{ .path = "/oomd_test/workload.slice/batch-a.service",
+		  .target = 35 * MB, .xattr = XATTR_AVOID },
+		{ .path = "/oomd_test/workload.slice/batch-b.service",
+		  .target = 35 * MB, .trigger = true,
+		  .expect_terminated = true },
+		{ .path = "/oomd_test/workload.slice/batch-c.service",
+		  .target = 15 * MB },
+		{ .path = "/oomd_test/workload.slice/exempt.service",
+		  .target = 30 * MB, .oom_score_adj = OOM_SCORE_ADJ_MIN },
+	};
+	LIBBPF_OPTS(bpf_cgroup_opts, opts);
+	LIBBPF_OPTS(bpf_cgroup_opts, root_opts, .flags = BPF_F_BEFORE);
+	struct bpf_link *cgroup_link = NULL, *root_link = NULL;
+	struct test_oomd_reactive *skel = NULL;
+	int root_cg_fd = -1;
+
+	if (setup_hierarchy(descs, ARRAY_SIZE(descs)))
+		goto cleanup;
+
+	skel = test_oomd_reactive__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	cgroup_link = bpf_map__attach_cgroup_opts(skel->maps.oomd_react_ops,
+						  descs[0].fd, &opts);
+	if (!ASSERT_OK_PTR(cgroup_link, "attach_oomd_cgroup"))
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
+	ASSERT_OK(run_and_verify_oom(skel, descs, ARRAY_SIZE(descs), 1, 1),
+		  "run_and_verify_oom");
+
+cleanup:
+	bpf_link__destroy(root_link);
+	bpf_link__destroy(cgroup_link);
+	if (root_cg_fd >= 0)
+		close(root_cg_fd);
+	cleanup_workers(descs, ARRAY_SIZE(descs));
+	cleanup_cgroup_environment();
+	test_oomd_reactive__destroy(skel);
+}
+
+static void run_user_oomd_xattr_inheritance_and_root_only_test(void)
+{
+	/*
+	 * protected.slice sets user.oomd_omit=1 (inherited by important.service
+	 * at 40 MB). grpwrite.service (root:65534, 0775, 35 MB) and
+	 * unpriv.service (UID 65534, 25 MB) also set user.oomd_omit=1, but
+	 * both are writable by non-root users so their xattrs must be ignored:
+	 * grpwrite.service must be chosen and skipped_omit must stay 1.
+	 */
+	struct oomd_cgroup_desc descs[] = {
+		{ .path = "/oomd_test", .max = 125 * MB },
+		{ .path = "/oomd_test/protected.slice",
+		  .xattr = XATTR_OMIT },
+		{ .path = "/oomd_test/protected.slice/important.service",
+		  .target = 40 * MB },
+		{ .path = "/oomd_test/workload.slice" },
+		{ .path = "/oomd_test/workload.slice/grpwrite.service",
+		  .target = 35 * MB, .xattr = XATTR_OMIT,
+		  .owner_gid = 65534, .mode = 0775,
+		  .expect_terminated = true },
+		{ .path = "/oomd_test/workload.slice/unpriv.service",
+		  .target = 25 * MB, .xattr = XATTR_OMIT,
+		  .owner_uid = 65534 },
+		{ .path = "/oomd_test/workload.slice/batch.service",
+		  .target = 35 * MB, .trigger = true },
+	};
+	LIBBPF_OPTS(bpf_cgroup_opts, root_opts, .flags = BPF_F_BEFORE);
+	struct bpf_link *root_link = NULL;
+	struct test_oomd_reactive *skel = NULL;
+	struct oomd_decision decision = {};
+	int root_cg_fd = -1;
+	__u32 key = 0;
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
+	if (!ASSERT_OK(run_and_verify_oom(skel, descs, ARRAY_SIZE(descs), 1, 0),
+		       "run_and_verify_oom"))
+		goto cleanup;
+
+	if (ASSERT_OK(bpf_map_lookup_elem(bpf_map__fd(skel->maps.oomd_decisions),
+					  &key, &decision), "lookup decision"))
+		ASSERT_EQ(decision.skipped_omit, 1,
+			  "unpriv and group-writable omit xattrs ignored");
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
+static void run_user_oomd_kill_whole_cgroup_test(void)
+{
+	/*
+	 * Verify whole-cgroup termination even with memory.oom.group=0:
+	 * chosen.service holds two eligible tasks (30 MB and 15 MB) plus one
+	 * exempt task (20 MB, OOM_SCORE_ADJ_MIN). When trigger.service pushes
+	 * /oomd_test over 110 MB, chosen.service (~65 MB) is picked, both
+	 * eligible tasks receive SIGKILL, and the exempt task and trigger
+	 * survive.
+	 */
+	struct oomd_cgroup_desc descs[] = {
+		{ .path = "/oomd_test", .max = 110 * MB },
+		{ .path = "/oomd_test/workload.slice" },
+		{ .path = "/oomd_test/workload.slice/chosen.service",
+		  .target = 30 * MB, .oom_score_adj = 0 },
+		{ .path = "/oomd_test/workload.slice/trigger.service",
+		  .target = 55 * MB, .trigger = true },
+	};
+	LIBBPF_OPTS(bpf_cgroup_opts, root_opts, .flags = BPF_F_BEFORE);
+	struct bpf_link *root_link = NULL;
+	struct test_oomd_reactive *skel = NULL;
+	struct memory_holder peer, exempt;
+	struct oomd_decision decision = {};
+	int root_cg_fd = -1, status = 0;
+	char pbuf[32];
+	__u32 key = 0;
+	pid_t first_pid, peer_pid;
+
+	memory_holder_init(&peer);
+	memory_holder_init(&exempt);
+
+	if (setup_hierarchy(descs, ARRAY_SIZE(descs)))
+		goto cleanup;
+	first_pid = descs[2].worker.pid;
+
+	if (!ASSERT_OK(memory_holder_spawn(&peer, 15 * MB, 0, 0, false),
+		       "spawn peer"))
+		goto cleanup;
+	snprintf(pbuf, sizeof(pbuf), "%d", peer.pid);
+	if (!ASSERT_OK(write_cgroup_file(descs[2].path, "cgroup.procs", pbuf),
+		       "place peer") ||
+	    !ASSERT_OK(memory_holder_start(&peer), "start peer") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&peer), "wait peer"))
+		goto cleanup;
+	peer_pid = peer.pid;
+
+	if (!ASSERT_OK(memory_holder_spawn(&exempt, 20 * MB, 0,
+					   OOM_SCORE_ADJ_MIN, false),
+		       "spawn exempt"))
+		goto cleanup;
+	snprintf(pbuf, sizeof(pbuf), "%d", exempt.pid);
+	if (!ASSERT_OK(write_cgroup_file(descs[2].path, "cgroup.procs", pbuf),
+		       "place exempt") ||
+	    !ASSERT_OK(memory_holder_start(&exempt), "start exempt") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&exempt), "wait exempt"))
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
+	if (!ASSERT_OK(memory_holder_start(&descs[3].worker), "start trigger"))
+		goto cleanup;
+	if (!ASSERT_OK(wait_pid_terminated(first_pid, &status),
+		       "wait first terminated"))
+		goto cleanup;
+	descs[2].worker.pid = -1;
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "first SIGKILL");
+
+	if (!ASSERT_OK(wait_pid_terminated(peer_pid, &status),
+		       "wait peer terminated"))
+		goto cleanup;
+	peer.pid = -1;
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "peer SIGKILL");
+
+	ASSERT_OK(memory_holder_wait_ready(&descs[3].worker),
+		  "wait trigger finished");
+	{
+		pid_t w;
+
+		w = waitpid(exempt.pid, &status, WNOHANG);
+		if (w == exempt.pid)
+			exempt.pid = -1;
+		ASSERT_EQ(w, 0, "exempt survived");
+
+		w = waitpid(descs[3].worker.pid, &status, WNOHANG);
+		if (w == descs[3].worker.pid)
+			descs[3].worker.pid = -1;
+		ASSERT_EQ(w, 0, "trigger survived");
+	}
+
+	if (ASSERT_OK(bpf_map_lookup_elem(bpf_map__fd(skel->maps.oomd_decisions),
+					  &key, &decision), "lookup decision")) {
+		ASSERT_EQ(decision.target_cgid, descs[2].id, "chosen cgroup");
+		ASSERT_OK(decision.terminate_ret, "terminate_ret");
+		ASSERT_TRUE(decision.terminated_pid == first_pid ||
+			    decision.terminated_pid == peer_pid,
+			    "recorded terminated pid");
+	}
+
+cleanup:
+	bpf_link__destroy(root_link);
+	if (root_cg_fd >= 0)
+		close(root_cg_fd);
+	memory_holder_cleanup(&exempt);
+	memory_holder_cleanup(&peer);
+	cleanup_workers(descs, ARRAY_SIZE(descs));
+	cleanup_cgroup_environment();
+	test_oomd_reactive__destroy(skel);
+}
+
+void serial_test_oomd_reactive(void)
+{
+	if (test__start_subtest("user_oomd_xattrs"))
+		run_user_oomd_xattrs_test();
+	if (test__start_subtest("user_oomd_xattr_inheritance_and_root_only"))
+		run_user_oomd_xattr_inheritance_and_root_only_test();
+	if (test__start_subtest("user_oomd_kill_whole_cgroup"))
+		run_user_oomd_kill_whole_cgroup_test();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oomd_reactive.c b/tools/testing/selftests/bpf/progs/test_oomd_reactive.c
new file mode 100644
index 000000000000..57c0f27f2fba
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oomd_reactive.c
@@ -0,0 +1,2 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "../../../../kernel/bpf/preload/oomd/oomd_reactive.bpf.c"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

