Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550385;
	b=HjfxU03KaRc680E1XsVKBMmmF/eXQvnKssMxfkgMeO/408KqZef4KMXWTsnilVb/547Z
	 5oq3AYxagVHxsyS+17BmQpWP039XfdajvqdiJ/an72tNED9O1wtGtXMCnZgDj+cnfwKcN
	 iwf2vWrSwfIvrxqZMMJmWYtnFOtKPMLFgAAI54nzR68WLQzWhogdnOyJTRRxEjKqJzHkA
	 sn2J8cYDDZZLUu3XWBlO1pce4ht7GIXVsDIcv0Ajfx8rc0xkSwchtPQNdTOsWsB57P5ws
	 Z2R9Yj7uK4dc37db8kBcbu70sIRi1h4BPNZraZ+vZlLtQ71FIR5lDdgwl6Aqs3ILdAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VAjLROGtBVkAV3IwCfy5cG+Rldr7Sj5qP0W9Z/QusTs=;
	b=hO+uCNi1CHgZ8+lKJadfKWFH8y3cf1n208gLB+YbldBnqZ9tRetOBko5m4T6t9LQzMIf
	 3ywYpOQu9hHyMSheQ+4mnDPf3CvNzf+u+8uJCkb09g7IEO+R6qRpPjjeviUvxmGjni9K7
	 Sgu9u70gpCvv8JpiR3+yAD/D1o6ByuerbbLR/gz5SIeguTS4uINqRFtE5jBnDEITZt4dW
	 7u6Qi5qoNsUIJboV1UTOliYimkApRiWi386vFJg94/xa86FYG5MV6NKl4R7rOn4pC7WOE
	 9yQAsOWHP4aBqucwhFQUOz+BJNbP34ScgAh1GTNrZtrzcKFWAeNVGCdRJfsgQhcJwVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DIavI1uy;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023CF606D1BB
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 023CF606D1BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DIavI1uy
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4e778acdbc6so1905677b6e.3
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550383; x=1798155183; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VAjLROGtBVkAV3IwCfy5cG+Rldr7Sj5qP0W9Z/QusTs=;
        b=DIavI1uyxK6xEOJn2CtWmBfnu69T9cmkm5SoeNlpXIKjae0FsRQ2s5YbQmHsmVGx1n
         EIsbDq8qsyrD/2p4YPQkIgSBumxG6nrVWdWxDxLcEyeFEpBZNEqXMGLvHN7fCgzGhGti
         4tW5rYqUdW4QSyTTJZAckTldn1DjC3m3DNWaMiLyMCozoQU1EjgqVHc5aKN/oaGiEaT2
         LdSLLAHo7eKDLnN9E9Qg+RvLn42P1KJjFoAa5gUmI5eJSkAi77yZZA59sT34ZuH8o4bK
         7YbMJgrA+T/jCXmIgprqwj96XxrJ9bUq+OSx6fkCTPFJQNfUiRFDHC3aFh68JdFeYXq3
         J6Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550383; x=1798155183;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VAjLROGtBVkAV3IwCfy5cG+Rldr7Sj5qP0W9Z/QusTs=;
        b=NqZcis2Fsi3cN1LvKk07Fl/6DZlLsW+Zq0H0rWcz3o9fGs+EP4QbAqWerNmk2Un+A8
         xYddqptG2PbXCNHAb0mFmSKlxhk44KrEtB70RQ8/w/+v2b6zBe+ICkFcouQ9FG4CvoRr
         YoIDiudDGaeSiHszaFfN6L/Zmqup50RuI3Nn8ne6DXxR4IgMq0/QXbKmbskCYMd49EuH
         ipQ96j4aQFYddwUFiQx2F+o3Ml07/3lsgiKk2c+9MP2ZmMc0ebvtFhZj+zdoP/p4yRAj
         iN/MLRBxVHcvf32U1N1pWtFzGF+i3GF60GPwwBGdWVkTL5r+/Kyo6pnVROHxzuYuU2fp
         mERg==
X-Forwarded-Encrypted: i=1; AL+hErEE5+Mi3SOt0hEsGjyEs1Nxw3z3JmPYBsU1ZSuyRtz1tLn7LV/L+6UvGE72UTiS5djwn8apJPUb@vger.kernel.org
X-Gm-Message-State: AB4q+uFvaRDa9LBzoBpSAFrZW8eBJG1skNBHKG67CgmWPn9ScV07eTu2
	0i/6uaR23VLsa3LGUECEl3p++KR7Qn8rdFWI87ozOjjR8qM+jBQkkP8Yd9oGknhI0/wWbQjwf5q
	64jWAV+AvLQ==
X-Received: from ilnt13.prod.google.com ([2002:a92:dc0d:0:b0:53c:2374:b4f7])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f11:b0:549:572c:fd42
 with SMTP id 5614622812f47-583c05cc6damr398220b6e.47.1797550382782; Thu, 17
 Dec 2026 15:33:02 -0800 (PST)
Date: Thu, 17 Dec 2026 15:32:02 -0800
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
Message-ID: <ee9bd9c7dce7aee91e314e7f44480b6f3088fe13.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 33/36] bpf, preload, oomd: support runtime disable
 via enabled parameter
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

Make the enabled module parameter writable (0644) on
bpf_preload_oomd_reactive, bpf_preload_oomd_threshold, and
bpf_preload_oomd_psi via a shared kernel_param_ops callback in
oomd_preload.h.

Writing 0 (with CAP_SYS_ADMIN) cleanly tears down the boot-loaded
policy at runtime:
- unregisters its bpffs map preload provider so new bpffs mounts stop
  pinning its maps;
- detaches and puts the kernel bpf_link reference (reactive and PSI),
  freeing the link_idr entry instead of leaving a zombie link;
- invokes the policy's stop syscall program (reactive and threshold)
  and drops the timer/wq map uref so periodic bpf_timer and bpf_wq
  callbacks are cancelled and freed;
- releases all remaining kernel map references.

Writing 1 after boot returns -EOPNOTSUPP (re-enabling via
kern_sys_bpf() from userspace sysfs write would install temporary fds
into the caller's fd table). Boot-time kernel command-line arguments
(bpf_preload_oomd_*.enabled=0) continue to work identically.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch supporting clean runtime disable and teardown of built-in
  BPF OOMd policies via /sys/module/bpf_preload_oomd_*/parameters/enabled.
---
 kernel/bpf/preload/bpf_preload_oomd_psi.c     | 39 ++++++----
 .../bpf/preload/bpf_preload_oomd_reactive.c   | 65 +++++++++++-----
 .../bpf/preload/bpf_preload_oomd_threshold.c  | 52 +++++++++----
 kernel/bpf/preload/oomd_preload.h             | 76 +++++++++++++++++++
 4 files changed, 184 insertions(+), 48 deletions(-)

diff --git a/kernel/bpf/preload/bpf_preload_oomd_psi.c b/kernel/bpf/preload/bpf_preload_oomd_psi.c
index f7878877c7a8..0d8c26386115 100644
--- a/kernel/bpf/preload/bpf_preload_oomd_psi.c
+++ b/kernel/bpf/preload/bpf_preload_oomd_psi.c
@@ -12,15 +12,13 @@
 #include "oomd/oomd_psi.lskel-big-endian.h"
 #endif
 
-static bool enabled = true;
-module_param(enabled, bool, 0444);
-MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd proactive PSI trigger at boot (default: 1)");
-
+static struct bpf_link *tp_link;
 static struct bpf_map *threshold_map;
 static struct bpf_map *monitored_cgid_map;
 static struct bpf_map *cooldown_map;
 static struct bpf_map *stats_map;
 static struct bpf_map *wq_map;
+static bool maps_registered;
 
 static int psi_preload_maps(struct bpf_preload_map_info *maps)
 {
@@ -41,24 +39,35 @@ static struct bpf_preload_map_ops psi_preload_ops = {
 	.num_maps = 4,
 };
 
-static void free_maps(void)
+static void psi_teardown(void)
 {
+	if (maps_registered) {
+		bpf_preload_maps_unregister(&psi_preload_ops);
+		maps_registered = false;
+	}
+	oomd_preload_detach_and_put_link(&tp_link);
+	oomd_preload_put_map_uref(&wq_map);
 	oomd_preload_put_map(&threshold_map);
 	oomd_preload_put_map(&monitored_cgid_map);
 	oomd_preload_put_map(&cooldown_map);
 	oomd_preload_put_map(&stats_map);
-	oomd_preload_put_map_uref(&wq_map);
 }
 
+DEFINE_OOMD_PRELOAD_STATE(psi_state, psi_teardown);
+module_param_cb(enabled, &oomd_preload_enabled_ops, &psi_state, 0644);
+MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd proactive PSI trigger at boot (default: 1; write 0 to disable and detach)");
+
 static int __init bpf_preload_oomd_psi_init(void)
 {
-	struct oomd_psi_bpf *skel;
-	struct bpf_link *tp_link = NULL;
+	struct oomd_psi_bpf *skel = NULL;
 	int tp_fd = -1;
-	int err;
+	int err = 0;
 
-	if (!enabled || mem_cgroup_disabled()) {
-		enabled = false;
+	mutex_lock(&psi_state.lock);
+	if (!psi_state.enabled || mem_cgroup_disabled()) {
+		psi_state.enabled = false;
+		psi_state.initialized = true;
+		mutex_unlock(&psi_state.lock);
 		return 0;
 	}
 
@@ -89,7 +98,7 @@ static int __init bpf_preload_oomd_psi_init(void)
 
 	/*
 	 * Keep usercnt >= 1 on wq_map so bpf_wq callbacks can be initialized
-	 * and scheduled after the skeleton fds are closed.
+	 * and scheduled until runtime disable.
 	 */
 	wq_map = bpf_map_get_with_uref(skel->maps.wq_map.map_fd);
 	if (IS_ERR(wq_map)) {
@@ -112,6 +121,7 @@ static int __init bpf_preload_oomd_psi_init(void)
 	}
 
 	bpf_preload_maps_register(&psi_preload_ops);
+	maps_registered = true;
 
 out_close:
 	/*
@@ -128,10 +138,11 @@ static int __init bpf_preload_oomd_psi_init(void)
 out:
 	oomd_psi_bpf__destroy(skel);
 	if (err) {
-		oomd_preload_detach_and_put_link(&tp_link);
-		free_maps();
+		psi_teardown();
 		pr_warn("failed to attach PSI OOM trigger: %d\n", err);
 	}
+	psi_state.initialized = true;
+	mutex_unlock(&psi_state.lock);
 	return err;
 }
 late_initcall_sync(bpf_preload_oomd_psi_init);
diff --git a/kernel/bpf/preload/bpf_preload_oomd_reactive.c b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
index 847f20fdbf23..6cbeceb2e698 100644
--- a/kernel/bpf/preload/bpf_preload_oomd_reactive.c
+++ b/kernel/bpf/preload/bpf_preload_oomd_reactive.c
@@ -12,13 +12,12 @@
 #include "oomd/oomd_reactive.lskel-big-endian.h"
 #endif
 
-static bool enabled = true;
-module_param(enabled, bool, 0444);
-MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd reactive policy at boot (default: 1)");
-
+static struct bpf_link *policy_link;
+static struct bpf_prog *stop_prog;
 static struct bpf_map *proactive_min_priority_map;
 static struct bpf_map *decisions_map;
 static struct bpf_map *pgscan_timer_map;
+static bool maps_registered;
 
 static int reactive_preload_maps(struct bpf_preload_map_info *maps)
 {
@@ -37,22 +36,38 @@ static struct bpf_preload_map_ops reactive_preload_ops = {
 	.num_maps = 2,
 };
 
-static void free_maps(void)
+static void reactive_teardown(void)
 {
+	if (maps_registered) {
+		bpf_preload_maps_unregister(&reactive_preload_ops);
+		maps_registered = false;
+	}
+	oomd_preload_detach_and_put_link(&policy_link);
+	if (stop_prog) {
+		oomd_preload_run_syscall_prog(stop_prog);
+		bpf_prog_put(stop_prog);
+		stop_prog = NULL;
+	}
 	oomd_preload_put_map(&proactive_min_priority_map);
 	oomd_preload_put_map(&decisions_map);
 	oomd_preload_put_map_uref(&pgscan_timer_map);
 }
 
+DEFINE_OOMD_PRELOAD_STATE(reactive_state, reactive_teardown);
+module_param_cb(enabled, &oomd_preload_enabled_ops, &reactive_state, 0644);
+MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd reactive policy at boot (default: 1; write 0 to disable and detach)");
+
 static int __init bpf_preload_oomd_reactive_init(void)
 {
-	struct oomd_reactive_bpf *skel;
+	struct oomd_reactive_bpf *skel = NULL;
 	struct bpf_prog *start_prog;
-	struct bpf_link *link = NULL;
-	int err;
+	int err = 0;
 
-	if (!enabled || mem_cgroup_disabled()) {
-		enabled = false;
+	mutex_lock(&reactive_state.lock);
+	if (!reactive_state.enabled || mem_cgroup_disabled()) {
+		reactive_state.enabled = false;
+		reactive_state.initialized = true;
+		mutex_unlock(&reactive_state.lock);
 		return 0;
 	}
 
@@ -77,7 +92,7 @@ static int __init bpf_preload_oomd_reactive_init(void)
 
 	/*
 	 * Keep usercnt >= 1 on pgscan_timer so the periodic pgscan sampler's
-	 * bpf_timer and bpf_wq stay active after the skeleton fds are closed.
+	 * bpf_timer and bpf_wq stay active until runtime disable.
 	 */
 	pgscan_timer_map = bpf_map_get_with_uref(skel->maps.pgscan_timer.map_fd);
 	if (IS_ERR(pgscan_timer_map)) {
@@ -92,15 +107,23 @@ static int __init bpf_preload_oomd_reactive_init(void)
 		goto out_close;
 
 	/*
-	 * This reference keeps the policy attached. The link has an ID so
-	 * userspace can inspect it via bpftool link, detach it via
-	 * BPF_LINK_DETACH, or replace it via BPF_LINK_UPDATE.
+	 * This reference keeps the policy attached until runtime disable. The
+	 * link has an ID so userspace can also inspect it via bpftool link or
+	 * replace it via BPF_LINK_UPDATE.
 	 */
-	link = bpf_link_get_from_fd(skel->links.oomd_react_ops_fd);
+	policy_link = bpf_link_get_from_fd(skel->links.oomd_react_ops_fd);
 	oomd_preload_close_and_clear_fd(&skel->links.oomd_react_ops_fd);
-	if (IS_ERR(link)) {
-		err = PTR_ERR(link);
-		link = NULL;
+	if (IS_ERR(policy_link)) {
+		err = PTR_ERR(policy_link);
+		policy_link = NULL;
+		goto out_close;
+	}
+
+	stop_prog = bpf_prog_get_type(skel->progs.stop.prog_fd,
+				      BPF_PROG_TYPE_SYSCALL);
+	if (IS_ERR(stop_prog)) {
+		err = PTR_ERR(stop_prog);
+		stop_prog = NULL;
 		goto out_close;
 	}
 
@@ -116,6 +139,7 @@ static int __init bpf_preload_oomd_reactive_init(void)
 		goto out_close;
 
 	bpf_preload_maps_register(&reactive_preload_ops);
+	maps_registered = true;
 
 out_close:
 	/*
@@ -136,10 +160,11 @@ static int __init bpf_preload_oomd_reactive_init(void)
 out:
 	oomd_reactive_bpf__destroy(skel);
 	if (err) {
-		oomd_preload_detach_and_put_link(&link);
-		free_maps();
+		reactive_teardown();
 		pr_warn("failed to attach the reactive OOM policy: %d\n", err);
 	}
+	reactive_state.initialized = true;
+	mutex_unlock(&reactive_state.lock);
 	return err;
 }
 late_initcall_sync(bpf_preload_oomd_reactive_init);
diff --git a/kernel/bpf/preload/bpf_preload_oomd_threshold.c b/kernel/bpf/preload/bpf_preload_oomd_threshold.c
index 1719e6380b7e..192138bde728 100644
--- a/kernel/bpf/preload/bpf_preload_oomd_threshold.c
+++ b/kernel/bpf/preload/bpf_preload_oomd_threshold.c
@@ -12,13 +12,11 @@
 #include "oomd/oomd_threshold.lskel-big-endian.h"
 #endif
 
-static bool enabled = true;
-module_param(enabled, bool, 0444);
-MODULE_PARM_DESC(enabled, "Start built-in BPF OOMd free memory threshold trigger at boot (default: 1)");
-
+static struct bpf_prog *stop_prog;
 static struct bpf_map *config_map;
 static struct bpf_map *stats_map;
 static struct bpf_map *reclaim_timer_map;
+static bool maps_registered;
 
 static int threshold_preload_maps(struct bpf_preload_map_info *maps)
 {
@@ -37,21 +35,37 @@ static struct bpf_preload_map_ops threshold_preload_ops = {
 	.num_maps = 2,
 };
 
-static void free_maps(void)
+static void threshold_teardown(void)
 {
+	if (maps_registered) {
+		bpf_preload_maps_unregister(&threshold_preload_ops);
+		maps_registered = false;
+	}
+	if (stop_prog) {
+		oomd_preload_run_syscall_prog(stop_prog);
+		bpf_prog_put(stop_prog);
+		stop_prog = NULL;
+	}
+	oomd_preload_put_map_uref(&reclaim_timer_map);
 	oomd_preload_put_map(&config_map);
 	oomd_preload_put_map(&stats_map);
-	oomd_preload_put_map_uref(&reclaim_timer_map);
 }
 
+DEFINE_OOMD_PRELOAD_STATE(threshold_state, threshold_teardown);
+module_param_cb(enabled, &oomd_preload_enabled_ops, &threshold_state, 0644);
+MODULE_PARM_DESC(enabled, "Start built-in BPF OOMd free memory threshold trigger at boot (default: 1; write 0 to stop and release)");
+
 static int __init bpf_preload_oomd_threshold_init(void)
 {
-	struct oomd_threshold_bpf *skel;
-	struct bpf_prog *start_prog = NULL;
-	int err;
+	struct oomd_threshold_bpf *skel = NULL;
+	struct bpf_prog *start_prog;
+	int err = 0;
 
-	if (!enabled || mem_cgroup_disabled()) {
-		enabled = false;
+	mutex_lock(&threshold_state.lock);
+	if (!threshold_state.enabled || mem_cgroup_disabled()) {
+		threshold_state.enabled = false;
+		threshold_state.initialized = true;
+		mutex_unlock(&threshold_state.lock);
 		return 0;
 	}
 
@@ -73,7 +87,7 @@ static int __init bpf_preload_oomd_threshold_init(void)
 
 	/*
 	 * Keep usercnt >= 1 on reclaim_timer so bpf_timer and bpf_wq stay
-	 * active after the skeleton fds are closed.
+	 * active until runtime disable.
 	 */
 	reclaim_timer_map = bpf_map_get_with_uref(skel->maps.reclaim_timer.map_fd);
 	if (IS_ERR(reclaim_timer_map)) {
@@ -82,11 +96,18 @@ static int __init bpf_preload_oomd_threshold_init(void)
 		goto out_close;
 	}
 
+	stop_prog = bpf_prog_get_type(skel->progs.stop.prog_fd,
+				      BPF_PROG_TYPE_SYSCALL);
+	if (IS_ERR(stop_prog)) {
+		err = PTR_ERR(stop_prog);
+		stop_prog = NULL;
+		goto out_close;
+	}
+
 	start_prog = bpf_prog_get_type(skel->progs.start.prog_fd,
 				       BPF_PROG_TYPE_SYSCALL);
 	if (IS_ERR(start_prog)) {
 		err = PTR_ERR(start_prog);
-		start_prog = NULL;
 		goto out_close;
 	}
 	err = oomd_preload_run_syscall_prog(start_prog);
@@ -95,6 +116,7 @@ static int __init bpf_preload_oomd_threshold_init(void)
 		goto out_close;
 
 	bpf_preload_maps_register(&threshold_preload_ops);
+	maps_registered = true;
 
 out_close:
 	/*
@@ -110,9 +132,11 @@ static int __init bpf_preload_oomd_threshold_init(void)
 out:
 	oomd_threshold_bpf__destroy(skel);
 	if (err) {
-		free_maps();
+		threshold_teardown();
 		pr_warn("failed to start threshold OOM trigger: %d\n", err);
 	}
+	threshold_state.initialized = true;
+	mutex_unlock(&threshold_state.lock);
 	return err;
 }
 late_initcall_sync(bpf_preload_oomd_threshold_init);
diff --git a/kernel/bpf/preload/oomd_preload.h b/kernel/bpf/preload/oomd_preload.h
index 0da8f3c22a3d..2a07eaaeec2b 100644
--- a/kernel/bpf/preload/oomd_preload.h
+++ b/kernel/bpf/preload/oomd_preload.h
@@ -3,9 +3,85 @@
 #define _BPF_PRELOAD_OOMD_PRELOAD_H
 
 #include <linux/bpf.h>
+#include <linux/capability.h>
 #include <linux/fdtable.h>
 #include <linux/filter.h>
+#include <linux/moduleparam.h>
+#include <linux/mutex.h>
 #include <linux/rcupdate_trace.h>
+#include <linux/sysfs.h>
+
+struct oomd_preload_state {
+	struct mutex lock;
+	void (*teardown)(void);
+	bool enabled;
+	bool initialized;
+};
+
+#define DEFINE_OOMD_PRELOAD_STATE(name, teardown_fn)	\
+	static struct oomd_preload_state name = {	\
+		.lock = __MUTEX_INITIALIZER(name.lock),	\
+		.teardown = (teardown_fn),		\
+		.enabled = true,			\
+	}
+
+static inline int oomd_preload_param_set_enabled(const char *val,
+						 const struct kernel_param *kp)
+{
+	struct oomd_preload_state *st = kp->arg;
+	bool new_val;
+	int err;
+
+	if (!val) {
+		new_val = true;
+	} else {
+		err = kstrtobool(val, &new_val);
+		if (err)
+			return err;
+	}
+
+	mutex_lock(&st->lock);
+	if (!st->initialized) {
+		st->enabled = new_val;
+		mutex_unlock(&st->lock);
+		return 0;
+	}
+	if (!capable(CAP_SYS_ADMIN)) {
+		mutex_unlock(&st->lock);
+		return -EPERM;
+	}
+	if (new_val == st->enabled) {
+		mutex_unlock(&st->lock);
+		return 0;
+	}
+	if (new_val) {
+		mutex_unlock(&st->lock);
+		return -EOPNOTSUPP;
+	}
+
+	st->teardown();
+	st->enabled = false;
+	mutex_unlock(&st->lock);
+	return 0;
+}
+
+static inline int oomd_preload_param_get_enabled(char *buffer,
+						 const struct kernel_param *kp)
+{
+	struct oomd_preload_state *st = kp->arg;
+	bool val;
+
+	mutex_lock(&st->lock);
+	val = st->enabled;
+	mutex_unlock(&st->lock);
+	return sysfs_emit(buffer, "%c\n", val ? 'Y' : 'N');
+}
+
+static const struct kernel_param_ops oomd_preload_enabled_ops = {
+	.flags = KERNEL_PARAM_OPS_FL_NOARG,
+	.set = oomd_preload_param_set_enabled,
+	.get = oomd_preload_param_get_enabled,
+};
 
 static inline int oomd_preload_run_syscall_prog(struct bpf_prog *prog)
 {
-- 
2.98.0.rc1.299.g237ac43ce3-goog

