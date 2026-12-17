Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550383;
	b=ObPEoEqOecw31nMEdw22pLeD2LpbpvXkvaRGrcymSJc/3r8ukXEAejqzIC6sBalhzYas
	 sxcTQcgZ4Y+46HORvdQWS7uQ+S8WOHkApc0/nQ8Ev2Dj122hWpUo9i12bahtNN7o2zTVS
	 tpx9MfQizXrQ3tGsftUZNmYOUrjpHJ/qAkmonLAOCcOWDTtOJb43VyrXE3FfMtdLR+2f9
	 Ophil5yCV+cel7DWQrj4uGBL9WYJjPze+UJ/mEOanzkpxe3IKhWG9bwdQxSkJCRpfwJon
	 Lh3QSrqWmcoYsYA4LgI0QOmoNJvlkwnKpdcQJDRoYoGFftcC71N/ItUEHgKnfX5ehZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ak3m3CjPXnpYJ9DrXqnSMpvwj4RBfPlBx70Q6d4Xcpc=;
	b=JaGpxKn05Vk6C5061o+/HU/gFae/BRI8tzCfvQ9d7tciSWFdxZxKVyrk8vyWeTisv1mo
	 +ePb2OWu5VUrO7ff5E85RetaISubP3xyWaas3AiZ7nNxUNwX0u21sm2sdRZKEzdNFGqDy
	 nlbeKV2njfQ615StpbxlpHodrR1bxTJBMdwrl0YIKok2GXz6AY3c8UNR9cNplgL0mubW7
	 p6pZi/V8423usE8okDmzXtEpYoic4kUkrI4tmqHE7/4N5FThEYYScKSW8kHEnBwlYe+93
	 ofwdQaVbVr4npZy9vmEtBDzR4sXgsnHed6Q0luoDfypzvLuclO7/3nlGuOFq/MQvxqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fulS4KKB;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0C0606D1AE
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0C0606D1AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fulS4KKB
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-55bf11583d9so89123b6e.1
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550382; x=1798155182; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak3m3CjPXnpYJ9DrXqnSMpvwj4RBfPlBx70Q6d4Xcpc=;
        b=fulS4KKBG4AW0vdd3qZMiPcy6e6WQZ7BcQ+57Yq2kipKHX1ULVRaKv4Jwn4ScwTL2a
         Rm0si75ri9nvJIGlmAai4vKanciRMDDU+Txkly/al18N9EprjWzyJZKBLrY6h+6pd/hQ
         VAj8HX83YoVAuk4KQh4J+zDSrrUq9UVFppsK7e09akytpJpVcSUumX/XqjAkyEtUZwZl
         ko3K+945xSqzvy6vbzxHkAier9odLz0MOojZEW40XaqhHL2hQGOtboSrFTWxpdnZOjc7
         5jdZ06EqO5q/Blv0TdBMtskgaNxaF9jgTpB9Lf1qxmCVznKgskZJPAZnxuJz45xV/jfO
         XIuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550382; x=1798155182;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ak3m3CjPXnpYJ9DrXqnSMpvwj4RBfPlBx70Q6d4Xcpc=;
        b=Ke/GyIY7gTnaWHIB+YHbKsJJf4q4ShbnXfI4Alv09NqCr+SHAWFix5oV9DClxZbg4N
         91jJsz9bRQwUwCF+mBk+4PBHuneHbhg5NjAfYjObMrBzz1Ory77gERkD1MudT946jbLN
         CUCQw2nPbZ9DFqzO1UXiVcKV4QL9O61nTIlwbboJktz2q9/8nFD+TzjDlrJqu6F5Nlw8
         G5VKcC2LMP0QFK/rcoOAochgkxSnkNLMi9/kisM6CB9EDnfBDD7HWI0g3HzCDmXiyUaR
         p+JXlx4oIfImvoK/CNsAyElE6MGSUdTWGfgZ+mKeLWRw68CcLt0LOR1wLE7mRJ+Ha/3J
         IAiA==
X-Forwarded-Encrypted: i=1; AL+hErH01r9VkA9A45i+dw48FIk+tnB1n+bfMVQPCJwAqzwXqbkfhL1Pk6OkqKP4akVbtYzvWJxhDZtv@vger.kernel.org
X-Gm-Message-State: AB4q+uEJAyNIIR84bql0PUmX05d69EjlLrGcnKSlEehUr06NNe6xwMO9
	ysJY+yZRl2CezVuliWuAkIlw7Mfs8tsLjXzHz/ZRXQTxLqvOde/lsOJSv5u5uJsa9xSAUbgWvYb
	77niPvKc3zQ==
X-Received: from ilnt13.prod.google.com ([2002:a92:dc0d:0:b0:53c:2374:b4f7])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1512:b0:53a:1c29:cb37
 with SMTP id 5614622812f47-5825397ccefmr3179255b6e.38.1797550381562; Thu, 17
 Dec 2026 15:33:01 -0800 (PST)
Date: Thu, 17 Dec 2026 15:32:01 -0800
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
Message-ID: <d9e14dcc0702a7a7765f25a0a21e5537665a7349.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 32/36] bpf, preload, oomd: add bpf_preload_oomd_psi
 boot loader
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

Add CONFIG_BPF_PRELOAD_OOMD_PSI to load and attach the precompiled BPF
OOMd proactive PSI trigger to tp_btf/psi_avgs_work_tp at boot during
late_initcall_sync() and register its 4 configuration and stats maps
(oomd_psi_*) via bpf_preload_maps_register() for automatic bpffs
pinning.

pressure_threshold_pct starts at 0 (safe no-op until configured), and
operators can disable boot attachment with
bpf_preload_oomd_psi.enabled=0. Enable CONFIG_BPF_PRELOAD_OOMD_PSI=y in
the BPF selftest config and add the builtin_oomd_psi selftest subtest.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch adding the boot loader for the lightweight PSI trigger (no
  separate bpf_oom_ops link).
---
 .../admin-guide/kernel-parameters.txt         |   6 +
 kernel/bpf/preload/Kconfig                    |  13 ++
 kernel/bpf/preload/Makefile                   |   3 +
 kernel/bpf/preload/bpf_preload_oomd_psi.c     | 137 +++++++++++++
 tools/testing/selftests/bpf/config            |   1 +
 .../selftests/bpf/prog_tests/test_oomd_psi.c  | 188 ++++++++++++++++++
 6 files changed, 348 insertions(+)
 create mode 100644 kernel/bpf/preload/bpf_preload_oomd_psi.c

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0e222357029c..8ff5f719f93d 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -676,6 +676,12 @@ Kernel parameters
 
 			See Documentation/bpf/signing.rst
 
+	bpf_preload_oomd_psi.enabled=
+			[BPF] Control whether the built-in BPF OOMd proactive
+			PSI trigger (CONFIG_BPF_PRELOAD_OOMD_PSI) is attached at
+			boot.
+			Format: <bool> (default: 1)
+
 	bpf_preload_oomd_reactive.enabled=
 			[BPF] Control whether the built-in BPF OOMd reactive
 			policy (CONFIG_BPF_PRELOAD_OOMD_REACTIVE) is attached
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index 28a2c91534a7..fe57d4eb50e1 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -38,4 +38,17 @@ config BPF_PRELOAD_OOMD_THRESHOLD
 	  free_mem_target starts at 0 (inactive until configured via bpffs or
 	  bpftool map). bpf_preload_oomd_threshold.enabled=0 on the kernel
 	  command line turns it off.
+
+config BPF_PRELOAD_OOMD_PSI
+	bool "Built-in BPF OOMd proactive PSI trigger"
+	depends on 64BIT && NET && CGROUP_BPF && MEMCG && BPF_JIT && BPF_JIT_DEFAULT_ON && PSI && BPF_EVENTS && DEBUG_INFO_BTF
+	help
+	  Attach the BPF OOMd proactive PSI trigger to tp_btf/psi_avgs_work_tp
+	  at boot. When a cgroup's 10s full memory PSI reaches
+	  pressure_threshold_pct, it invokes bpf_out_of_memory() so attached
+	  bpf_oom_ops policies (such as CONFIG_BPF_PRELOAD_OOMD_REACTIVE)
+	  select and terminate a cgroup. pressure_threshold_pct starts at 0
+	  (inactive until configured via bpffs or bpftool map).
+	  bpf_preload_oomd_psi.enabled=0 on the kernel command line turns it
+	  off.
 endif
diff --git a/kernel/bpf/preload/Makefile b/kernel/bpf/preload/Makefile
index 988d1699d2e9..8a63c53fec2e 100644
--- a/kernel/bpf/preload/Makefile
+++ b/kernel/bpf/preload/Makefile
@@ -11,3 +11,6 @@ CFLAGS_bpf_preload_oomd_reactive.o += -I$(LIBBPF_INCLUDE)
 
 obj-$(CONFIG_BPF_PRELOAD_OOMD_THRESHOLD) += bpf_preload_oomd_threshold.o
 CFLAGS_bpf_preload_oomd_threshold.o += -I$(LIBBPF_INCLUDE)
+
+obj-$(CONFIG_BPF_PRELOAD_OOMD_PSI) += bpf_preload_oomd_psi.o
+CFLAGS_bpf_preload_oomd_psi.o += -I$(LIBBPF_INCLUDE)
diff --git a/kernel/bpf/preload/bpf_preload_oomd_psi.c b/kernel/bpf/preload/bpf_preload_oomd_psi.c
new file mode 100644
index 000000000000..f7878877c7a8
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_oomd_psi.c
@@ -0,0 +1,137 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/bpf.h>
+#include <linux/init.h>
+#include <linux/memcontrol.h>
+#include <linux/module.h>
+#include "bpf_preload.h"
+#include "oomd_preload.h"
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oomd/oomd_psi.lskel-little-endian.h"
+#else
+#include "oomd/oomd_psi.lskel-big-endian.h"
+#endif
+
+static bool enabled = true;
+module_param(enabled, bool, 0444);
+MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd proactive PSI trigger at boot (default: 1)");
+
+static struct bpf_map *threshold_map;
+static struct bpf_map *monitored_cgid_map;
+static struct bpf_map *cooldown_map;
+static struct bpf_map *stats_map;
+static struct bpf_map *wq_map;
+
+static int psi_preload_maps(struct bpf_preload_map_info *maps)
+{
+	strscpy(maps[0].map_name, "oomd_psi_threshold_pct", sizeof(maps[0].map_name));
+	maps[0].map = threshold_map;
+	strscpy(maps[1].map_name, "oomd_psi_monitored_cgid", sizeof(maps[1].map_name));
+	maps[1].map = monitored_cgid_map;
+	strscpy(maps[2].map_name, "oomd_psi_cooldown_ms", sizeof(maps[2].map_name));
+	maps[2].map = cooldown_map;
+	strscpy(maps[3].map_name, "oomd_psi_stats", sizeof(maps[3].map_name));
+	maps[3].map = stats_map;
+	return 0;
+}
+
+static struct bpf_preload_map_ops psi_preload_ops = {
+	.preload = psi_preload_maps,
+	.owner = THIS_MODULE,
+	.num_maps = 4,
+};
+
+static void free_maps(void)
+{
+	oomd_preload_put_map(&threshold_map);
+	oomd_preload_put_map(&monitored_cgid_map);
+	oomd_preload_put_map(&cooldown_map);
+	oomd_preload_put_map(&stats_map);
+	oomd_preload_put_map_uref(&wq_map);
+}
+
+static int __init bpf_preload_oomd_psi_init(void)
+{
+	struct oomd_psi_bpf *skel;
+	struct bpf_link *tp_link = NULL;
+	int tp_fd = -1;
+	int err;
+
+	if (!enabled || mem_cgroup_disabled()) {
+		enabled = false;
+		return 0;
+	}
+
+	skel = oomd_psi_bpf__open();
+	if (!skel) {
+		err = -ENOMEM;
+		goto out;
+	}
+	err = oomd_psi_bpf__load(skel);
+	if (err)
+		goto out;
+
+	err = oomd_preload_take_map_ref(skel->maps.pressure_threshold_pct.map_fd,
+					&threshold_map);
+	if (err)
+		goto out_close;
+	err = oomd_preload_take_map_ref(skel->maps.monitored_cgid.map_fd,
+					&monitored_cgid_map);
+	if (err)
+		goto out_close;
+	err = oomd_preload_take_map_ref(skel->maps.cooldown_ms.map_fd,
+					&cooldown_map);
+	if (err)
+		goto out_close;
+	err = oomd_preload_take_map_ref(skel->maps.stats.map_fd, &stats_map);
+	if (err)
+		goto out_close;
+
+	/*
+	 * Keep usercnt >= 1 on wq_map so bpf_wq callbacks can be initialized
+	 * and scheduled after the skeleton fds are closed.
+	 */
+	wq_map = bpf_map_get_with_uref(skel->maps.wq_map.map_fd);
+	if (IS_ERR(wq_map)) {
+		err = PTR_ERR(wq_map);
+		wq_map = NULL;
+		goto out_close;
+	}
+
+	tp_fd = skel_raw_tracepoint_open(NULL, skel->progs.oomd_psi_avgs.prog_fd);
+	if (tp_fd < 0) {
+		err = tp_fd;
+		goto out_close;
+	}
+	tp_link = bpf_link_get_from_fd(tp_fd);
+	close_fd(tp_fd);
+	if (IS_ERR(tp_link)) {
+		err = PTR_ERR(tp_link);
+		tp_link = NULL;
+		goto out_close;
+	}
+
+	bpf_preload_maps_register(&psi_preload_ops);
+
+out_close:
+	/*
+	 * Close all temporary fds explicitly because fd 0 may be allocated
+	 * early during init and skel_closenz() skips 0 (see bpf_preload_kern.c).
+	 */
+	oomd_preload_close_and_clear_fd(&skel->progs.oomd_psi_avgs.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.pressure_threshold_pct.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.monitored_cgid.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.cooldown_ms.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.stats.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.cooldown_state.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.wq_map.map_fd);
+out:
+	oomd_psi_bpf__destroy(skel);
+	if (err) {
+		oomd_preload_detach_and_put_link(&tp_link);
+		free_maps();
+		pr_warn("failed to attach PSI OOM trigger: %d\n", err);
+	}
+	return err;
+}
+late_initcall_sync(bpf_preload_oomd_psi_init);
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index 6ed35468e892..d292dfc20ffd 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -11,6 +11,7 @@ CONFIG_BPF_LSM=y
 CONFIG_BPF_PRELOAD=y
 CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y
 CONFIG_BPF_PRELOAD_OOMD_THRESHOLD=y
+CONFIG_BPF_PRELOAD_OOMD_PSI=y
 CONFIG_BPF_STREAM_PARSER=y
 CONFIG_BPF_SYSCALL=y
 # CONFIG_BPF_UNPRIV_DEFAULT_OFF is not set
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
index b8db4f54e9ed..b9a082c71822 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
@@ -1,7 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0-only
 #include <errno.h>
+#include <fcntl.h>
 #include <stdio.h>
 #include <string.h>
+#include <sys/mount.h>
 #include <sys/wait.h>
 #include <sys/xattr.h>
 #include <unistd.h>
@@ -270,6 +272,190 @@ static void run_user_oomd_psi_slice_test(void)
 	cleanup_cgroup_environment();
 }
 
+static bool param_enabled(const char *path)
+{
+	char c = 0;
+	int fd = open(path, O_RDONLY);
+
+	if (fd < 0)
+		return false;
+	if (read(fd, &c, 1) != 1)
+		c = 0;
+	close(fd);
+	return c == 'Y';
+}
+
+static void run_builtin_oomd_psi_test(void)
+{
+	const char *vip_path = TEST_PSI_SLICE "/builtin_vip";
+	const char *victim_path = TEST_PSI_SLICE "/builtin_victim";
+	struct memory_holder vip, victim;
+	struct oomd_decision dec;
+	int slice_fd = -1, vip_fd = -1, victim_fd = -1;
+	int thresh_fd = -1, mon_fd = -1, cool_fd = -1, stats_fd = -1, dec_fd = -1;
+	char bpffs_dir[] = "/tmp/oomd_psi_bpffs_XXXXXX";
+	char path_buf[PATH_MAX], buf[64];
+	bool created_bpffs = false, mounted_bpffs = false;
+	unsigned long long slice_id, victim_id;
+	__u32 key = 0;
+	__u64 base_oom, def_thresh = 1;
+
+	memory_holder_init(&vip);
+	memory_holder_init(&victim);
+
+	if (access("/proc/pressure/memory", R_OK) != 0) {
+		printf("%s:SKIP: /proc/pressure/memory is not available\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+	if (!param_enabled("/sys/module/bpf_preload_oomd_psi/parameters/enabled")) {
+		printf("%s:SKIP: bpf_preload_oomd_psi is not enabled\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+	if (!param_enabled("/sys/module/bpf_preload_oomd_reactive/parameters/enabled")) {
+		printf("%s:SKIP: bpf_preload_oomd_reactive is not enabled\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	if (!ASSERT_OK(setup_cgroup_environment(), "setup_cgroup_env"))
+		goto cleanup;
+
+	slice_fd = create_and_get_cgroup(TEST_PSI_SLICE);
+	if (!ASSERT_GE(slice_fd, 0, "create_slice"))
+		goto cleanup;
+	if (read_cgroup_file(TEST_PSI_SLICE, "memory.pressure",
+			     buf, sizeof(buf))) {
+		printf("%s:SKIP: cgroup memory.pressure is not available\n",
+		       __func__);
+		test__skip();
+		goto cleanup;
+	}
+	snprintf(buf, sizeof(buf), "%lu", 48 * MB);
+	if (!ASSERT_OK(write_cgroup_file(TEST_PSI_SLICE, "cgroup.subtree_control",
+					 "+memory"), "enable_memory") ||
+	    !ASSERT_OK(write_cgroup_file(TEST_PSI_SLICE, "memory.high", buf),
+		       "set_slice_high"))
+		goto cleanup;
+	write_cgroup_file(TEST_PSI_SLICE, "memory.swap.max", "0");
+	slice_id = get_cgroup_id(TEST_PSI_SLICE);
+	if (!ASSERT_GT(slice_id, 0, "slice_id"))
+		goto cleanup;
+
+	vip_fd = create_and_get_cgroup(vip_path);
+	victim_fd = create_and_get_cgroup(victim_path);
+	if (!ASSERT_GE(vip_fd, 0, "create_vip") ||
+	    !ASSERT_GE(victim_fd, 0, "create_victim") ||
+	    !ASSERT_OK(fsetxattr(vip_fd, "user.oomd_omit", "1", 1, 0),
+		       "omit_vip"))
+		goto cleanup;
+	victim_id = get_cgroup_id(victim_path);
+	if (!ASSERT_GT(victim_id, 0, "victim_id"))
+		goto cleanup;
+
+	if (!ASSERT_OK_PTR(mkdtemp(bpffs_dir), "mkdtemp_bpffs"))
+		goto cleanup;
+	created_bpffs = true;
+	if (!ASSERT_OK(mount("bpf", bpffs_dir, "bpf", 0, NULL), "mount_bpffs"))
+		goto cleanup;
+	mounted_bpffs = true;
+
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_psi_threshold_pct", bpffs_dir);
+	thresh_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_psi_monitored_cgid", bpffs_dir);
+	mon_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_psi_cooldown_ms", bpffs_dir);
+	cool_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_psi_stats", bpffs_dir);
+	stats_fd = bpf_obj_get(path_buf);
+	snprintf(path_buf, sizeof(path_buf), "%s/oomd_reactive_decisions", bpffs_dir);
+	dec_fd = bpf_obj_get(path_buf);
+	if (!ASSERT_GE(thresh_fd, 0, "open_thresh") ||
+	    !ASSERT_GE(mon_fd, 0, "open_monitored") ||
+	    !ASSERT_GE(cool_fd, 0, "open_cooldown") ||
+	    !ASSERT_GE(stats_fd, 0, "open_stats") ||
+	    !ASSERT_GE(dec_fd, 0, "open_decisions"))
+		goto cleanup;
+
+	/* Default threshold must be 0 (safe no-op until configured). */
+	if (!ASSERT_OK(bpf_map_lookup_elem(thresh_fd, &key, &def_thresh),
+		       "read_default_thresh") ||
+	    !ASSERT_EQ(def_thresh, 0, "default_thresh_zero"))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_spawn(&vip, 20 * MB, 0, 0, false),
+		       "spawn_vip") ||
+	    !ASSERT_OK(memory_holder_spawn(&victim, 500 * MB, MB, 0, false),
+		       "spawn_victim"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", vip.pid);
+	if (!ASSERT_OK(write_cgroup_file(vip_path, "cgroup.procs", buf),
+		       "place_vip") ||
+	    !ASSERT_OK(memory_holder_start(&vip), "start_vip") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&vip), "wait_vip"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", victim.pid);
+	if (!ASSERT_OK(write_cgroup_file(victim_path, "cgroup.procs", buf),
+		       "place_victim"))
+		goto cleanup;
+
+	base_oom = read_stat_fd(stats_fd, OOMD_PSI_STAT_OOM_DECLARED);
+	if (!ASSERT_OK(set_u64_map(mon_fd, slice_id), "set_pinned_mon") ||
+	    !ASSERT_OK(set_u64_map(cool_fd, 500), "set_pinned_cool") ||
+	    !ASSERT_OK(set_u64_map(thresh_fd, 5), "set_pinned_thresh"))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_start(&victim), "start_victim"))
+		goto cleanup;
+	if (!ASSERT_OK(wait_pid_sigkill(&victim), "builtin_victim_killed"))
+		goto cleanup;
+
+	set_u64_map(thresh_fd, 0);
+	ASSERT_TRUE(wait_stat_above(stats_fd, OOMD_PSI_STAT_OOM_DECLARED,
+				    base_oom),
+		    "builtin_psi_stat_incremented");
+	assert_survived(&vip, "builtin_vip_survived");
+	if (ASSERT_OK(read_decision(dec_fd, &dec), "read_builtin_psi_decision"))
+		ASSERT_EQ(dec.target_cgid, victim_id, "builtin_psi_victim");
+
+cleanup:
+	if (thresh_fd >= 0) {
+		set_u64_map(thresh_fd, 0);
+		close(thresh_fd);
+	}
+	if (mon_fd >= 0) {
+		set_u64_map(mon_fd, 0);
+		close(mon_fd);
+	}
+	if (cool_fd >= 0) {
+		set_u64_map(cool_fd, 0);
+		close(cool_fd);
+	}
+	if (stats_fd >= 0)
+		close(stats_fd);
+	if (dec_fd >= 0)
+		close(dec_fd);
+	if (mounted_bpffs)
+		ASSERT_OK(umount(bpffs_dir), "umount_bpffs");
+	if (created_bpffs)
+		rmdir(bpffs_dir);
+	memory_holder_cleanup(&victim);
+	memory_holder_cleanup(&vip);
+	if (victim_fd >= 0)
+		close(victim_fd);
+	if (vip_fd >= 0)
+		close(vip_fd);
+	if (slice_fd >= 0)
+		close(slice_fd);
+	cleanup_cgroup_environment();
+}
+
 /*
  * Serialized because this test attaches to the global psi_avgs_work_tp
  * tracepoint and drives real memory pressure under memory.high.
@@ -278,4 +464,6 @@ void serial_test_oomd_psi(void)
 {
 	if (test__start_subtest("user_oomd_psi_slice_selection"))
 		run_user_oomd_psi_slice_test();
+	if (test__start_subtest("builtin_oomd_psi"))
+		run_builtin_oomd_psi_test();
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

