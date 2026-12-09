Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841189;
	b=ZP+CoxdqaICB5fh1cY4QMULpNsldgGwcVoLO2vPxDVjPcNg/Pj4L+kiNHdCr3LAiIXKY
	 xcjh9z9GYz/3aKFPP9GhWnjRTZ721ad/ug/YvvGQdRsc4bQWrLJrz6htQyxFBuNqNH8jX
	 Vew/RiLixs3+kHTi8Rx0RKLdZqf7DEUBwKj8Nhm5YOTZ/Ub/lxS/TjKUc9KSV+uHofFYy
	 UXH0Vdn1B53a47w+j6GiSoKkchIlJaSRO5vYbhFZIZfNzXyvt+g7yaVlLcIMCPk74ELwC
	 43V5LNtYDQ4htozHBDZUfJNpVXDE1E9jczTqHHKWQuTZGCXrSWMjTloKAiLFLCMBJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rHREN12NdLu7y3M0B/zEedQOwnbaQd91CIexXxL9/Pc=;
	b=uwnZ+JJUjBF0euI6XveEmfkBxdYzb3GKQk97S7i9OWGNnIzjVKgvxNaDsTsm41guN/UG
	 CoYjnDtXA8u3N2+49W9tPLr0DaoF/IsW24EUpYIcZwATxf//bCEp3xD0teKKzGc5ZGbXT
	 JuJpQFTA9S0eRXRJiFnKqoLbeopCToFp690Y4Jx8w6OKgm/UMJX9utGMXF79jvj33Wqqs
	 OvcyQdy5ZnWG/JIDvPl9JheTzAIq7jJ2PqQtiKseWEDhIQYZqWzj5DWaGENujE4G8fmM/
	 gQ05uzJFe4KvjEUue5p/yb+GOaQoKmzJnUWB1C81QaJEcfjaTUHzlm3Zr4LElXCP+cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="XTNtlf/c";
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6723260A2629
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6723260A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XTNtlf/c
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57ea02bd004so1077291b6e.0
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 10:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841188; x=1797445988; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHREN12NdLu7y3M0B/zEedQOwnbaQd91CIexXxL9/Pc=;
        b=XTNtlf/cvdChMPV5anWctlUZQpVVi+KyUmxzHAkqf9zBe+pLCpCoisO5yyUlInoVPN
         XdtB4EfjjdLiXtiuCgafnYnq/23LrEsjgihbG38ZVaabps1mZxmqekD+n+eY4MPJANLk
         a/IRut7Z3KWvMpHJ8/py2fvcORsoYR3cvLWADvJAIrOARelphyKR0AT2lOvuvmkCQG/V
         Ms2AAtj0X+FzqZDogDqWb81PJTwkwIEZneXgy764Mzx94zdih7ktnl8ccpkhbxp5AAOf
         lfFKeJGBdmx2jSEWdUJGmI3HFBLJOD3rINZknnaHAZ8H92nwZorx7TKICTl6+sEdBmHm
         ea5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841188; x=1797445988;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHREN12NdLu7y3M0B/zEedQOwnbaQd91CIexXxL9/Pc=;
        b=hs3WSt39GBc+ZZNjuYeDLkVaRd2zK5v10cg7NAswvnN19o0uEivwpXCwFCBT47LYSD
         s0P9UpN5jiDWyrpl/SWAoxcdXAN966fVf7P92d7K30Vm4bd1XaTxBqbMNLSzCZ5QChe/
         f/HLzMuc4rX6/xwG7gieJPZwDRkgkHeuUk5+sgd5zythYcWv2YPiPWaLeQ9ipVl9X7h7
         hsZr9Zc33vKOX7cZQhkn9dMldsj+IBmhPLofLwqkWSmVcIt9aWSOLLEJBKZ8PDjuMNwj
         uesg0Tj5Pdwuwwk6wl3eYyxLLQ17smTMB5IrU2WdpTARLesj/inx1X5xYRuzZnHE+WYA
         sg5A==
X-Forwarded-Encrypted: i=1; AL+hErFJkM6KdU09CpCOAW8QDj/h1YhRyDQPyTOPAzF2CtAa5oNVoOcp8oW6O5aElWjRHHChekXJ86y7@vger.kernel.org
X-Gm-Message-State: APuU4Z+8drhAQPn6thUn09YMnjOx4CPORHbUvQyAEwXMudNfDlG1enEb
	721iAzAF7FaLUo+weRiatL169w7wHNTA6xTijbH/TU2VcpCEhUfh5fa0MFgsqkFQIUtNBXwXW6F
	ls/t6pD448A==
X-Received: from iobgz1.prod.google.com ([2002:a05:6602:6701:b0:9ea:224b:fb62])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1984:b0:4c4:d8a0:2773
 with SMTP id 5614622812f47-57f93de89d1mr3320765b6e.32.1796841187954; Wed, 09
 Dec 2026 10:33:07 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:26 -0800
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
Message-ID: <20261209183232.2129429-8-bgardon@google.com>
Subject: [PATCH bpf-next v5 07/13] selftests/bpf: Add verifier negative tests
 for BPF OOM ops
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

Add verifier negative tests verifying BPF OOM safety boundaries:
- bpf_oom_kill_process() is rejected from SEC("syscall"),
- non-allowlisted sleepable kfuncs (bpf_copy_from_user_task_str()) and
  dual-mode sleepable kfuncs (bpf_dynptr_from_file()) are rejected from
  bpf_oom_ops handle_out_of_memory callbacks.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../selftests/bpf/prog_tests/test_oom_neg.c   | 12 ++++++++++
 .../bpf/progs/test_oom_fail_ops_dual_mode.c   | 23 ++++++++++++++++++
 .../bpf/progs/test_oom_fail_ops_sleepable.c   | 24 +++++++++++++++++++
 .../bpf/progs/test_oom_fail_syscall.c         | 15 ++++++++++++
 4 files changed, 74 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
new file mode 100644
index 000000000000..779c4dd0aa4d
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include "test_oom_fail_syscall.skel.h"
+#include "test_oom_fail_ops_sleepable.skel.h"
+#include "test_oom_fail_ops_dual_mode.skel.h"
+
+void test_oom_neg(void)
+{
+	RUN_TESTS(test_oom_fail_syscall);
+	RUN_TESTS(test_oom_fail_ops_sleepable);
+	RUN_TESTS(test_oom_fail_ops_dual_mode);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
new file mode 100644
index 000000000000..8b927595f428
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_dynptr_from_file is not allowed")
+int BPF_PROG(ops_call_dynptr_from_file, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct bpf_dynptr ptr;
+
+	return bpf_dynptr_from_file(NULL, 0, &ptr);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops_dual_mode = {
+	.name = "fail_ops_dual_mode",
+	.handle_out_of_memory = (void *)ops_call_dynptr_from_file,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
new file mode 100644
index 000000000000..e7bde123e01b
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_copy_from_user_task_str is not allowed")
+int BPF_PROG(ops_call_copy_from_user_task_str, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+	char buf[16];
+
+	return bpf_copy_from_user_task_str(buf, sizeof(buf), NULL, task, 0);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops = {
+	.name = "fail_ops_sleepable",
+	.handle_out_of_memory = (void *)ops_call_copy_from_user_task_str,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
new file mode 100644
index 000000000000..e6aa7017f500
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("syscall")
+__failure __msg("calling kernel function bpf_oom_kill_process is not allowed")
+int syscall_call_oom_kill_process(void *ctx)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+
+	return bpf_oom_kill_process(NULL, task, "disallowed");
+}
-- 
2.56.1.987.g2ec0ab4260-goog

