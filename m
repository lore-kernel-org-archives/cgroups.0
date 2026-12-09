Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841197;
	b=nHIKx91nfynnNE4DIhprKC3s72H/UZM5iY5dN3dG3nxhjGDJAqgtRoBJg5incv6D21Lx
	 SX/2PI3q3L5ak9JcFln0ctjEX5jPUEzqHMTqTnQTBD9Wle5kaFkFBpaM/W1yGGIARaxap
	 PoKVRf9jCW8tNLPL3HPbeXF5eVtb/D8kiM6kZ/TUUR4tWI5/PD0WetHIXZ2K3TrqusJra
	 0UD23frg95rrj8spcBoaWvpTUhPiPWKxJT8AialvcClYOv3TJTYNJLR85JPmuwjETW6wt
	 iYPdKRR3Vju61qj46CJL6XubALTAX27VL0bQbVWhtNv97jHxsSgo9MLhdUxVNn19dgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=atVACB1ax5MU2WCWDDu7SCViA9+Qc1Ch0HDaRYmvuII=;
	b=ux9IoWKrLM1Nsv6TU7FJlad7dMS/bCr4B7qi/tfa43BCbIcQl3c5u5SE8wbo9Wiw5qH7
	 4MJcc6LXdKkw/9OvWfirzzCgchT9Ss4zuIMsSAtiXHnI5dEp2u5PZOxrLU2RU37PwyQsO
	 /Qrqhl8fFvr1+hCF3BczHGCdnRnnlmD6rfqvb2gkGGildNjZW08GtI3eLz1OattF/E/wI
	 xQ7Li2c2mumXBiVPGBQUye/G1gS3KFew9c2FfygbX79nwum8I10EcHSS0bw7hAtMHlFL/
	 kIbUJb0C/zXDnQ+V1chScOLMt93z2v43EZOwQ430lxYEDi5bxcoP5f7t3UpLeLp7NnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZaOeHIRX;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4C7606A33F
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C4C7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZaOeHIRX
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c55ba309c2so1199556b6e.1
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 10:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841194; x=1797445994; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=atVACB1ax5MU2WCWDDu7SCViA9+Qc1Ch0HDaRYmvuII=;
        b=ZaOeHIRXYnE8XZmn0XlzttGQT84ftDEtb9g03IxCTFcyq5zcIGHHZfZBHdR+IEr1GZ
         QLnkokjdm4+C/QJWUFDha9RVtYzOwrDiN0m83t9rQkPZ+ajdS7+sb98qoZKXlzMZChnh
         YgiW6vd/9i9WFNXRXwFFe0Z1FpngvpWeV3WFzNjKE+UNYK/MGr0Y+tOs57/Qgdm0OzpB
         gFWyQiQ8OnKMof/JnHcFZIWOFxoSh2VoSDzKbbm1IcP+Wx8H6+u/jL1JsdUDTW4AvlNN
         slCvhpB+ZCkIPaagk/YcjLw5ucGUg9d4UGSdZlunz+AC2aMVL36dsm+LroiMLStteA0g
         iFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841194; x=1797445994;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atVACB1ax5MU2WCWDDu7SCViA9+Qc1Ch0HDaRYmvuII=;
        b=DPFXNbegeOv8knPVY4sHbDbhdNf4ZJwlVrW03LbmvgLibi6l+8PNqOJ2wE4zXynldU
         ZjGqOEzxk9MjTc9b/QnuC3opiMXexZY6dLyS5b8CbnWgEQFa/8TGDBpzOeMQVU+YTTSC
         Kpj8XI0dZihWQWCBonX9Ppkf6ImsQv8Xfd+3QJiCUTAlReMJ4iubRCKLeF/f+5J13hZA
         pS1g0JoG6hWLJqiYhMp4Qg3jybhykHFz+bmK/8EwHSc5vGMZeu6mlhCSbSFVqJMFKTka
         kWgfEIjWQI41UyzEL80BG/FKKctUGceN05wx7Aod8HrG4cIY3kd77vf79UqKrOu9qZyw
         CMjQ==
X-Forwarded-Encrypted: i=1; AL+hErHNga2YmUHLQ3QoLqadaiX95Wx38rzWS2dTAyN55DR9RxP2QXy0Q7r808NVz/4UJSRYF7MOFVSa@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y12tvNPUVEVMzz/qux6N/CNSiH8CZ79W/36K8qGWB6dhZ/Zo0
	qa7kvxxYV/UDgQEqfsKbtwCV4Aq/nlps0tvJqO8t0hYxLh9a5m/f/N8FhEVFa/lLDGXnMkFhpSf
	OEtP38T9xrA==
X-Received: from ilbdw20-n1.prod.google.com ([2002:a05:6e02:4114:10b0:53e:21cf:3e01])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:150c:b0:4d6:90f4:48b4
 with SMTP id 5614622812f47-57f93e74b95mr2669777b6e.54.1796841193958; Wed, 09
 Dec 2026 10:33:13 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:31 -0800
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
Message-ID: <20261209183232.2129429-13-bgardon@google.com>
Subject: [PATCH bpf-next v5 12/13] selftests/bpf: Add systemd-oomd style OOM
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
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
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
v4 -> v5:
- Deduplicate BPF program by including
  kernel/bpf/preload/oom/oomd.bpf.c and oomd.h directly.
- Drop redundant bpf_task_acquire()/release() in oomd_kill_task(),
  hoist int ret, prune unused oomd_decision fields / swap_usage read,
  and rename cleanup_cgroups() to cleanup_workers().
- Enable CONFIG_BPF_PRELOAD=y and CONFIG_BPF_PRELOAD_OOMD=y in
  selftests/bpf/config and add builtin_oomd subtest verifying
  default-disabled state, sysfs enable/disable, memcg OOM handling,
  and bpffs-pinned oomd_decisions.
---
 tools/testing/selftests/bpf/Makefile.skel     |   3 +
 tools/testing/selftests/bpf/config            |   2 +
 .../selftests/bpf/prog_tests/test_oomd.c      | 408 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_oomd.c |   2 +
 4 files changed, 415 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd.c

diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
index 334342928d01..3b3d15c5c7cc 100644
--- a/tools/testing/selftests/bpf/Makefile.skel
+++ b/tools/testing/selftests/bpf/Makefile.skel
@@ -94,6 +94,9 @@ $(BPF_OBJS): $(RDIR)/%.bpf.o: progs/%.c progs/*.h			\
 	$(call msg,$(BPF_CC_MSG),$(BINARY),$@)
 	$(Q)$(cmd_bpf_compile)
 
+$(RDIR)/test_oomd.bpf.o: ../../../../kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c \
+			 ../../../../kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.h
+
 GEN_SKEL := ./gen_bpf_skel.sh
 
 cmd_bpf_gen_skel = $(call skip_if_missing,SKEL,$<,$(@:.skel.h=.subskel.h))printf \
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index ce0db4be4d26..b388dfd77fb5 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -143,3 +143,5 @@ CONFIG_SMC_HS_CTRL_BPF=y
 CONFIG_DIBS=y
 CONFIG_DIBS_LO=y
 CONFIG_PM_WAKELOCKS=y
+CONFIG_BPF_PRELOAD=y
+CONFIG_BPF_PRELOAD_OOMD=y
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd.c b/tools/testing/selftests/bpf/prog_tests/test_oomd.c
new file mode 100644
index 000000000000..ccff4fcb3d63
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd.c
@@ -0,0 +1,408 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <sys/mount.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+#include <bpf/btf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+
+#define MB (1024UL * 1024UL)
+#include "../../../../kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.h"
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
+static void cleanup_workers(void)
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
+	if (!ASSERT_EQ(decision.target_cgid, target->id, "selected cgroup"))
+		return -1;
+	if (!ASSERT_EQ(decision.terminated_pid, target_pid, "selected task"))
+		return -1;
+	if (!ASSERT_GE(decision.scanned_candidates, 3, "scanned candidates"))
+		return -1;
+	if (!ASSERT_GE(decision.skipped_omit, 1, "skipped omitted cgroup"))
+		return -1;
+	if (!ASSERT_GE(decision.skipped_ineligible, 1, "skipped exempt cgroup"))
+		return -1;
+	if (!ASSERT_OK(decision.terminate_ret, "bpf oom terminate"))
+		return -1;
+
+	return 0;
+}
+
+static int write_sysfs_param(const char *path, const char *val)
+{
+	int fd, ret;
+
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -errno;
+	ret = write(fd, val, strlen(val));
+	close(fd);
+	return ret == (int)strlen(val) ? 0 : -EIO;
+}
+
+static void run_user_oomd_test(void)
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
+	cgroup_link = bpf_map__attach_cgroup_opts(skel->maps.bpf_oomd_ops,
+						  cgroups[0].fd, &opts);
+	if (!ASSERT_OK_PTR(cgroup_link, "attach_oomd_cgroup"))
+		goto cleanup;
+
+	root_cg_fd = get_root_cgroup();
+	if (!ASSERT_GE(root_cg_fd, 0, "get_root_cgroup"))
+		goto cleanup;
+
+	root_link = bpf_map__attach_cgroup_opts(skel->maps.bpf_oomd_ops,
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
+	cleanup_workers();
+	cleanup_cgroup_environment();
+	test_oomd__destroy(skel);
+}
+
+static void run_builtin_oomd_test(void)
+{
+	const char *param = "/sys/module/bpf_preload_oomd/parameters/enabled";
+	struct oomd_cgroup_desc *target = &cgroups[4]; /* batch-a: 35 MB */
+	struct oomd_cgroup_desc *trigger = &cgroups[5]; /* batch-b: crosses 135 MB */
+	struct oomd_policy omit_policy = { .preference = OOMD_PREFERENCE_OMIT };
+	struct oomd_decision decision = {};
+	__u64 omit_ids[3] = {};
+	char bpffs_dir[] = "/tmp/oomd_bpffs_XXXXXX";
+	char pol_path[PATH_MAX], dec_path[PATH_MAX];
+	char buf[16] = {};
+	int fd, status = 0, pol_fd = -1, dec_fd = -1, i;
+	bool created_bpffs_dir = false, mounted_bpffs = false;
+	pid_t target_pid;
+	__u32 key = 0;
+
+	fd = open(param, O_RDONLY);
+	if (fd < 0) {
+		test__skip();
+		return;
+	}
+	ASSERT_GT(read(fd, buf, sizeof(buf) - 1), 0, "read_default_enabled");
+	close(fd);
+	/* Built-in policy must be disabled by default */
+	ASSERT_EQ(buf[0], 'N', "default_disabled");
+
+	if (!ASSERT_OK(write_sysfs_param(param, "1"), "enable_builtin"))
+		return;
+
+	if (setup_environment())
+		goto cleanup;
+
+	if (!ASSERT_OK_PTR(mkdtemp(bpffs_dir), "mkdtemp_bpffs"))
+		goto cleanup;
+	created_bpffs_dir = true;
+
+	if (!ASSERT_OK(mount("bpf", bpffs_dir, "bpf", 0, NULL), "mount_bpffs"))
+		goto cleanup;
+	mounted_bpffs = true;
+
+	snprintf(pol_path, sizeof(pol_path), "%s/oomd_policies", bpffs_dir);
+	snprintf(dec_path, sizeof(dec_path), "%s/oomd_decisions", bpffs_dir);
+
+	/*
+	 * Pin-configure oomd_policies to omit critical.service, batch-b, and
+	 * batch-c so batch-a is the sole eligible candidate regardless of
+	 * which cgroup accumulates direct-reclaim pgscan.
+	 */
+	pol_fd = bpf_obj_get(pol_path);
+	if (!ASSERT_GE(pol_fd, 0, "open_pinned_policies"))
+		goto cleanup;
+
+	omit_ids[0] = cgroups[2].id; /* critical.service */
+	omit_ids[1] = cgroups[5].id; /* batch-b */
+	omit_ids[2] = cgroups[6].id; /* batch-c */
+	for (i = 0; i < ARRAY_SIZE(omit_ids); i++) {
+		if (!ASSERT_OK(bpf_map_update_elem(pol_fd, &omit_ids[i],
+						   &omit_policy, BPF_ANY),
+			       "set_pinned_omit_policy"))
+			goto cleanup;
+	}
+
+	target_pid = target->worker.pid;
+	if (!ASSERT_OK(memory_holder_start(&trigger->worker), "trigger_oom"))
+		goto cleanup;
+
+	if (!ASSERT_EQ(waitpid(target_pid, &status, 0), target_pid, "wait_builtin_target"))
+		goto cleanup;
+	target->worker.pid = -1;
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "builtin_target_sigkill");
+
+	dec_fd = bpf_obj_get(dec_path);
+	if (ASSERT_GE(dec_fd, 0, "open_pinned_decisions")) {
+		int err = -1;
+
+		/*
+		 * SIGKILL is delivered inside bpf_oom_kill_process() before
+		 * oomd_terminate_task() records terminated_pid in the map, so
+		 * wait briefly for the handler to finish updating the entry.
+		 */
+		for (i = 0; i < 50; i++) {
+			err = bpf_map_lookup_elem(dec_fd, &key, &decision);
+			if (!err && decision.terminated_pid == target_pid)
+				break;
+			usleep(10000);
+		}
+		if (ASSERT_OK(err, "lookup_pinned_decision")) {
+			ASSERT_EQ(decision.target_cgid, target->id, "pinned_target_cgid");
+			ASSERT_EQ(decision.terminated_pid, target_pid, "pinned_terminated_pid");
+			ASSERT_OK(decision.terminate_ret, "pinned_terminate_ret");
+		}
+		close(dec_fd);
+	}
+
+cleanup:
+	if (pol_fd >= 0) {
+		for (i = 0; i < ARRAY_SIZE(omit_ids); i++) {
+			if (omit_ids[i])
+				bpf_map_delete_elem(pol_fd, &omit_ids[i]);
+		}
+		close(pol_fd);
+	}
+	if (mounted_bpffs)
+		ASSERT_OK(umount(bpffs_dir), "umount_bpffs");
+	if (created_bpffs_dir)
+		rmdir(bpffs_dir);
+	cleanup_workers();
+	cleanup_cgroup_environment();
+	ASSERT_OK(write_sysfs_param(param, "0"), "disable_builtin");
+}
+
+/*
+ * Serialized because this test attaches a BPF OOM policy to the root cgroup
+ * and triggers real memcg OOMs, which would collide with other OOM tests
+ * running in parallel under test_progs -j.
+ */
+void serial_test_oomd(void)
+{
+	if (test__start_subtest("user_oomd"))
+		run_user_oomd_test();
+
+	if (test__start_subtest("builtin_oomd"))
+		run_builtin_oomd_test();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oomd.c b/tools/testing/selftests/bpf/progs/test_oomd.c
new file mode 100644
index 000000000000..0c54a7f7f96e
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oomd.c
@@ -0,0 +1,2 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "../../../../kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c"
-- 
2.56.1.987.g2ec0ab4260-goog

