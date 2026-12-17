Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550387;
	b=wVmvB0RPsY/gwETfDaS3Uwx13g4Ikn5oi7NJclAmnH9tvVu48l+yq1l7vCpK0O0eBunB
	 RyXbpA5LCNR1mcol2pyOC34oVYQOYldc6IxwnPgeK8UPb9lZFOcFSN5SkQJdYcUEs7eWx
	 P0tutc8tQneg8Xf/mN6ktmjLRsn68WTcxu5hylJbdLqw86uEHgANcWTjSGOnSw2gpF6dw
	 nbbk9EM4lXjh8wW2q5/yBkAVi0mrSGTawe/MEC0Y9NOZADtggcNTvYZcizOzMbzBdG5UT
	 TY4CsfemOpR4zG2qgzrMV6ofaCxjR8+Ny5v1xBEYo17FJlPGaEG0S1oATOyxeZ97RFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JIcdg8d5Bhcr24SJBAIBVzVJYU7Hm7d2BGnEA4oZadY=;
	b=VwOyqh8OV3DUWn0Q7xWgs85/shi5lN3q1PvY3bo3Q6+HXDeLc+fsMDS/IlKlHT2vvHhA
	 XCfDb064MWJGrhg/NkjDWwqGOF5r+AOpQF0ucvgsrX80DWw5bE1mrPGtisL+HD+byZ+Y6
	 W+htLpNAAgW8qK5qCWcY70wOyQomcirfgUddAaUpM84BV97S1b36RJu+CLn7hUChHShi4
	 Zy9llG0hJll5zEoIFeaqKNGYR/bPuLWq+x8Rvb6IjNh60ck8NuQST1aMjJIEyOvG8xII/
	 zRCIQBJKbrop/lYuPLkGX6nilFO3zgccYHn5YWGn1SG6AHxebEGzkDF0bIKZUG3H+xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F5fsQ8kE;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACC860768A5
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACC860768A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F5fsQ8kE
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57e3f40cc16so1012021b6e.3
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550386; x=1798155186; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIcdg8d5Bhcr24SJBAIBVzVJYU7Hm7d2BGnEA4oZadY=;
        b=F5fsQ8kEnC75qxBGgHNuT3X6dWKxxD+eKrfaCnkN8MpxBktWTS6KdxmlGKAbSbalHL
         OyVOA96DE2ut5AHo5BgrhILbNGRAmP5h36Q1s133RfnL4A4kS1LlyPyPRgpfvaO4KWak
         uV3vi3A4JyLParW0OtkQuOzpGHjQ6f9T2S7gRyQrgnB5DRO85mQlK/4pJJiwfKzJhPKz
         0OO+bdJnQI/0WyxcehcBgmkLVhNwfk91NzFdQ5u3rRI8jD0TycD1JXHZ/2ig1sxR/2XN
         0Cj7wO68Sd9z7y8P3c2DZQlQNPz5vmqPRwdFBxKXo9hxDHlcYozwMYxBKsuYBNXQTZGA
         WYeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550386; x=1798155186;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIcdg8d5Bhcr24SJBAIBVzVJYU7Hm7d2BGnEA4oZadY=;
        b=JfpeNhuCvWC+4rKN3/jB5UjvoIoU+32TxvC9tqY/Boi+aOWpmQQJgf3C/6xX7efD2a
         zGN00HMKLp/uwE6XZDsjC588jpYvO9b1NAL/9EUJc/84kZ5U3ymgqR0LCoBiqyQ+kmxL
         lHtZtsCKunJ1CYH/pwRDBb05GWuk8BnmQlNEWn+idMos3jFJTxuFbRt3IGdNKBsXuaAI
         cRDFEwcwhzHe7DFtsSEYXtK2aBy78i3eWfeo5JddSdZlH3Lg3eoSqIyd9iaVI4gmrYY+
         Zv02Nz+0XdAigSnV/5dCMr1ZbFMz/reJrtb+m6b+q+rlif09s5SHrhIV3ViNgDW5YvGV
         3eaQ==
X-Forwarded-Encrypted: i=1; AL+hErH3GYBv+X58ouOjCk7MZXBR/Q7pphqjJyc6c4p0/Ag27uwuZ3P/CaATs4Sd7cP7tXgz21v3+Up9@vger.kernel.org
X-Gm-Message-State: AB4q+uHSCjLcoeAMWMQGyY0tgzfhHSPoEPtJtjdF4kQw6OOARMaMZRrK
	8qLaJYHlGUXTQrm8vV43q9CxtbP9Phk+5UIPoznROnS3AN9+pTbLLom64KZgs1QOpGDbC4KlTsk
	zqfO0XsV7Dw==
X-Received: from jabel8.prod.google.com ([2002:a05:6638:4d88:b0:624:4d26:425a])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a02:b0:567:cbf5:bb95
 with SMTP id 5614622812f47-5826e98c9bemr2762116b6e.7.1797550385506; Thu, 17
 Dec 2026 15:33:05 -0800 (PST)
Date: Thu, 17 Dec 2026 15:32:04 -0800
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
Message-ID: <3343c15d5c60cad508261b2042ee6f235f743046.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 35/36] selftests/bpf: Add bpf_mem_cgroup_raise_max()
 OOM test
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

Add a BPF selftest attaching a BPF OOM handler to a small memory
cgroup, which calls bpf_mem_cgroup_raise_max() to expand memory.max
on OOM. This allows a 24 MB allocation to succeed without terminating the
allocating task.

Also verify BPF_PROG_TYPE_SYSCALL negative and boundary cases: equal or
lower limits and root memcg return -EINVAL, while UINT64_MAX clamps
cleanly to "max".

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series and switched strstr() checks
  to ASSERT_HAS_SUBSTR().
---
 .../bpf/prog_tests/test_oom_raise_max.c       | 136 ++++++++++++++++++
 .../selftests/bpf/progs/test_oom_raise_max.c  |  55 +++++++
 .../selftests/bpf/progs/test_oom_raise_max.h  |  10 ++
 3 files changed, 201 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c b/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
new file mode 100644
index 000000000000..b5f37b1357f3
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <stdint.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+
+#define MB (1024UL * 1024UL)
+#include "progs/test_oom_raise_max.h"
+#include "test_oom_raise_max.skel.h"
+
+/*
+ * Serialized because this test attaches a bpf_oom_ops handler and triggers a
+ * real memcg OOM, which can collide with other OOM tests under test_progs -j.
+ */
+void serial_test_oom_raise_max(void)
+{
+	LIBBPF_OPTS(bpf_cgroup_opts, opts);
+	const char *cg_path = "/oom_raise_test";
+	struct test_oom_raise_max *skel = NULL;
+	struct bpf_link *link = NULL;
+	struct raise_max_args args = {};
+	struct memory_holder worker;
+	int cg_fd = -1, prog_fd, status = 0;
+	unsigned long long cg_id;
+	char buf[256] = {};
+	char pbuf[32];
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = &args,
+		.ctx_size_in = sizeof(args),
+	);
+
+	memory_holder_init(&worker);
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		goto cleanup;
+
+	cg_fd = create_and_get_cgroup(cg_path);
+	if (!ASSERT_GE(cg_fd, 0, "create_cgroup"))
+		goto cleanup;
+
+	cg_id = get_cgroup_id(cg_path);
+	if (!ASSERT_GT(cg_id, 0, "get_cgroup_id"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%lu", 16 * MB);
+	if (!ASSERT_OK(write_cgroup_file(cg_path, "memory.max", buf),
+		       "set memory.max"))
+		goto cleanup;
+	write_cgroup_file(cg_path, "memory.swap.max", "0");
+
+	skel = test_oom_raise_max__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	skel->bss->new_max_bytes = 64 * MB;
+
+	link = bpf_map__attach_cgroup_opts(skel->maps.test_bpf_oom_raise,
+					   cg_fd, &opts);
+	if (!ASSERT_OK_PTR(link, "attach_cgroup")) {
+		link = NULL;
+		goto cleanup;
+	}
+
+	if (!ASSERT_OK(memory_holder_spawn(&worker, 24 * MB, 0, 0, true),
+		       "spawn_worker"))
+		goto cleanup;
+
+	snprintf(pbuf, sizeof(pbuf), "%d", worker.pid);
+	if (!ASSERT_OK(write_cgroup_file(cg_path, "cgroup.procs", pbuf),
+		       "place_worker") ||
+	    !ASSERT_OK(memory_holder_start(&worker), "start_worker"))
+		goto cleanup;
+
+	if (ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid")) {
+		worker.pid = -1;
+		ASSERT_TRUE(WIFEXITED(status) && WEXITSTATUS(status) == 0,
+			    "child_survived");
+	}
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.max", buf, sizeof(buf)),
+		      "read memory.max")) {
+		char expected[64];
+
+		snprintf(expected, sizeof(expected), "%lu\n", 64 * MB);
+		ASSERT_STREQ(buf, expected, "memory.max raised");
+	}
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.events", buf,
+				       sizeof(buf)), "read memory.events")) {
+		ASSERT_HAS_SUBSTR(buf, "\noom 1\n", "oom event recorded");
+		ASSERT_HAS_SUBSTR(buf, "\noom_kill 0\n", "no task killed");
+	}
+
+	/* Verify SYSCALL boundary and negative checks */
+	prog_fd = bpf_program__fd(skel->progs.test_raise_max_syscall);
+
+	/* Equal limit must return -EINVAL */
+	args.cgroup_id = cg_id;
+	args.max_bytes = 64 * MB;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_equal"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_equal");
+
+	/* Lower limit must return -EINVAL */
+	args.cgroup_id = cg_id;
+	args.max_bytes = 32 * MB;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_lower"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_lower");
+
+	/* Root memcg must return -EINVAL */
+	args.cgroup_id = 0;
+	args.max_bytes = UINT64_MAX;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_root"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_root");
+
+	/* UINT64_MAX must clamp cleanly to "max" */
+	args.cgroup_id = cg_id;
+	args.max_bytes = UINT64_MAX;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_max"))
+		ASSERT_OK((int)topts.retval, "raise_to_max");
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.max", buf, sizeof(buf)),
+		      "read memory.max after UINT64_MAX"))
+		ASSERT_STREQ(buf, "max\n", "memory.max unlimited");
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	bpf_link__destroy(link);
+	if (cg_fd >= 0)
+		close(cg_fd);
+	test_oom_raise_max__destroy(skel);
+	cleanup_cgroup_environment();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_raise_max.c b/tools/testing/selftests/bpf/progs/test_oom_raise_max.c
new file mode 100644
index 000000000000..e58e382791aa
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_raise_max.c
@@ -0,0 +1,55 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <errno.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "test_oom_raise_max.h"
+
+char _license[] SEC("license") = "GPL";
+
+__u64 new_max_bytes;
+
+SEC("struct_ops.s/handle_out_of_memory")
+int BPF_PROG(test_raise_max_oom, struct oom_control *oc, struct cgroup *cgrp)
+{
+	struct mem_cgroup *memcg = oc->memcg;
+
+	if (!memcg)
+		return 0;
+
+	if (bpf_mem_cgroup_raise_max(memcg, new_max_bytes))
+		return 0;
+
+	return 1;
+}
+
+SEC("syscall")
+int test_raise_max_syscall(struct raise_max_args *args)
+{
+	struct mem_cgroup *memcg;
+	int ret;
+
+	if (args->cgroup_id) {
+		struct cgroup *cgrp = bpf_cgroup_from_id(args->cgroup_id);
+
+		if (!cgrp)
+			return -ENOENT;
+		memcg = bpf_get_mem_cgroup(&cgrp->self);
+		bpf_cgroup_release(cgrp);
+	} else {
+		memcg = bpf_get_root_mem_cgroup();
+	}
+
+	if (!memcg)
+		return -ENODEV;
+
+	ret = bpf_mem_cgroup_raise_max(memcg, args->max_bytes);
+	bpf_put_mem_cgroup(memcg);
+	return ret;
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops test_bpf_oom_raise = {
+	.name = "bpf_oom_raise_max",
+	.handle_out_of_memory = (void *)test_raise_max_oom,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_raise_max.h b/tools/testing/selftests/bpf/progs/test_oom_raise_max.h
new file mode 100644
index 000000000000..f25bde9a295a
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_raise_max.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef __TEST_OOM_RAISE_MAX_H
+#define __TEST_OOM_RAISE_MAX_H
+
+struct raise_max_args {
+	__u64 cgroup_id;
+	__u64 max_bytes;
+};
+
+#endif /* __TEST_OOM_RAISE_MAX_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

