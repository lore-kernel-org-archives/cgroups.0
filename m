Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841194;
	b=2gRu5pwZMKD3Ksnbl7Kqr+mg1PWdXMnH3Gy/BVqL6cD70sT5biEPT34mHPVtvvsSnCwe
	 RWBRQFSGfuT4MxDmI8m03C8qC3lQ4N5omz60/oxjIB2m7a7Fmu8pZHT0vrfZ27gXU3d8/
	 FaD1M+aqywpHIrrmeDfNR4OqlfzQYLwrzzyi3aOurm/9fkqfKuOjI5MJqwj9KpNE0r1P+
	 xQhqdvNJY16RueZL0s3hRJVsKoSgUP1bZcNQe1SCmwiMm6zpd/gbeNGue29X2mVcuh2F+
	 T00fw6nssATJfwrMmlygwgGLFjumNs9yzYPRdTYyJeNrbkyOOmAHJAyqMZMfdSXHDjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=V5unu95jh0Qzf2PkRhrEjUznlMWQ6oiD+dOeZ0BV+oU=;
	b=JX4sltKs8jLSz0FGWIbNGJeUaB29SH9yl29rhzsubzhiqQqW6b3io2Pn7Z/PMIj3RvjF
	 GgfrXI8dvK2H08fe5FHdtnE8liF45Y2vCUcFkkUpeg9noXta4f1G4fPYcwuZ4Zit7AzVS
	 34CAjc7UVdxoz9dnMCob1TpoRBtbQdZrCFylZezp7t11kysGgemRT9eoo3SSQejkAzgRH
	 2TBzNJMItC5DF8BOFQikmpeZPmkLXiLD3u5C8ILJR0AvkpY2gdhigP1hky4oHx1x5RxaE
	 z9e98XiK3yXCnEjt2pw1ZUEdfMFAKjXQRWcRQHGCqxQcZTmnTdgVTmk7ITsw9YWlsVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S6PBKFft;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CB1606A69B
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CB1606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S6PBKFft
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4e937c5bd4fso1070893b6e.2
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 10:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841193; x=1797445993; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V5unu95jh0Qzf2PkRhrEjUznlMWQ6oiD+dOeZ0BV+oU=;
        b=S6PBKFftytjHByPjzTXrRDK0Wa+yl/ZLeMFQa0z/4YyEFMYB3H+wZ41nXNhr/CPCd/
         4A/VPIeI0Ws1++CV72Ul5ZgjkdBEovOayJ4haqZlMEVHwgtunCPJcpcyWye8dnD916Xb
         xE/cj5DvYfxLdXV4f9MBl/GNMZV+VYRS5HnYU1zNqVvcPfmOXrp7Ge9WotEY6ovHJ/EE
         PbAboLcSZi0K2ooZq1wZBGKvEidbzDZB4iw7wociwcVU0HPn88JRxB1A56x9rF9eXUr4
         xkRtpwJeArPFRvbqSjvRBk1r8RVjwQGTa4dWkzBYJ6wdE5fGeSNOC85+vKwmrA5ZfOyG
         MGMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841193; x=1797445993;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5unu95jh0Qzf2PkRhrEjUznlMWQ6oiD+dOeZ0BV+oU=;
        b=QPT7DVXXeumYZo/L8txgqGiWA+u+awWSgeeKSEVO3QxP56+5Rdpk+gk/KzAaClb1Cy
         j6bmvI9KPjy7+Vyd9tZhz7O1N4JT7JdVwCwoUMcgILEyqv6tzY3GvW5fjLqMx/iaFwF6
         2FjBxDJLIxPjMxius2a1Q8VUWvM4C2vSiEFBsUqmQ00mMOuOoAfaDDyY4NHgwqHTVQKl
         hq4h9liWffqYBVa03BobZfpSvBSErnUwe8bmQWAS+Gf34EMM/spj+wmy6r490ic61VkH
         NWh9KtkrGa3tRUiRM7AybMXmrkkZjUinIQKBTNwbL/EqBnOZ9LppSrP906jJwwt6mK+y
         vDiA==
X-Forwarded-Encrypted: i=1; AL+hErE+VmAWkM2MYpqGmpizlxr1ZCJqalqEaAF3FFFjGV5VBKr1/U9j5kqctsee5Qlun3Y+vYblDhmZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEPjUI0N5QQ8MEVAgaDsYybP8JSqZNfnnZew9ACWv48CZWDQyI/
	zuD8+qqOjFSuxgDsKu4YUc7t6rn3r6cO6LOJANrx7dD0NyJO+zjkmeo770RVtDfoLSprXWP9DhS
	y7znlC3gC5Q==
X-Received: from jaqa20.prod.google.com ([2002:a05:6638:194:b0:624:49dc:558f])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:50aa:b0:4d6:90f3:74b4
 with SMTP id 5614622812f47-57f93f63461mr3350033b6e.52.1796841192731; Wed, 09
 Dec 2026 10:33:12 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:30 -0800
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
Message-ID: <20261209183232.2129429-12-bgardon@google.com>
Subject: [PATCH bpf-next v5 11/13] bpf, preload: add bpf_preload_oomd loader
 and bpffs pinning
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

Add CONFIG_BPF_PRELOAD_OOMD (tristate, default n) under BPF_PRELOAD to
load the precompiled systemd-oomd style BPF OOM policy into vmlinux (or
as a module):

- Disabled and unloaded by default (enabled=0), imposing zero boot-time
  BPF verification or map overhead when unused.
- Lazy-loads and attaches to the root cgroup at boot via
  bpf_preload_oomd.enabled=1 or at runtime via
  /sys/module/bpf_preload_oomd/parameters/enabled.
- Registers oomd_policies and oomd_decisions for pinning into bpffs
  once loaded.
- User-loaded bpf_oom_ops policies attached to descendant cgroups or to
  root with BPF_F_PREORDER automatically run ahead of the built-in
  policy.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New patch adding the kernel loader (bpf_preload_oomd) and bpffs map
  pinning for the precompiled BPF OOM policy.
---
 kernel/bpf/inode.c                            |  61 ++++-
 kernel/bpf/preload/Kconfig                    |  13 +
 kernel/bpf/preload/Makefile                   |   4 +
 kernel/bpf/preload/bpf_preload.h              |  16 ++
 .../bpf_preload_reactive_systemd_oomd.c       | 244 ++++++++++++++++++
 5 files changed, 336 insertions(+), 2 deletions(-)
 create mode 100644 kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c

diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
index 42292b699070..84b48a5a812b 100644
--- a/kernel/bpf/inode.c
+++ b/kernel/bpf/inode.c
@@ -493,6 +493,22 @@ static int bpf_iter_link_pin_kernel(struct dentry *parent,
 	return ret;
 }
 
+/* pin map into bpffs */
+static int bpf_map_pin_kernel(struct dentry *parent,
+			      const char *name, struct bpf_map *map)
+{
+	umode_t mode = S_IFREG | S_IRUSR | S_IWUSR;
+	struct dentry *dentry;
+	int ret;
+
+	dentry = simple_start_creating(parent, name);
+	if (IS_ERR(dentry))
+		return PTR_ERR(dentry);
+	ret = bpf_mkmap(dentry, mode, map);
+	simple_done_creating(dentry);
+	return ret;
+}
+
 static int bpf_obj_do_pin(int path_fd, const char __user *pathname, void *raw,
 			  enum bpf_type type)
 {
@@ -1126,6 +1142,25 @@ static int bpf_parse_param(struct fs_context *fc, struct fs_parameter *param)
 struct bpf_preload_ops *bpf_preload_ops;
 EXPORT_SYMBOL_GPL(bpf_preload_ops);
 
+static struct bpf_preload_oomd_ops *bpf_preload_oomd_ops;
+static DEFINE_MUTEX(bpf_preload_lock);
+
+void bpf_preload_oomd_register(struct bpf_preload_oomd_ops *ops)
+{
+	mutex_lock(&bpf_preload_lock);
+	bpf_preload_oomd_ops = ops;
+	mutex_unlock(&bpf_preload_lock);
+}
+EXPORT_SYMBOL_GPL(bpf_preload_oomd_register);
+
+void bpf_preload_oomd_unregister(void)
+{
+	mutex_lock(&bpf_preload_lock);
+	bpf_preload_oomd_ops = NULL;
+	mutex_unlock(&bpf_preload_lock);
+}
+EXPORT_SYMBOL_GPL(bpf_preload_oomd_unregister);
+
 static bool bpf_preload_mod_get(void)
 {
 	/* If bpf_preload.ko wasn't loaded earlier then load it now.
@@ -1154,8 +1189,6 @@ static void bpf_preload_mod_put(void)
 		module_put(bpf_preload_ops->owner);
 }
 
-static DEFINE_MUTEX(bpf_preload_lock);
-
 static int populate_bpffs(struct dentry *parent)
 {
 	struct bpf_preload_info objs[BPF_PRELOAD_LINKS] = {};
@@ -1185,6 +1218,30 @@ static int populate_bpffs(struct dentry *parent)
 out_put:
 	bpf_preload_mod_put();
 out:
+	if (parent->d_sb->s_user_ns == &init_user_ns &&
+	    bpf_preload_oomd_ops) {
+		struct module *owner = bpf_preload_oomd_ops->owner;
+
+		if (try_module_get(owner)) {
+			struct bpf_preload_map_info maps[BPF_PRELOAD_OOMD_MAPS] = {};
+			int oomd_err;
+
+			oomd_err = bpf_preload_oomd_ops->preload(maps);
+			for (i = 0; !oomd_err && i < BPF_PRELOAD_OOMD_MAPS; i++) {
+				if (!maps[i].map)
+					continue;
+				bpf_map_inc_with_uref(maps[i].map);
+				oomd_err = bpf_map_pin_kernel(parent,
+							      maps[i].map_name,
+							      maps[i].map);
+				if (oomd_err)
+					bpf_map_put_with_uref(maps[i].map);
+			}
+			module_put(owner);
+			if (!err)
+				err = oomd_err;
+		}
+	}
 	mutex_unlock(&bpf_preload_lock);
 	return err;
 }
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index aef7b0bc96d6..51dec800a87f 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -18,4 +18,17 @@ config BPF_PRELOAD_UMD
 	help
 	  This builds bpf_preload kernel module with embedded BPF programs for
 	  introspection in bpffs.
+
+config BPF_PRELOAD_OOMD
+	tristate "Built-in systemd-oomd style BPF OOM policy"
+	depends on CGROUP_BPF && MEMCG && BPF_JIT && DEBUG_INFO_BTF
+	default n
+	help
+	  This builds an embedded systemd-oomd style BPF OOM policy (using a
+	  precompiled light skeleton) that can be enabled without clang or
+	  kernel sources via bpf_preload_oomd.enabled=1 or
+	  /sys/module/bpf_preload_oomd/parameters/enabled.
+
+	  Its configuration (oomd_policies) and status (oomd_decisions) maps
+	  are pinned into bpffs when mounted.
 endif
diff --git a/kernel/bpf/preload/Makefile b/kernel/bpf/preload/Makefile
index 20f89cc0a0a6..d46dd89ab6a2 100644
--- a/kernel/bpf/preload/Makefile
+++ b/kernel/bpf/preload/Makefile
@@ -5,3 +5,7 @@ LIBBPF_INCLUDE = $(srctree)/tools/lib
 obj-$(CONFIG_BPF_PRELOAD_UMD) += bpf_preload.o
 CFLAGS_bpf_preload_kern.o += -I$(LIBBPF_INCLUDE)
 bpf_preload-objs += bpf_preload_kern.o
+
+obj-$(CONFIG_BPF_PRELOAD_OOMD) += bpf_preload_oomd.o
+CFLAGS_bpf_preload_reactive_systemd_oomd.o += -I$(LIBBPF_INCLUDE)
+bpf_preload_oomd-objs += bpf_preload_reactive_systemd_oomd.o
diff --git a/kernel/bpf/preload/bpf_preload.h b/kernel/bpf/preload/bpf_preload.h
index f065c91213a0..5b154c8a628a 100644
--- a/kernel/bpf/preload/bpf_preload.h
+++ b/kernel/bpf/preload/bpf_preload.h
@@ -2,6 +2,9 @@
 #ifndef _BPF_PRELOAD_H
 #define _BPF_PRELOAD_H
 
+struct bpf_link;
+struct bpf_map;
+
 struct bpf_preload_info {
 	char link_name[16];
 	struct bpf_link *link;
@@ -13,4 +16,17 @@ struct bpf_preload_ops {
 };
 extern struct bpf_preload_ops *bpf_preload_ops;
 #define BPF_PRELOAD_LINKS 2
+
+struct bpf_preload_map_info {
+	char map_name[32];
+	struct bpf_map *map;
+};
+
+struct bpf_preload_oomd_ops {
+	int (*preload)(struct bpf_preload_map_info *);
+	struct module *owner;
+};
+void bpf_preload_oomd_register(struct bpf_preload_oomd_ops *ops);
+void bpf_preload_oomd_unregister(void);
+#define BPF_PRELOAD_OOMD_MAPS 2
 #endif
diff --git a/kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c b/kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
new file mode 100644
index 000000000000..ba31e8ce4cab
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
@@ -0,0 +1,244 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/bpf.h>
+#include <linux/bpf-cgroup.h>
+#include <linux/cgroup.h>
+#include <linux/fdtable.h>
+#include <linux/init.h>
+#include <linux/module.h>
+#include <linux/moduleparam.h>
+#include <linux/mutex.h>
+#include "bpf_preload.h"
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oom/reactive-systemd-oomd/oomd.lskel-little-endian.h"
+#else
+#include "oom/reactive-systemd-oomd/oomd.lskel-big-endian.h"
+#endif
+
+static DEFINE_MUTEX(oomd_lock);
+static bool enabled;
+static bool init_done;
+static bool exiting;
+static bool maps_registered;
+static struct bpf_map *oomd_ops_map;
+static struct bpf_map *oomd_policies_map;
+static struct bpf_map *oomd_decisions_map;
+static struct bpf_link *oomd_link;
+
+static int oomd_preload_maps(struct bpf_preload_map_info *maps)
+{
+	strscpy(maps[0].map_name, "oomd_policies", sizeof(maps[0].map_name));
+	maps[0].map = oomd_policies_map;
+	strscpy(maps[1].map_name, "oomd_decisions", sizeof(maps[1].map_name));
+	maps[1].map = oomd_decisions_map;
+	return 0;
+}
+
+static struct bpf_preload_oomd_ops oomd_preload_ops = {
+	.preload = oomd_preload_maps,
+	.owner = THIS_MODULE,
+};
+
+static int oomd_attach_locked(void)
+{
+	struct bpf_link *link;
+
+	if (oomd_link)
+		return 0;
+
+	link = cgroup_bpf_struct_ops_attach_cgroup(oomd_ops_map,
+						   &cgrp_dfl_root.cgrp, 0);
+	if (IS_ERR(link))
+		return PTR_ERR(link);
+
+	oomd_link = link;
+	return 0;
+}
+
+static void oomd_detach_locked(void)
+{
+	if (!oomd_link)
+		return;
+
+	bpf_link_put(oomd_link);
+	oomd_link = NULL;
+}
+
+static void close_and_clear_fd(int *fd)
+{
+	if (*fd >= 0) {
+		close_fd(*fd);
+		*fd = 0;
+	}
+}
+
+static void free_maps(void)
+{
+	if (oomd_ops_map) {
+		bpf_map_put(oomd_ops_map);
+		oomd_ops_map = NULL;
+	}
+	if (oomd_policies_map) {
+		bpf_map_put(oomd_policies_map);
+		oomd_policies_map = NULL;
+	}
+	if (oomd_decisions_map) {
+		bpf_map_put(oomd_decisions_map);
+		oomd_decisions_map = NULL;
+	}
+}
+
+static int load_oomd_skel(void)
+{
+	struct oomd_bpf *skel;
+	struct bpf_map *map;
+	int err;
+
+	skel = oomd_bpf__open_and_load();
+	if (!skel)
+		return -EINVAL;
+
+	map = bpf_map_get(skel->maps.bpf_oomd_ops.map_fd);
+	if (IS_ERR(map)) {
+		err = PTR_ERR(map);
+		goto out_close;
+	}
+	oomd_ops_map = map;
+
+	map = bpf_map_get(skel->maps.oomd_policies.map_fd);
+	if (IS_ERR(map)) {
+		err = PTR_ERR(map);
+		goto out_close;
+	}
+	oomd_policies_map = map;
+
+	map = bpf_map_get(skel->maps.oomd_decisions.map_fd);
+	if (IS_ERR(map)) {
+		err = PTR_ERR(map);
+		goto out_close;
+	}
+	oomd_decisions_map = map;
+	err = 0;
+
+out_close:
+	/*
+	 * Close all temporary fds including fd 0 so the caller (init or
+	 * userspace) does not keep BPF fds open.
+	 */
+	close_and_clear_fd(&skel->progs.oomd_out_of_memory.prog_fd);
+	close_and_clear_fd(&skel->maps.oomd_policies.map_fd);
+	close_and_clear_fd(&skel->maps.oomd_decisions.map_fd);
+	close_and_clear_fd(&skel->maps.oomd_pgscan_state.map_fd);
+	close_and_clear_fd(&skel->maps.rodata_str1_1.map_fd);
+	close_and_clear_fd(&skel->maps.bpf_oomd_ops.map_fd);
+	oomd_bpf__destroy(skel);
+
+	if (err)
+		free_maps();
+	return err;
+}
+
+static int oomd_enable_locked(void)
+{
+	bool just_loaded = false;
+	int err;
+
+	if (!oomd_ops_map) {
+		err = load_oomd_skel();
+		if (err) {
+			pr_warn("failed to load built-in BPF OOM policy: %d\n", err);
+			return err;
+		}
+		just_loaded = true;
+	}
+
+	err = oomd_attach_locked();
+	if (err) {
+		pr_warn("failed to attach built-in BPF OOM policy: %d\n", err);
+		if (just_loaded)
+			free_maps();
+		return err;
+	}
+
+	if (!maps_registered) {
+		bpf_preload_oomd_register(&oomd_preload_ops);
+		maps_registered = true;
+	}
+
+	return 0;
+}
+
+static int oomd_enabled_set(const char *val, const struct kernel_param *kp)
+{
+	bool new_val;
+	int err = 0;
+
+	err = kstrtobool(val, &new_val);
+	if (err)
+		return err;
+
+	mutex_lock(&oomd_lock);
+	if (exiting) {
+		mutex_unlock(&oomd_lock);
+		return -ENODEV;
+	}
+	if (!init_done) {
+		/* Early boot parameter before late_initcall_sync() */
+		enabled = new_val;
+		mutex_unlock(&oomd_lock);
+		return 0;
+	}
+
+	if (new_val)
+		err = oomd_enable_locked();
+	else
+		oomd_detach_locked();
+
+	if (!err)
+		enabled = new_val;
+	mutex_unlock(&oomd_lock);
+	return err;
+}
+
+static const struct kernel_param_ops oomd_enabled_param_ops = {
+	.set = oomd_enabled_set,
+	.get = param_get_bool,
+};
+
+module_param_cb(enabled, &oomd_enabled_param_ops, &enabled, 0644);
+MODULE_PARM_DESC(enabled, "Load and attach built-in systemd-oomd style BPF OOM policy to root cgroup (default: 0)");
+
+static int __init bpf_preload_oomd_init(void)
+{
+	int err = 0;
+
+	mutex_lock(&oomd_lock);
+	if (enabled) {
+		err = oomd_enable_locked();
+		if (err)
+			enabled = false;
+	}
+	if (!err)
+		init_done = true;
+	mutex_unlock(&oomd_lock);
+	return err;
+}
+
+static void __exit bpf_preload_oomd_fini(void)
+{
+	mutex_lock(&oomd_lock);
+	exiting = true;
+	if (maps_registered) {
+		bpf_preload_oomd_unregister();
+		maps_registered = false;
+	}
+	oomd_detach_locked();
+	free_maps();
+	mutex_unlock(&oomd_lock);
+}
+
+late_initcall_sync(bpf_preload_oomd_init);
+module_exit(bpf_preload_oomd_fini);
+MODULE_IMPORT_NS("BPF_INTERNAL");
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Built-in systemd-oomd style BPF OOM policy");
-- 
2.56.1.987.g2ec0ab4260-goog

