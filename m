Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245483;
	b=UyTmY3v5yWhiC0dKKAsvj5LIu81oMJXY02sxYtIzjDq8p0FanG+1kjsYaMrn6qr7FnJJ
	 z6jiLCFOniT1ezCghbrg7VIQ/ud34pLoejQYVETSBNj6ciHP4XEcAY6ipr5EYprCc3Rz3
	 H3eulhTrOyzhnmhalcYH8pmSMeJgzoN0XaEmUqnzjoi5LZm7AFbrvlQLvdXA4zAhX6QZz
	 SnRmg4BZ3Um/LAMmlmIfe9uHDvaUsYa2pOSyKVXeiE5PtKwUcjHDNl+cJOvns0iMt/xCK
	 v8JVdLGO2zxMYsHWXNWd7Uio/CQ2G1ZJwOath/pafYDJdIz2Ox5GLmepPThKgCPu9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5m2Mkbb+gHqZk8OvA1hzS/iDhyaBlmFeGKD30nbDRRY=;
	b=KxYa+1NCTIbn/inMaH1V/orMqNgc+kCWDUoehmZ2jaASvpXTWde48R0T2o3hXqOwJuiC
	 8buLnBzSUEYMrHbkFOwPoUfy/vrZvZx5xm82+djkzBbwXm5cKaYw1zvApPKYJ8gxy8PDO
	 UEAmn+NLaCdOeW0MF+mBm1wO9UqgoIH73sJm64HMno5mlj2vEqqRm05/Q2HLTzUKmhLo5
	 pjdViDcOG8Ni3qkXX/jyuqQQinjCikGr3xRi2LscUvS0WKOpqU3Alcj0sZ0SR0QJbXGYy
	 CMf/T7pP+iNvtLTAVOzagFHbiPfJ45+BNK0Fhz+IWJ5Fcg8c9SE0eswU8RFVA3H7l0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AboPRrI9;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003F860A3831
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 21:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003F860A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AboPRrI9
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5727b04b81eso8551438b6e.3
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 13:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245481; x=1796850281; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5m2Mkbb+gHqZk8OvA1hzS/iDhyaBlmFeGKD30nbDRRY=;
        b=AboPRrI91KCuHI0RUkT6IC7qy8T7YG7ydvBPDAzLXNX0aP4RByIrSNlkJiHWoK3dJ0
         kiJlXh9wrbj1u6yNIvwFHWl0UGL/vHcdSXdx9sOE6P1aMAF9n0ccTbSnSZpIktfuuXZO
         uj6d0+zTmJeYtZpXNXncC5HcYj5GJ9L0+ipbGF9dh/+tSL4XjS6KSk2rwV0vt6N+wu0I
         Iod67n6I2/CXPSzvu5TJ2ncDKl1FPOCyTmWd5PAocvRZNIU7PVyTvKcPZp6sgdBR25s/
         m38qaZMTumOkNjCLTLvxobjwk94A9+6hOUcIGm0RE4Bp6LXyaQ27gunavLPG0kxWSZLA
         o4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245481; x=1796850281;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5m2Mkbb+gHqZk8OvA1hzS/iDhyaBlmFeGKD30nbDRRY=;
        b=hasKNlcHDGjbmXZKJ0NR8kz+vqNBT+vL6NCoiGxFmkG19nCKqEf7m4WS+ITd4zsTXM
         BjElKLvarfbiXVvzpiwghfpHS7eOzBLvYsClA98l9GyHZ1kXlZh7zmTe0A6nCpfXy1qa
         d2dUIw524HvlsQddRFYSuQ/CkqnPNUoc4Xu7uWr4Z9QEMaZRbfzXcT4hedUhPdJQ/nPH
         y2JBAWkA1KDNVZAoxvx3hQB2gQ4Bwhlf8oBs6ZzQRFiNV5YHHFe0Jx4poMrMa8sAVby7
         oWAeB8sS950VAKUvvWMmlvqIyFQK1/1XWj/ATTodY3xDmI8H18l14GQ/Afuby3tZjRdF
         PqlA==
X-Forwarded-Encrypted: i=1; AL+hErFwiJZ79N3Lyc5L0wOIpqNTni4k+Z0MH5228fRGI+K4Ff3WPe+9KR50G9NuVPuho993+zTY509S@vger.kernel.org
X-Gm-Message-State: APuU4Z/KOxa2xa85LW4PJNF+qIesJ54bkSLzHrErpuieWy9Q05jiKLyu
	GsihfQHKcvzsigzcOQ2WoCU8NLrQW7HQcXE39H1j4v6SL2XKYjcRKH0O/H5EgP6VkPsnYKXme4b
	s9zmcUhIp7A==
X-Received: from iouw26.prod.google.com ([2002:a05:6602:35a:b0:9c7:75ad:5e83])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f4b:b0:573:2541:180e
 with SMTP id 5614622812f47-57a0a11188fmr47568059b6e.10.1796245480553; Wed, 02
 Dec 2026 13:04:40 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:03 -0800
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
Message-ID: <20261202210415.517651-14-bgardon@google.com>
Subject: [PATCH bpf-next v4 13/17] selftests/bpf: Add bpf_oom_proactive_kill()
 proactive OOM test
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

Add a BPF selftest exercising bpf_oom_proactive_kill() from a
BPF_PROG_TYPE_SYSCALL program.

Verify that OOM_SCORE_ADJ_MIN (-1000) tasks and out-of-hierarchy memcg
attributions return -EINVAL while an eligible task is terminated with
SIGKILL and increments memory.events oom_kill.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../bpf/prog_tests/test_oom_proactive_kill.c  | 119 ++++++++++++++++++
 .../bpf/progs/test_oom_proactive_kill.c       |  46 +++++++
 .../bpf/progs/test_oom_proactive_kill.h       |  12 ++
 3 files changed, 177 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
new file mode 100644
index 000000000000..ca2165f03278
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+#include "progs/test_oom_proactive_kill.h"
+#include "test_oom_proactive_kill.skel.h"
+
+/*
+ * Serialized because bpf_oom_proactive_kill() acquires the global oom_lock
+ * and kills processes via the OOM path, which would collide with other OOM
+ * tests running in parallel under test_progs -j.
+ */
+void serial_test_oom_proactive_kill(void)
+{
+	const char *cg_a = "/oom_proactive_a";
+	const char *cg_b = "/oom_proactive_b";
+	struct test_oom_proactive_kill *skel = NULL;
+	struct memory_holder w_protected, w_target;
+	struct proactive_kill_args args = {};
+	int cg_a_fd = -1, cg_b_fd = -1;
+	unsigned long long id_a, id_b;
+	int prog_fd, status = 0;
+	char buf[4096] = {};
+	char pbuf[32];
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = &args,
+		.ctx_size_in = sizeof(args),
+	);
+
+	memory_holder_init(&w_protected);
+	memory_holder_init(&w_target);
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		return;
+
+	cg_a_fd = create_and_get_cgroup(cg_a);
+	cg_b_fd = create_and_get_cgroup(cg_b);
+	if (!ASSERT_GE(cg_a_fd, 0, "create cg_a") ||
+	    !ASSERT_GE(cg_b_fd, 0, "create cg_b"))
+		goto cleanup;
+
+	id_a = get_cgroup_id(cg_a);
+	id_b = get_cgroup_id(cg_b);
+	if (!ASSERT_GT(id_a, 0, "get_cgroup_id cg_a") ||
+	    !ASSERT_GT(id_b, 0, "get_cgroup_id cg_b"))
+		goto cleanup;
+
+	skel = test_oom_proactive_kill__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	prog_fd = bpf_program__fd(skel->progs.proactive_kill_prog);
+
+	if (!ASSERT_OK(memory_holder_spawn(&w_protected, 0, 0, -1000, false),
+		       "spawn_protected") ||
+	    !ASSERT_OK(memory_holder_spawn(&w_target, 0, 0, 0, false),
+		       "spawn_target"))
+		goto cleanup;
+
+	snprintf(pbuf, sizeof(pbuf), "%d", w_protected.pid);
+	if (!ASSERT_OK(write_cgroup_file(cg_a, "cgroup.procs", pbuf),
+		       "place_protected"))
+		goto cleanup;
+	snprintf(pbuf, sizeof(pbuf), "%d", w_target.pid);
+	if (!ASSERT_OK(write_cgroup_file(cg_a, "cgroup.procs", pbuf),
+		       "place_target"))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_start(&w_protected), "start_protected") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&w_protected), "wait_protected") ||
+	    !ASSERT_OK(memory_holder_start(&w_target), "start_target") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&w_target), "wait_target"))
+		goto cleanup;
+
+	/* OOM_SCORE_ADJ_MIN (-1000) task must be rejected with -EINVAL */
+	args.cgroup_id = id_a;
+	args.pid = w_protected.pid;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_protected"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_oom_score_adj_min");
+
+	/* Task outside origin memcg hierarchy must be rejected with -EINVAL */
+	args.cgroup_id = id_b;
+	args.pid = w_target.pid;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_wrong_cg"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_wrong_hierarchy");
+
+	/* Eligible task inside origin memcg must be terminated via OOM */
+	args.cgroup_id = id_a;
+	args.pid = w_target.pid;
+	args.wait_on_oom_lock = 1;
+	if (!ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_kill") ||
+	    !ASSERT_OK((int)topts.retval, "proactive_kill_retval"))
+		goto cleanup;
+
+	ASSERT_EQ(waitpid(w_target.pid, &status, 0), w_target.pid, "waitpid_target");
+	w_target.pid = -1;
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "target_sigkill");
+
+	if (ASSERT_OK(read_cgroup_file(cg_a, "memory.events", buf, sizeof(buf)),
+		      "read memory.events"))
+		ASSERT_OK_PTR(strstr(buf, "oom_kill 1"), "oom_kill incremented");
+
+cleanup:
+	memory_holder_cleanup(&w_protected);
+	memory_holder_cleanup(&w_target);
+	if (cg_a_fd >= 0)
+		close(cg_a_fd);
+	if (cg_b_fd >= 0)
+		close(cg_b_fd);
+	test_oom_proactive_kill__destroy(skel);
+	cleanup_cgroup_environment();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
new file mode 100644
index 000000000000..591a2e0b284d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <errno.h>
+#include <bpf/bpf_helpers.h>
+#include "test_oom_proactive_kill.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("syscall")
+int proactive_kill_prog(struct proactive_kill_args *args)
+{
+	struct mem_cgroup *memcg = NULL;
+	struct task_struct *task;
+	u64 flags = args->flags;
+	struct cgroup *cgrp;
+	int ret;
+
+	if (args->wait_on_oom_lock)
+		flags |= BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK;
+
+	task = bpf_task_from_pid(args->pid);
+	if (!task)
+		return -ESRCH;
+
+	if (args->cgroup_id) {
+		cgrp = bpf_cgroup_from_id(args->cgroup_id);
+		if (!cgrp) {
+			bpf_task_release(task);
+			return -ENOENT;
+		}
+		memcg = bpf_get_mem_cgroup(&cgrp->self);
+		bpf_cgroup_release(cgrp);
+		if (!memcg) {
+			bpf_task_release(task);
+			return -ENODEV;
+		}
+	}
+
+	ret = bpf_oom_proactive_kill(memcg, task, "bpf proactive oom test",
+				     flags);
+
+	if (memcg)
+		bpf_put_mem_cgroup(memcg);
+	bpf_task_release(task);
+	return ret;
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h
new file mode 100644
index 000000000000..d3bf7596de21
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __TEST_OOM_PROACTIVE_KILL_H
+#define __TEST_OOM_PROACTIVE_KILL_H
+
+struct proactive_kill_args {
+	__u64 cgroup_id;
+	__u64 flags;
+	__s32 pid;
+	__u32 wait_on_oom_lock;
+};
+
+#endif /* __TEST_OOM_PROACTIVE_KILL_H */
-- 
2.56.1.911.g883d8bcb20-goog

