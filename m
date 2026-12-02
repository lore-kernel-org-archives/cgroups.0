Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245487;
	b=tOGbS8m0ZblcwhCLOxsU7l4Oy82bT/Pum5VSqjXRlowfYPo14UnGZMsoMgsU9IFk+dgT
	 y7/Zhsx8iszLTna32zvdQ1ZFrLQgmZz55o9kew54W0iveKgnha4K9C+CgUWAsLMgL9HJd
	 OtqfgEzCRfx/+upVloIAEi7c8Ydc8MIrjLjn5nwwaqPrdpxVz/PXwCfxI2k6XE62nDAJP
	 s9vIU3PYD/Dty15qcNzSN0biHb9GOcfi6jzEVxKz/p6tkCKMsKG98UXytkkcng2ayBJ5R
	 xU+smAnIYoL3QSHQOkDg8ABGuos5wnMgT5TlfCBmvSgNjKo/p/RaVWZurzCjm0295hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WiNavR5XmUTtt5AMOneV7oam97eBiRfEQWh6vcDS5Rk=;
	b=0HfYWFqhlPyxFYfxwyAyciQePWfFUpvSVDHSCbjGbfh+uRx0KAFVzyfJbvRVkSpwG15T
	 rnJvQVszLjUGNK6TFP9+3KN0M9zz/64uABGBr5DuNbOIdxDTd7bTvktDsiuptGXJDQeN6
	 t/n8JDuCCjZt7QCNwlulr4q2/57+8OBhj2TbldspXMsBYgETcXAoGaCXkSFFcRcFFBGBr
	 p39cS7/CtQfnQjKt7PnTD09km32pbldbJf9LvfRMmYNClV0vA/ZQY643L2Wj0G5m5dcdX
	 UOfx1a8qJnPhd2IJmt5KeLzV/aiu/41rpkscfTRHFdpMappyPfCg3mTSB2iVBtrsOPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YSa1Vs6A;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A32B60A6F61
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 21:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A32B60A6F61
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YSa1Vs6A
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4db3db8687fso17724441b6e.0
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 13:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245486; x=1796850286; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WiNavR5XmUTtt5AMOneV7oam97eBiRfEQWh6vcDS5Rk=;
        b=YSa1Vs6AICF3UGsGEj4IbGYxPhP5pGBBisA8cBYV+x2s+muRGzznHpAKmLDK5FBdHh
         BdyO+nC6jazInIfWSdPaGhRS1O5dWb6P5qdiSuTR2HBg08LgYuziKHxI+mzSFptvCb0D
         7FQlMXXzWOWoCPukX4BgpRjdmaDeMj0g7iypmwBqW3pLNCrlp0ZYnMued0XGvZvsCsi/
         BAEx+/sjlUtY4CPt5x07Rf03g+ZAISAkUsK9tPrsoukTRZfAlB58IQbMOctZTgpX7PBr
         KHcSEpWpijkm9CL0zEeGZl7y3uGNQI/SMPXCFwaBnMUdGj5K66z+Rm+1ValEjiIWhG5r
         3/rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245486; x=1796850286;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WiNavR5XmUTtt5AMOneV7oam97eBiRfEQWh6vcDS5Rk=;
        b=cXEMMmibfTVlJ1zk1YgCymhrpFrm4EmabocvPEKPRViNuZrPPYoMmSgdeYhik5dICF
         VvCRjWeCtSbwNKqf7wmLsjUzmbzAIdc7jXjPwWPPWxX0mgRvLM1zuHFqdcQh0OvLqMZW
         BfYSDz1rjT75913ZeOEtyG0uqbWmQrTSLDb0+6bUURZNBN+VHe4lYNh9Fk51l75jBXaF
         3B5G9d/zjnnl2BoBFSEaw7A4+bl1hKOg58fjrG6scyIlrb0KlpBgsQcNtQhxojwK9niM
         MVRYHABlma3Bvy5bVa9bL5SGNYBnUyMp0bxbG6A3DsbUm42+PCqobG8fs1TpDSeoVOZ0
         KByA==
X-Forwarded-Encrypted: i=1; AL+hErGKw7U+VOuzDD/ddBD5Y/eQc7PQiwUla0/RtSUvs7G+j1fb29JulOhM2RrtlxH0XwnFIvxfUBTi@vger.kernel.org
X-Gm-Message-State: APuU4Z8MYAVuflh8Nw5r6I3DeNic0WkD9rGryKdRaIx2vLivv4QR8hRm
	vY51bB5Uuw5vAPfwAMpu2LiOwn3bZUaLpA6BLtbidOyJbpvOElS4Ksf8oEGQ3XlFEZltG6cr6bQ
	Pm2dENTccsA==
X-Received: from iodw13.prod.google.com ([2002:a5d:816d:0:b0:9c7:5b22:eaaa])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4fcc:b0:4f7:d324:bc3a
 with SMTP id 5614622812f47-57a0a9343d5mr49433119b6e.18.1796245485845; Wed, 02
 Dec 2026 13:04:45 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:06 -0800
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
Message-ID: <20261202210415.517651-17-bgardon@google.com>
Subject: [PATCH bpf-next v4 16/17] selftests/bpf: Add bpf_mem_cgroup_raise_max()
 OOM test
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

Add a BPF selftest attaching a BPF OOM handler to a small memory
cgroup, which calls bpf_mem_cgroup_raise_max() to expand memory.max
on OOM. This allows a 24 MB allocation to succeed without terminating the
allocating task.

Also verify BPF_PROG_TYPE_SYSCALL negative and boundary cases: equal or
lower limits and root memcg return -EINVAL, while UINT64_MAX clamps
cleanly to "max".

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../bpf/prog_tests/test_oom_raise_max.c       | 135 ++++++++++++++++++
 .../selftests/bpf/progs/test_oom_raise_max.c  |  55 +++++++
 .../selftests/bpf/progs/test_oom_raise_max.h  |  10 ++
 3 files changed, 200 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.h

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c b/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
new file mode 100644
index 000000000000..6b803d4560e9
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
@@ -0,0 +1,135 @@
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
+		return;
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
+	ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid");
+	worker.pid = -1;
+	ASSERT_TRUE(WIFEXITED(status) && WEXITSTATUS(status) == 0,
+		    "child_survived");
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.max", buf, sizeof(buf)),
+		      "read memory.max")) {
+		char expected[64];
+
+		snprintf(expected, sizeof(expected), "%lu", 64 * MB);
+		ASSERT_OK_PTR(strstr(buf, expected), "memory.max raised");
+	}
+
+	if (ASSERT_OK(read_cgroup_file(cg_path, "memory.events", buf,
+				       sizeof(buf)), "read memory.events")) {
+		ASSERT_OK_PTR(strstr(buf, "oom 1"), "oom event recorded");
+		ASSERT_OK_PTR(strstr(buf, "oom_kill 0"), "no task killed");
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
+		ASSERT_OK_PTR(strstr(buf, "max"), "memory.max unlimited");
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
2.56.1.911.g883d8bcb20-goog

