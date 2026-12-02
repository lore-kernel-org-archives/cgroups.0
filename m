Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245479;
	b=3t82XI5Kisp+5TsuMUhc1ZiD3eDSrGCfzeyc4L0yfOFOMGPIyJzTKQCNfHff4YxQsDny
	 cqM+RnwAdJf+2vS9QR6M2XWj0tVGIVco29tGQECsfozfJh7eE6ciOk8uWQKcUyfBPHPbP
	 H29hAPgoyueYxNvCB5DvIMr04vNN3vSigoU3e9C3M5mWaDQ9UPbPcLhoxm2E/xwppi+ah
	 rCWGhOIrnQEtSmb95evmVphiDM/lxPxqxjxe3B1EMG758oVDrK67OiShn7NvP4ur0GZR3
	 K3x3wPf1GeGw/bY4v/hi0NK/Fnh4ggxgIpfv8gXOrHB2ellqmTY+haOzpYrCkiKemjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0Y2+c0yNyURTRTMBEk/WEYxBXHPnkqGArTd7ZD4urQg=;
	b=1JoD4ht5DorSROVMFniO7cuN0VvQT15tCi877a2UoCIL9rbteNiv0Lh9Xe2n5ovUlHMB
	 a7X8a+xi9Q/X1oSBaQ9WAD2su9MIYrWRwpV0UyleVUynwDzO6Ul/BjYqtrBDWpPfAscmG
	 zkWx262ZLF9ZKtc6ZQ0MANkPsio+I3LaNhe8TsxvgWpFIJ1x1b757hHexnaXhh4eLoDFr
	 9xFmPfN98lgyVZLs+4HmKOT3F/2roc1nW8oIrpXF2P4ESoTk5g7pYfxxer92zFTtaj6dX
	 Uj5yfCJIVHnn9QreCP0jGFYHs2RWbWsnbCfKYbCcOxFW3k2hZmhhymZNGMa3DWB1nhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="B/i2pLzT";
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF2260A3813
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 21:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF2260A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B/i2pLzT
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57ce46ad0c1so14414959b6e.2
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 13:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245478; x=1796850278; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Y2+c0yNyURTRTMBEk/WEYxBXHPnkqGArTd7ZD4urQg=;
        b=B/i2pLzTO34Trszg0iQ7XCI1t7NBNLNV5vz9AJSJhJ7JBHMBKLuKXvwxr2Hgt74vaT
         9jGpW8+RXvEfTtnXmxAqPRRGC1cDt+PXh/lf4Y9qtKqdj/d1LscwtYwn/QItpaqnsqCL
         JJ9lSdtGvmarAjkY7m52onetIkB8j3j8yBfr40c9M9y4NPYlIHkuULYIkefZxc5K52tf
         T8wdxP6pBkI8tciL88bDs2H632MxXV8lDpUEBDI36r53l3CIwdDL2jQ3JjnZVq/MMaLH
         HyvFBj8u8Y9JnqRHkF0xnp7hjiva8a9t5C0/IHAjEyPSDWCkBaVwsgMKSvLh7e9C9Gzv
         0PNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245478; x=1796850278;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Y2+c0yNyURTRTMBEk/WEYxBXHPnkqGArTd7ZD4urQg=;
        b=ZjaJ4jkleAAsM5rmZhusnFm2mNjmWQplSDcN34Uq9aFAc3hFf6OiiKrNkwY/t9qnvF
         NCFX5/tys088eB2h2hqkcdVah7C878U0JHIkCckwyoNiqzg3Ht3jjy7lJSSmT0g1co0I
         Jf1vNchjY1exYEss3aSbwLBFzPrn6zDni/P99eBkR6zmcdvzANlZrfgzkH/VMwLYLdQ3
         J+8k6YTM5dLN2JzcDakcctQuEkq8XsoUv3lTeGy4xGYfpAco6Zp04SSDDzz7+2z8xE3z
         xiUARuwEwIHQ9PD/4sGC2D2xrJei5Dih4B6M4RHWIGT2+BD18wXJq9wMfdYyw1Ly4ESL
         RDCw==
X-Forwarded-Encrypted: i=1; AL+hErFz64gU9FhTpIvbqGcwpkXjImrgk2f+KjULEthCq+FbyY2dzPCX/YMUuUFrFeuGN8d5e7lMrEbL@vger.kernel.org
X-Gm-Message-State: APuU4Z8mF/UA8NiD6E30dAouq+/flp8hKaTUeqUhVtqNGTFu7giqMi6k
	h8XAVPtcDbl5pVi0ckkeVfwzuJ2jLoNSgcCHggQsOLHLtyocufUvMermfwSzzt0jFio8w0HM86F
	Ve7A64bghfA==
X-Received: from ilef2-n2.prod.google.com ([2002:a05:6e02:6182:20b0:547:8b66:16bf])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:18a:10b0:57e:8bd6:d617
 with SMTP id 5614622812f47-57e8bd6d7damr14759798b6e.30.1796245477433; Wed, 02
 Dec 2026 13:04:37 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:01 -0800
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
Message-ID: <20261202210415.517651-12-bgardon@google.com>
Subject: [PATCH bpf-next v4 11/17] selftests/bpf: Add systemd-oomd style OOM
 policy test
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
	Ben Gardon <bgardon@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Add a BPF OOM policy example that mirrors the core candidate selection
rules used by systemd-oomd.

The policy treats leaf cgroups and memory.oom.group cgroups as candidates.
User-space ManagedOOMPreference-style inputs, are supplied through a cgroup-id
keyed map. The policy excludes "omit" candidates, demotes "avoid" candidates,
and ranks the rest by memory.stat pgscan delta with memory.current as the tie
breaker.

The selftest:
1. builds a small systemd-like hierarchy with various types of memory holders:
  a. omitted
  b. avoided
  c. normal
  d. oom_score_adj=-1000
2. attaches the policy through cgroup struct_ops
3. forces a memcg OOM
4. verifies that the selected cgroup, selected task, skipped-candidate
   accounting, and BPF OOM status match expectations.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../selftests/bpf/prog_tests/test_oomd.c      | 274 ++++++++++++++
 tools/testing/selftests/bpf/progs/test_oomd.c | 346 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_oomd.h |  33 ++
 3 files changed, 653 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd.c b/tools/testing/selftests/bpf/prog_tests/test_oomd.c
new file mode 100644
index 000000000000..001b2262a2ae
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd.c
@@ -0,0 +1,274 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+#include <bpf/btf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+
+#define MB (1024UL * 1024UL)
+#include "progs/test_oomd.h"
+#include "test_oomd.skel.h"
+
+struct oomd_cgroup_desc {
+	const char *path;
+	int fd;
+	unsigned long long id;
+	struct memory_holder worker;
+	size_t target;
+	size_t max;
+	int oom_score_adj;
+	enum oomd_preference preference;
+	bool expect_terminated;
+};
+
+/*
+ * Baseline workers total 110 MB (critical 30 + batch-a 35 + batch-c 15 +
+ * exempt 30), under the 135 MB memory.max. Once they are idle, batch-b
+ * allocates 35 MB and crosses 135 MB at ~25 MB, triggering a single
+ * deterministic OOM where critical (OMIT), batch-a (AVOID), and exempt
+ * (OOM_SCORE_ADJ_MIN) are all larger than batch-b, and batch-b (~25 MB) is
+ * larger than batch-c (15 MB).
+ */
+static struct oomd_cgroup_desc cgroups[] = {
+	{ .path = "/oomd_test", .max = 135 * MB },
+	{ .path = "/oomd_test/system.slice" },
+	{ .path = "/oomd_test/system.slice/critical.service",
+	  .target = 30 * MB, .preference = OOMD_PREFERENCE_OMIT },
+	{ .path = "/oomd_test/workload.slice" },
+	{ .path = "/oomd_test/workload.slice/batch-a.service",
+	  .target = 35 * MB, .preference = OOMD_PREFERENCE_AVOID },
+	{ .path = "/oomd_test/workload.slice/batch-b.service",
+	  .target = 35 * MB, .expect_terminated = true },
+	{ .path = "/oomd_test/workload.slice/batch-c.service",
+	  .target = 15 * MB },
+	{ .path = "/oomd_test/workload.slice/exempt.service",
+	  .target = 30 * MB, .oom_score_adj = OOM_SCORE_ADJ_MIN },
+};
+
+static void reset_cgroups(void)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		cgroups[i].fd = -1;
+		cgroups[i].id = 0;
+		memory_holder_init(&cgroups[i].worker);
+	}
+}
+
+static void cleanup_cgroups(void)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		memory_holder_cleanup(&cgroups[i].worker);
+		if (cgroups[i].fd >= 0) {
+			close(cgroups[i].fd);
+			cgroups[i].fd = -1;
+		}
+	}
+}
+
+static int setup_environment(void)
+{
+	int i, err;
+
+	reset_cgroups();
+
+	err = setup_cgroup_environment();
+	if (!ASSERT_OK(err, "setup_cgroup_environment"))
+		return -1;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		char buf[64];
+
+		cgroups[i].fd = create_and_get_cgroup(cgroups[i].path);
+		if (!ASSERT_GE(cgroups[i].fd, 0, "create_and_get_cgroup"))
+			return -1;
+
+		cgroups[i].id = get_cgroup_id(cgroups[i].path);
+		if (!ASSERT_GT(cgroups[i].id, 0, "get_cgroup_id"))
+			return -1;
+
+		if (cgroups[i].target == 0) {
+			err = write_cgroup_file(cgroups[i].path,
+						"cgroup.subtree_control",
+						"+memory");
+			if (!ASSERT_OK(err, "enable memory controller"))
+				return -1;
+		}
+
+		if (cgroups[i].max) {
+			snprintf(buf, sizeof(buf), "%zu", cgroups[i].max);
+			err = write_cgroup_file(cgroups[i].path, "memory.max",
+						buf);
+			if (!ASSERT_OK(err, "set memory.max"))
+				return -1;
+			write_cgroup_file(cgroups[i].path, "memory.swap.max",
+					  "0");
+		}
+
+		if (cgroups[i].target) {
+			err = memory_holder_spawn(&cgroups[i].worker,
+					       cgroups[i].target, 0,
+					       cgroups[i].oom_score_adj,
+					       cgroups[i].expect_terminated);
+			if (!ASSERT_OK(err, "spawn task"))
+				return -1;
+
+			snprintf(buf, sizeof(buf), "%d", cgroups[i].worker.pid);
+			err = write_cgroup_file(cgroups[i].path, "cgroup.procs",
+						buf);
+			if (!ASSERT_OK(err, "put child into cgroup"))
+				return -1;
+		}
+	}
+
+	/* Pre-allocate all baseline workers under memory.max */
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		if (!cgroups[i].target || cgroups[i].expect_terminated)
+			continue;
+
+		if (!ASSERT_OK(memory_holder_start(&cgroups[i].worker),
+			       "start baseline task"))
+			return -1;
+		if (!ASSERT_OK(memory_holder_wait_ready(&cgroups[i].worker),
+			       "wait baseline task"))
+			return -1;
+	}
+
+	return 0;
+}
+
+static int configure_policies(struct test_oomd *skel)
+{
+	int map_fd = bpf_map__fd(skel->maps.oomd_policies);
+	int i, err;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		struct oomd_policy policy = {
+			.preference = cgroups[i].preference,
+		};
+		__u64 cgid = cgroups[i].id;
+
+		err = bpf_map_update_elem(map_fd, &cgid, &policy, BPF_ANY);
+		if (!ASSERT_OK(err, "configure oomd policy"))
+			return -1;
+	}
+
+	return 0;
+}
+
+static int run_and_wait_for_oom(struct test_oomd *skel)
+{
+	int map_fd = bpf_map__fd(skel->maps.oomd_decisions);
+	struct oomd_decision decision = {};
+	struct oomd_cgroup_desc *target = NULL;
+	__u32 key = 0;
+	pid_t target_pid;
+	int status = 0;
+	int i, err;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		if (cgroups[i].expect_terminated) {
+			target = &cgroups[i];
+			break;
+		}
+	}
+	if (!ASSERT_OK_PTR(target, "find target cgroup"))
+		return -1;
+
+	target_pid = target->worker.pid;
+
+	/* Release the trigger worker to cross memory.max */
+	if (!ASSERT_OK(memory_holder_start(&target->worker),
+		       "start trigger task"))
+		return -1;
+
+	if (!ASSERT_EQ(waitpid(target_pid, &status, 0), target_pid,
+		       "waitpid trigger"))
+		return -1;
+	target->worker.pid = -1;
+
+	if (!ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			 "expected process was terminated"))
+		return -1;
+
+	for (i = 0; i < ARRAY_SIZE(cgroups); i++) {
+		if (cgroups[i].worker.pid > 0) {
+			if (!ASSERT_EQ(waitpid(cgroups[i].worker.pid, &status,
+					       WNOHANG),
+				       0, "non-target task survived"))
+				return -1;
+		}
+	}
+
+	err = bpf_map_lookup_elem(map_fd, &key, &decision);
+	if (!ASSERT_OK(err, "lookup oomd decision"))
+		return -1;
+
+	if (!ASSERT_EQ(decision.victim_cgid, target->id, "selected cgroup"))
+		return -1;
+	if (!ASSERT_EQ(decision.killed_pid, target_pid, "selected task"))
+		return -1;
+	if (!ASSERT_GE(decision.scanned_candidates, 3, "scanned candidates"))
+		return -1;
+	if (!ASSERT_GE(decision.skipped_omit, 1, "skipped omitted cgroup"))
+		return -1;
+	if (!ASSERT_GE(decision.skipped_unkillable, 1, "skipped exempt cgroup"))
+		return -1;
+	if (!ASSERT_OK(decision.kill_ret, "bpf oom kill"))
+		return -1;
+
+	return 0;
+}
+
+/*
+ * Serialized because this test attaches a BPF OOM policy to the root cgroup
+ * and triggers real memcg OOMs, which would collide with other OOM tests
+ * running in parallel under test_progs -j.
+ */
+void serial_test_oomd(void)
+{
+	LIBBPF_OPTS(bpf_cgroup_opts, opts);
+	struct bpf_link *cgroup_link = NULL, *root_link = NULL;
+	struct test_oomd *skel = NULL;
+	int root_cg_fd = -1;
+
+	if (setup_environment())
+		goto cleanup;
+
+	skel = test_oomd__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	if (configure_policies(skel))
+		goto cleanup;
+
+	cgroup_link = bpf_map__attach_cgroup_opts(skel->maps.test_bpf_oomd,
+						  cgroups[0].fd, &opts);
+	if (!ASSERT_OK_PTR(cgroup_link, "attach_oomd_cgroup"))
+		goto cleanup;
+
+	root_cg_fd = get_root_cgroup();
+	if (!ASSERT_GE(root_cg_fd, 0, "get_root_cgroup"))
+		goto cleanup;
+
+	root_link = bpf_map__attach_cgroup_opts(skel->maps.test_bpf_oomd,
+						root_cg_fd, &opts);
+	if (!ASSERT_OK_PTR(root_link, "attach_oomd_root"))
+		goto cleanup;
+
+	ASSERT_OK(run_and_wait_for_oom(skel), "run_and_wait_for_oom");
+
+cleanup:
+	bpf_link__destroy(root_link);
+	bpf_link__destroy(cgroup_link);
+	if (root_cg_fd >= 0)
+		close(root_cg_fd);
+	cleanup_cgroups();
+	cleanup_cgroup_environment();
+	test_oomd__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oomd.c b/tools/testing/selftests/bpf/progs/test_oomd.c
new file mode 100644
index 000000000000..c307fa276c43
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oomd.c
@@ -0,0 +1,346 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_core_read.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "test_oomd.h"
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	__uint(type, BPF_MAP_TYPE_HASH);
+	__uint(max_entries, 128);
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
+static __u64 cgroup_id(struct cgroup *cgrp)
+{
+	return BPF_CORE_READ(cgrp, kn, id);
+}
+
+/* Caller must hold bpf_rcu_read_lock() */
+static bool mem_cgroup_has_oom_victim(struct mem_cgroup *root_memcg)
+{
+	struct cgroup_subsys_state *pos;
+	struct task_struct *task;
+	bool found = false;
+
+	bpf_for_each(css, pos, &root_memcg->css,
+		     BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+
+		if (!m)
+			continue;
+		bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
+			if (BPF_CORE_READ(task, signal, oom_mm)) {
+				found = true;
+				break;
+			}
+		}
+		bpf_put_mem_cgroup(m);
+		if (found)
+			return true;
+	}
+
+	return false;
+}
+
+/* Caller must hold bpf_rcu_read_lock() */
+static bool mem_cgroup_killable(struct mem_cgroup *memcg)
+{
+	struct cgroup_subsys_state *pos;
+	struct task_struct *task;
+	bool killable = true;
+
+	bpf_for_each(css, pos, &memcg->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+
+		if (!m)
+			continue;
+		bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
+			if (task->signal->oom_score_adj == OOM_SCORE_ADJ_MIN) {
+				killable = false;
+				break;
+			}
+		}
+		bpf_put_mem_cgroup(m);
+		if (!killable)
+			return false;
+	}
+
+	return true;
+}
+
+static __u64 memcg_pgscan(struct mem_cgroup *memcg)
+{
+	int kswapd = bpf_core_enum_value(enum node_stat_item, PGSCAN_KSWAPD);
+	int direct = bpf_core_enum_value(enum node_stat_item, PGSCAN_DIRECT);
+	int khugepaged = bpf_core_enum_value(enum node_stat_item,
+					     PGSCAN_KHUGEPAGED);
+	int proactive = bpf_core_enum_value(enum node_stat_item,
+					    PGSCAN_PROACTIVE);
+
+	return bpf_mem_cgroup_page_state(memcg, kswapd) +
+	       bpf_mem_cgroup_page_state(memcg, direct) +
+	       bpf_mem_cgroup_page_state(memcg, khugepaged) +
+	       bpf_mem_cgroup_page_state(memcg, proactive);
+}
+
+static __u64 oomd_pgscan_delta(struct oomd_policy *policy, __u64 pgscan)
+{
+	__u64 last_pgscan = 0;
+
+	if (policy) {
+		last_pgscan = policy->last_pgscan;
+		policy->last_pgscan = pgscan;
+	}
+
+	if (last_pgscan > pgscan)
+		return 0;
+
+	return pgscan - last_pgscan;
+}
+
+static bool oomd_better_candidate(__u8 pref, __u64 delta, __u64 usage,
+				  __u8 best_pref, __u64 best_delta,
+				  __u64 best_usage, bool have_best)
+{
+	if (!have_best)
+		return true;
+
+	/* Prefer normal candidates over "avoid" candidates */
+	if (pref != best_pref)
+		return pref < best_pref;
+
+	/* Primary score: pgscan delta; tie breaker: memory.current */
+	if (delta != best_delta)
+		return delta > best_delta;
+
+	return usage > best_usage;
+}
+
+static int oomd_kill_task(struct oom_control *oc, struct task_struct *task,
+			  struct oomd_decision *decision)
+{
+	struct task_struct *t;
+	int ret;
+
+	t = bpf_task_acquire(task);
+	if (!t)
+		return 0;
+
+	if (BPF_CORE_READ(t, signal, oom_mm)) {
+		if (decision)
+			decision->killed_pid = t->pid;
+		bpf_task_release(t);
+		return 1;
+	}
+
+	ret = bpf_oom_kill_process(oc, t, "bpf systemd-oomd policy");
+	if (decision) {
+		decision->kill_ret = ret;
+		if (!ret)
+			decision->killed_pid = t->pid;
+	}
+
+	bpf_task_release(t);
+	return ret ? 0 : 1;
+}
+
+static int oomd_kill_memcg(struct oom_control *oc, struct mem_cgroup *chosen,
+			   struct oomd_decision *decision)
+{
+	struct cgroup_subsys_state *pos;
+	struct task_struct *task, *victim = NULL;
+
+	/*
+	 * Walk descendants as well as chosen itself so non-leaf
+	 * memory.oom.group candidates (which hold no direct tasks in cgroup v2)
+	 * still yield a task for bpf_oom_kill_process() to group-kill.
+	 */
+	bpf_rcu_read_lock();
+	bpf_for_each(css, pos, &chosen->css, BPF_CGROUP_ITER_DESCENDANTS_PRE) {
+		struct mem_cgroup *m = bpf_get_mem_cgroup(pos);
+
+		if (!m)
+			continue;
+		bpf_for_each(css_task, task, &m->css, CSS_TASK_ITER_PROCS) {
+			victim = bpf_task_acquire(task);
+			if (victim)
+				break;
+		}
+		bpf_put_mem_cgroup(m);
+		if (victim)
+			break;
+	}
+	bpf_rcu_read_unlock();
+
+	if (!victim)
+		return 0;
+
+	{
+		int ret = oomd_kill_task(oc, victim, decision);
+
+		bpf_task_release(victim);
+		return ret;
+	}
+}
+
+/*
+ * A systemd-oomd-style OOM policy:
+ *
+ * - candidates are leaf cgroups, or cgroups marked with memory.oom.group;
+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs are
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
+int BPF_PROG(test_oomd_out_of_memory, struct oom_control *oc,
+	     struct cgroup *attached_cgrp)
+{
+	struct mem_cgroup *root_memcg = oc->memcg;
+	struct mem_cgroup *memcg, *chosen = NULL;
+	struct cgroup_subsys_state *css_pos, *css;
+	struct oomd_decision *decision;
+	__u8 preference, best_preference = OOMD_PREFERENCE_NONE;
+	__u64 usage, pgscan, delta, swap_usage, cgid;
+	__u64 best_usage = 0, best_delta = 0;
+	struct oomd_policy *policy;
+	bool have_best = false;
+	__u32 zero = 0;
+	int swap_item;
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
+	css = &root_memcg->css;
+	if (css && css->cgroup == attached_cgrp)
+		goto out_put_root;
+
+	/* Back off without overwriting decision while a prior victim exits */
+	bpf_rcu_read_lock();
+	if (mem_cgroup_has_oom_victim(root_memcg)) {
+		bpf_rcu_read_unlock();
+		ret = 1;
+		goto out_put_root;
+	}
+	bpf_rcu_read_unlock();
+
+	decision = bpf_map_lookup_elem(&oomd_decisions, &zero);
+	if (decision) {
+		__builtin_memset(decision, 0, sizeof(*decision));
+		decision->root_cgid = cgroup_id(css->cgroup);
+	}
+
+	bpf_mem_cgroup_flush_stats(root_memcg);
+	swap_item = bpf_core_enum_value(enum memcg_stat_item, MEMCG_SWAP);
+
+	bpf_rcu_read_lock();
+	bpf_for_each(css, css_pos, &root_memcg->css,
+		     BPF_CGROUP_ITER_DESCENDANTS_POST) {
+		struct cgroup *cgrp = css_pos->cgroup;
+		bool is_leaf, is_oom_group;
+
+		is_leaf = !(cgrp->nr_descendants + cgrp->nr_dying_descendants);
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
+		policy = bpf_map_lookup_elem(&oomd_policies, &cgid);
+		preference = policy ? policy->preference : OOMD_PREFERENCE_NONE;
+
+		if (preference == OOMD_PREFERENCE_OMIT) {
+			if (decision)
+				decision->skipped_omit++;
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		if (!mem_cgroup_killable(memcg)) {
+			if (decision)
+				decision->skipped_unkillable++;
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
+
+		usage = bpf_mem_cgroup_usage(memcg);
+		pgscan = memcg_pgscan(memcg);
+		delta = oomd_pgscan_delta(policy, pgscan);
+		swap_usage = bpf_mem_cgroup_page_state(memcg, swap_item);
+
+		if (decision)
+			decision->scanned_candidates++;
+
+		if (pgscan == 0 && usage == 0) {
+			bpf_put_mem_cgroup(memcg);
+			continue;
+		}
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
+			if (decision) {
+				decision->victim_cgid = cgid;
+				decision->victim_usage = usage;
+				decision->victim_pgscan = pgscan;
+				decision->victim_pgscan_delta = delta;
+				decision->victim_swap_usage = swap_usage;
+			}
+		}
+
+		bpf_put_mem_cgroup(memcg);
+	}
+	bpf_rcu_read_unlock();
+
+	if (chosen) {
+		ret = oomd_kill_memcg(oc, chosen, decision);
+		bpf_put_mem_cgroup(chosen);
+	}
+
+out_put_root:
+	bpf_put_mem_cgroup(root_memcg);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops test_bpf_oomd = {
+	.name = "bpf_systemd_oomd_policy",
+	.handle_out_of_memory = (void *)test_oomd_out_of_memory,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oomd.h b/tools/testing/selftests/bpf/progs/test_oomd.h
new file mode 100644
index 000000000000..cbd0d9a9e928
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oomd.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __TEST_OOMD_H
+#define __TEST_OOMD_H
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
+	__u64 last_pgscan;
+};
+
+struct oomd_decision {
+	__u64 root_cgid;
+	__u64 victim_cgid;
+	__u64 victim_usage;
+	__u64 victim_pgscan;
+	__u64 victim_pgscan_delta;
+	__u64 victim_swap_usage;
+	__u64 killed_pid;
+	__u64 scanned_candidates;
+	__u64 skipped_omit;
+	__u64 skipped_unkillable;
+	__s32 kill_ret;
+};
+
+#endif /* __TEST_OOMD_H */
-- 
2.56.1.911.g883d8bcb20-goog

