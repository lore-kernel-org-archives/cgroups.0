Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550362;
	b=w9UBo29rei0sSbpi5r9Nw1mWUSufxnyE4Yxpl8iPqERAdqTkCMAY0PFmviTUjz9rV57a
	 9dYIYvvgCj0rOtGeKDVGVPS5zOpL8xSp0FCyF45YPtZakZm2xJIiErxIEnYQVoCSiFPGb
	 jdP4lmVkgL/L/qummoCew6R/QLwkYHmWgs3bvr633mzDxcYCuCSWnBzF/HsW8nFsjaKpP
	 3fKVYC7NMWbg12mADUhfGti9+09kEK54K5kDYOw5JGKtxNhMKV56dAiFSHprZdZ9cJsZ4
	 pxgle3REKAt8i/ZBRn28kVnbL70A6Uc9S4rA/3ydqWEj5iy5yDk/bjxyB3kA+LGVvPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=c5OCJHGuTmuMsclJjtnypBMLxbMBf0Vjw1DN1/yWQpU=;
	b=eWpjSL8e0WYC7MqnsbhM4lml6nyXM9Mzs0vKWiGbpaSQ5iheq80WVeJDpv/4WZtI6cYU
	 iheaXdPlvq66D81DEFaNPjIbsjebtrH3jGYS0WEaVnouTw/O8DC2BqX6RwjhYSaWaHAhx
	 k1qGxd2DpHEpAIzgDKaAEy6poWkA2zCo1oPtRnCp8Wl9zDFQ9MUvhcyYBQe+Q/MkPqWZM
	 v8nXgnETVpV539IKlpKesY1B17o3Perd3u9tM2ygfTV+kEwP22c3vOx0iZoJ3u2+ugaSj
	 YwbbuIbE1qVRKMeOo++8MwScYnU/YvN6HZQekRTD4iDshDXAJ722Cova+x+JLPBt0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gG87cuZn;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1274606A688
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1274606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gG87cuZn
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5804db92640so1974366b6e.2
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550361; x=1798155161; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5OCJHGuTmuMsclJjtnypBMLxbMBf0Vjw1DN1/yWQpU=;
        b=gG87cuZn/QQcL3PIGw6uORtAbNtCDjI02uOZYZI4v6buJnIxo08grM2pEqckl665R9
         hPE6oCAbOF/YcbnLfLV1Ul5fzSHPBFwoXBPHu6i+lavHf4ZX70TkR7Ma0seR54hrt3FU
         dMZIVttFTyntUijMcjlr1YFysRxHG/6k1ANh95I6aGwyInog00+gpnXRBshYVWBqqbFt
         JtzMLriyhm7NHRn41akAtx56CwLYFmUbzzLzueo2xNCP4xItRMXBO8nfsCnQEIGP1OQ6
         ejPaX/Ve+b7s3TBN5ancLNdA8KnW0zfgMW5El3J9EWp8CC6cLTxrmJ4P982wrU7VR/84
         ZaHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550361; x=1798155161;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c5OCJHGuTmuMsclJjtnypBMLxbMBf0Vjw1DN1/yWQpU=;
        b=2cLoGhmUUtQSr2Sh0qf8vWdnSASXl6pXPpy11fuy6bzFdk+kt3yZQOydWJ+r8S/bz8
         tSx8SB93+n5B+po/httzEhKJqVRNfeEo6C0S3zMndKFHg8bcC8aDQxe0H64bfmwjf6RQ
         R3o4KOWrsmmpsf4pNYolBW9Ad1dN/V/h/V18sp+HmSJuGt3kURf3RBI4QYo1RR2I/Jlr
         Uk9tLScz4d73wrEfg9Ly+pPvIWx7h5i96MdJmu0buM1Ep1Czly1eexwBRM1ZU5oe+4NY
         vAJglTgatj2qKVJVdbAT7uZN+/owjhxy7MaosVjG1J5kdV5+h98B5NPgmKEyerAE8xgf
         Opxg==
X-Forwarded-Encrypted: i=1; AL+hErH7XS0wXeKGrYB5Nt6Hih+XhKf5s/pT5xbXobwoGWFJKdqWWUdxAAO3DIfvGsTfLSeeeiW0vMEI@vger.kernel.org
X-Gm-Message-State: AB4q+uFF7tWAoDuYLTb8RcQLqPJTfZf+Q5cSF1RTgyBQLxhhaw9ZQeRv
	YZ+hGZixoDOslUnnm7sDtQ/chBe00Ytvaqec0jgo7bnsnWknpjmN/LsqavthoIQX5RGKv91t/z+
	tg5qvYUp6fg==
X-Received: from ionq16.prod.google.com ([2002:a5d:8510:0:b0:9e3:4940:4cc3])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1b24:b0:573:b059:4d5
 with SMTP id 5614622812f47-583bfafbc53mr419189b6e.11.1797550360398; Thu, 17
 Dec 2026 15:32:40 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:44 -0800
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
Message-ID: <be749f9790856461a927bc3188ba5a749de0e5e1.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 15/36] bpf, preload, oomd: add bpf_preload_oomd_reactive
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

Add a facility to load and attach precompiled BPF OOMd
policies to the root cgroup at boot, and start their pgscan
sampling timer.

With CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y, the policy is attached by
default. The resulting link has a standard BPF link ID
so userspace can inspect it with bpftool link, detach it via
BPF_LINK_DETACH, or replace it with a different bpf_oom_ops map via
BPF_LINK_UPDATE.

Enable CONFIG_BPF_PRELOAD=y and CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y in
the BPF selftest config and add the builtin_oomd_reactive subtest in
test_oomd_reactive.

Based on a prototype patch from Alexei Starovoitov.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Replaced custom sysfs toggle, bpffs map pinning, and kernel-internal
  attach helper with Alexei's minimal boot-time lskel loader using
  oomd_reactive_bpf__attach() (target_fd == 0) and standard BPF link
  lifecycle, plus holding a uref on pgscan_timer and invoking start().
- Made CONFIG_BPF_PRELOAD_OOMD_REACTIVE bool, default-on at boot
  (documented bpf_preload_oomd_reactive.enabled in
  kernel-parameters.txt), and added BPF_LSM dependency.

---
 .../admin-guide/kernel-parameters.txt         |   6 +
 kernel/bpf/preload/Kconfig                    |   8 +
 kernel/bpf/preload/Makefile                   |   3 +
 .../bpf/preload/bpf_preload_oomd_reactive.c   | 103 ++++++++++++
 kernel/bpf/preload/oomd_preload.h             |  68 ++++++++
 tools/testing/selftests/bpf/config            |   2 +
 .../bpf/prog_tests/test_oomd_reactive.c       | 154 ++++++++++++++++++
 7 files changed, 344 insertions(+)
 create mode 100644 kernel/bpf/preload/bpf_preload_oomd_reactive.c
 create mode 100644 kernel/bpf/preload/oomd_preload.h

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..5e9f5559704f 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -676,6 +676,12 @@ Kernel parameters
 
 			See Documentation/bpf/signing.rst
 
+	bpf_preload_oomd_reactive.enabled=
+			[BPF] Control whether the built-in BPF OOMd reactive
+			policy (CONFIG_BPF_PRELOAD_OOMD_REACTIVE) is attached
+			to the root cgroup at boot.
+			Format: <bool> (default: 1)
+
 	bttv.card=	[HW,V4L] bttv (bt848 + bt878 based grabber cards)
 	bttv.radio=	Most important insmod options are available as
 			kernel args too.
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index aef7b0bc96d6..7bcb67c72860 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -18,4 +18,12 @@ config BPF_PRELOAD_UMD
 	help
 	  This builds bpf_preload kernel module with embedded BPF programs for
 	  introspection in bpffs.
+
+config BPF_PRELOAD_OOMD_REACTIVE
+	bool "Built-in BPF OOMd reactive policy"
+	depends on 64BIT && NET && CGROUP_BPF && MEMCG && BPF_JIT && BPF_JIT_DEFAULT_ON && BPF_EVENTS && BPF_LSM && DEBUG_INFO_BTF
+	help
+	  Attach the BPF OOMd reactive policy to the root cgroup at boot.
+	  bpf_preload_oomd_reactive.enabled=0 on the kernel command line
+	  turns it off.
 endif
diff --git a/kernel/bpf/preload/Makefile b/kernel/bpf/preload/Makefile
index 20f89cc0a0a6..4556a07e8700 100644
--- a/kernel/bpf/preload/Makefile
+++ b/kernel/bpf/preload/Makefile
@@ -5,3 +5,6 @@ LIBBPF_INCLUDE = $(srctree)/tools/lib
 obj-$(CONFIG_BPF_PRELOAD_UMD) += bpf_preload.o
 CFLAGS_bpf_preload_kern.o += -I$(LIBBPF_INCLUDE)
 bpf_preload-objs += bpf_preload_kern.o
+
+obj-$(CONFIG_BPF_PRELOAD_OOMD_REACTIVE) += bpf_preload_oomd_reactive.o
+CFLAGS_bpf_preload_oomd_reactive.o += -I$(LIBBPF_INCLUDE)
diff --git a/kernel/bpf/preload/bpf_preload_oomd_reactive.c b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
new file mode 100644
index 000000000000..cf4bb3b0876e
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
@@ -0,0 +1,103 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/bpf.h>
+#include <linux/init.h>
+#include <linux/memcontrol.h>
+#include <linux/module.h>
+#include "oomd_preload.h"
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oomd/oomd_reactive.lskel-little-endian.h"
+#else
+#include "oomd/oomd_reactive.lskel-big-endian.h"
+#endif
+
+static bool enabled = true;
+module_param(enabled, bool, 0444);
+MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd reactive policy at boot (default: 1)");
+
+static struct bpf_map *pgscan_timer_map;
+
+static int __init bpf_preload_oomd_reactive_init(void)
+{
+	struct oomd_reactive_bpf *skel;
+	struct bpf_prog *start_prog;
+	struct bpf_link *link = NULL;
+	int err;
+
+	if (!enabled || mem_cgroup_disabled()) {
+		enabled = false;
+		return 0;
+	}
+
+	skel = oomd_reactive_bpf__open();
+	if (!skel) {
+		err = -ENOMEM;
+		goto out;
+	}
+	err = oomd_reactive_bpf__load(skel);
+	if (err)
+		goto out;
+
+	/*
+	 * Keep usercnt >= 1 on pgscan_timer so the periodic pgscan sampler's
+	 * bpf_timer and bpf_wq stay active after the skeleton fds are closed.
+	 */
+	pgscan_timer_map = bpf_map_get_with_uref(skel->maps.pgscan_timer.map_fd);
+	if (IS_ERR(pgscan_timer_map)) {
+		err = PTR_ERR(pgscan_timer_map);
+		pgscan_timer_map = NULL;
+		goto out_close;
+	}
+
+	/* bpftool generates it with target_fd == 0 (root of cgroup ns) */
+	err = oomd_reactive_bpf__attach(skel);
+	if (err)
+		goto out_close;
+
+	/*
+	 * This reference keeps the policy attached. The link has an ID so
+	 * userspace can inspect it via bpftool link, detach it via
+	 * BPF_LINK_DETACH, or replace it via BPF_LINK_UPDATE.
+	 */
+	link = bpf_link_get_from_fd(skel->links.oomd_react_ops_fd);
+	oomd_preload_close_and_clear_fd(&skel->links.oomd_react_ops_fd);
+	if (IS_ERR(link)) {
+		err = PTR_ERR(link);
+		link = NULL;
+		goto out_close;
+	}
+
+	start_prog = bpf_prog_get_type(skel->progs.start.prog_fd,
+				       BPF_PROG_TYPE_SYSCALL);
+	if (IS_ERR(start_prog)) {
+		err = PTR_ERR(start_prog);
+		goto out_close;
+	}
+	err = oomd_preload_run_syscall_prog(start_prog);
+	bpf_prog_put(start_prog);
+
+out_close:
+	/*
+	 * Close all temporary fds explicitly because fd 0 may be allocated
+	 * early during init and skel_closenz() skips 0 (see bpf_preload_kern.c).
+	 */
+	oomd_preload_close_and_clear_fd(&skel->progs.start.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->progs.stop.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->progs.oomd_reactive_oom.prog_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.pgscan_timer.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.oomd_decisions.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.visited_cgroups.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.oomd_pgscan_state.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.rodata_str1_1.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.bss.map_fd);
+	oomd_preload_close_and_clear_fd(&skel->maps.oomd_react_ops.map_fd);
+out:
+	oomd_reactive_bpf__destroy(skel);
+	if (err) {
+		oomd_preload_detach_and_put_link(&link);
+		oomd_preload_put_map_uref(&pgscan_timer_map);
+		pr_warn("failed to attach the reactive OOM policy: %d\n", err);
+	}
+	return err;
+}
+late_initcall_sync(bpf_preload_oomd_reactive_init);
diff --git a/kernel/bpf/preload/oomd_preload.h b/kernel/bpf/preload/oomd_preload.h
new file mode 100644
index 000000000000..0da8f3c22a3d
--- /dev/null
+++ b/kernel/bpf/preload/oomd_preload.h
@@ -0,0 +1,68 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _BPF_PRELOAD_OOMD_PRELOAD_H
+#define _BPF_PRELOAD_OOMD_PRELOAD_H
+
+#include <linux/bpf.h>
+#include <linux/fdtable.h>
+#include <linux/filter.h>
+#include <linux/rcupdate_trace.h>
+
+static inline int oomd_preload_run_syscall_prog(struct bpf_prog *prog)
+{
+	int ret;
+
+	migrate_disable();
+	rcu_read_lock_trace();
+	ret = bpf_prog_run(prog, NULL);
+	rcu_read_unlock_trace();
+	migrate_enable();
+	return ret;
+}
+
+static inline void oomd_preload_close_and_clear_fd(int *fdp)
+{
+	if (*fdp >= 0) {
+		close_fd(*fdp);
+		*fdp = 0;
+	}
+}
+
+static inline int oomd_preload_take_map_ref(int fd, struct bpf_map **dst)
+{
+	struct bpf_map *map = bpf_map_get(fd);
+
+	if (IS_ERR(map))
+		return PTR_ERR(map);
+	*dst = map;
+	return 0;
+}
+
+static inline void oomd_preload_put_map(struct bpf_map **mapp)
+{
+	if (*mapp) {
+		bpf_map_put(*mapp);
+		*mapp = NULL;
+	}
+}
+
+static inline void oomd_preload_put_map_uref(struct bpf_map **mapp)
+{
+	if (*mapp) {
+		bpf_map_put_with_uref(*mapp);
+		*mapp = NULL;
+	}
+}
+
+static inline void oomd_preload_detach_and_put_link(struct bpf_link **linkp)
+{
+	struct bpf_link *link = *linkp;
+
+	if (!link)
+		return;
+	*linkp = NULL;
+	if (link->ops->detach)
+		link->ops->detach(link);
+	bpf_link_put(link);
+}
+
+#endif /* _BPF_PRELOAD_OOMD_PRELOAD_H */
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index ce0db4be4d26..bf88ff33d28b 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -8,6 +8,8 @@ CONFIG_BPF_JIT=y
 CONFIG_BPF_KPROBE_OVERRIDE=y
 CONFIG_BPF_LIRC_MODE2=y
 CONFIG_BPF_LSM=y
+CONFIG_BPF_PRELOAD=y
+CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y
 CONFIG_BPF_STREAM_PARSER=y
 CONFIG_BPF_SYSCALL=y
 # CONFIG_BPF_UNPRIV_DEFAULT_OFF is not set
diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
index aa9293aa4758..f81ee90ddc26 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
@@ -704,6 +704,158 @@ static void run_user_oomd_pgscan_delta_test(bool wait_stale)
 	test_oomd_reactive__destroy(skel);
 }
 
+static int find_builtin_oomd_reactive_link(int *out_link_fd, int *out_map_fd)
+{
+	__u32 id = 0;
+
+	while (bpf_link_get_next_id(id, &id) == 0) {
+		struct bpf_link_info link_info = {};
+		struct bpf_map_info map_info = {};
+		__u32 link_len = sizeof(link_info);
+		__u32 map_len = sizeof(map_info);
+		int link_fd, map_fd;
+
+		link_fd = bpf_link_get_fd_by_id(id);
+		if (link_fd < 0)
+			continue;
+
+		if (bpf_link_get_info_by_fd(link_fd, &link_info, &link_len) ||
+		    link_info.type != BPF_LINK_TYPE_STRUCT_OPS ||
+		    !link_info.struct_ops.map_id) {
+			close(link_fd);
+			continue;
+		}
+
+		map_fd = bpf_map_get_fd_by_id(link_info.struct_ops.map_id);
+		if (map_fd < 0) {
+			close(link_fd);
+			continue;
+		}
+
+		if (!bpf_map_get_info_by_fd(map_fd, &map_info, &map_len) &&
+		    !strcmp(map_info.name, "oomd_react_ops")) {
+			*out_link_fd = link_fd;
+			*out_map_fd = map_fd;
+			return 0;
+		}
+
+		close(map_fd);
+		close(link_fd);
+	}
+
+	return -ENOENT;
+}
+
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
+	return c == 'Y' || c == '1';
+}
+
+static void run_builtin_oomd_reactive_test(void)
+{
+	/*
+	 * Verify the boot-attached CONFIG_BPF_PRELOAD_OOMD_REACTIVE policy
+	 * works out of the box using only cgroup xattrs (no user BPF load,
+	 * attach, or map configuration), is visible via BPF link iteration,
+	 * and supports BPF_LINK_UPDATE as well as target_fd=0 attach +
+	 * BPF_LINK_DETACH.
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
+	struct test_oomd_reactive *skel = NULL;
+	struct bpf_link *extra_link = NULL;
+	int boot_link_fd = -1, boot_map_fd = -1;
+	int status = 0;
+	size_t i;
+
+	if (!param_enabled("/sys/module/bpf_preload_oomd_reactive/parameters/enabled")) {
+		printf("%s:SKIP: CONFIG_BPF_PRELOAD_OOMD_REACTIVE not enabled\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	if (!ASSERT_OK(find_builtin_oomd_reactive_link(&boot_link_fd,
+						       &boot_map_fd),
+		       "find_builtin_oomd_reactive_link"))
+		return;
+
+	if (setup_hierarchy(descs, ARRAY_SIZE(descs)))
+		goto cleanup;
+
+	if (!ASSERT_OK(memory_holder_start(&descs[5].worker),
+		       "start trigger task"))
+		goto cleanup;
+
+	if (!ASSERT_OK(wait_pid_terminated(descs[5].worker.pid, &status),
+		       "wait builtin oomd target"))
+		goto cleanup;
+	descs[5].worker.pid = -1;
+
+	if (!ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+			 "builtin oomd terminated expected target"))
+		goto cleanup;
+
+	for (i = 0; i < ARRAY_SIZE(descs); i++) {
+		if (descs[i].worker.pid > 0) {
+			pid_t w = waitpid(descs[i].worker.pid, &status,
+					  WNOHANG);
+
+			if (w == descs[i].worker.pid)
+				descs[i].worker.pid = -1;
+			ASSERT_EQ(w, 0, "non-target task survived");
+		}
+	}
+
+	skel = test_oomd_reactive__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load_replacement"))
+		goto cleanup;
+
+	extra_link = bpf_map__attach_struct_ops(skel->maps.oomd_react_ops);
+	if (!ASSERT_OK_PTR(extra_link, "attach_struct_ops_target_fd_0"))
+		goto cleanup;
+	ASSERT_OK(bpf_link_detach(bpf_link__fd(extra_link)),
+		  "detach_extra_link");
+
+	ASSERT_OK(bpf_link_update(boot_link_fd,
+				  bpf_map__fd(skel->maps.oomd_react_ops), NULL),
+		  "update_boot_link");
+	ASSERT_OK(bpf_link_update(boot_link_fd, boot_map_fd, NULL),
+		  "restore_boot_link");
+
+cleanup:
+	bpf_link__destroy(extra_link);
+	if (boot_map_fd >= 0)
+		close(boot_map_fd);
+	if (boot_link_fd >= 0)
+		close(boot_link_fd);
+	test_oomd_reactive__destroy(skel);
+	cleanup_workers(descs, ARRAY_SIZE(descs));
+	cleanup_cgroup_environment();
+}
+
 void serial_test_oomd_reactive(void)
 {
 	if (test__start_subtest("user_oomd_xattrs"))
@@ -718,4 +870,6 @@ void serial_test_oomd_reactive(void)
 		run_user_oomd_pgscan_delta_test(false);
 	if (test__start_subtest("user_oomd_pgscan_stale"))
 		run_user_oomd_pgscan_delta_test(true);
+	if (test__start_subtest("builtin_oomd_reactive"))
+		run_builtin_oomd_reactive_test();
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

