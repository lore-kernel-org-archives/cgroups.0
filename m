Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550343;
	b=AgfLls9d5xJlWJHtWD0+UxythUNgepFvHUkIz/qMnvkh0dWiKqVChPMcCMZhMioh5lq4
	 XW7zFOJLVz//HXhtLCA54ufOcNL3eXnVeYTNSevTkINxsTi+pbmvdlu2EvOZWzZ2JZWpu
	 8o8QX/L+rNjteHMMsYOrHxDSZyfeyBHemmt0UV0V/RHggPfEOAsEz0YD6US3nabdsDal1
	 vvtBH3sQpCrXBCrJEOMdErTHQGNCY9UQNkNQIFDy2pzzby4/qngDxs215C+xeDE8qliT9
	 WBAz24D42gqAgvV+yvT2U831Rw19qWRAVh2AEtJFVFdoRhIDXWrJemxf2o/MqDY2YzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wHfNvj1Jk0u2330pVZoIboERfqXoRnscg7qjndnh0pg=;
	b=y/YC/7xnE4rhZZ+mHVrrjqhuWFMABBTAfXu94SQ5iwzkMiHMcsG9i29O9XwTgm0kz900
	 O0Hu1mMLc/sHlc1PsNYidG+PrMGLo+yUBkeRXu/06fI2qV8IyAgtm13yx1c0X4A6QgMcH
	 HcuYiekH4gXaX+O3mhafwUMJh625ASwpqJni6KbjXnqOBgjvLGkeleMw1KS7cZiQyGo5T
	 SJvYFMm1Uewn8bN5xMwaa/kd7YI6m72n2EeNyfie5qcBFHygRky37FduXZTKVPITOIN4J
	 I5OFcCivZSRdTo2akICLb3U74q3Pm3Gm8xb0PxsN79dE/X+VbZIOtqq+JvCwrKWGQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oX27V41I;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D00606A329
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D00606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oX27V41I
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8632a144987so1193469a34.2
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550341; x=1798155141; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHfNvj1Jk0u2330pVZoIboERfqXoRnscg7qjndnh0pg=;
        b=oX27V41IkzwDONE884jFrr3o+pFJNSVI88QVEON58hmcO/FuTV+/lG6n3QUUBkcK6O
         XZTkXpBJ2AKt+jFOO7nYcaurQqv0Oa9PAt/y9m9/s176SWhiVHroTdTLeSCdFgVsq171
         mhR5tjBFNI7xOjbYJCHJqA6KoH+2aE8ovxi0ebOqBSCNefu7J0lPXAxEqj7BmEl6doQ3
         iq00o0i+UC3Asv53PPez2cTQrSkKU5XNwUYWMI5Url5P2qc1ybv7RVnIgkXqIgqwQzrW
         qpN0eqs5gxD0Mywuc6dgeY+YnCEExJ79yKnABKY4VWTEM41Y/y6oj03KBDKkqeFKvDBj
         H3gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550341; x=1798155141;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHfNvj1Jk0u2330pVZoIboERfqXoRnscg7qjndnh0pg=;
        b=gbuoTK8GdBkXOPMn8M9K09ZuJc5DuCLGxLXU8uhY+VaRHtyOhK+m+T8OGtC7vkHyg/
         MAaAZvh9wRdQtchpfrvMvByec9tWxhiUrWZ6MV7x8/NZeRcI1vUNvKebObufv0SzUdot
         xIVGUJQOFXxvjy3sBTvpsHbbYRkE3Rw4DdVcYg4TwgqGyfia1bmAWgzZIJCKot6vIjjt
         LrP5EQBLEmxAnZxIR2ELL0nAcJA4qBTmCZhtqcJqLAx2yeGSngg/ACXRWy95zg8vDWxv
         K6piqb/LwzVJCUDaxWF1++qN4AtixYLHmuPfYD/75gWkjJs7Rj7/t5HbHQXsasJjm8oW
         H91Q==
X-Forwarded-Encrypted: i=1; AL+hErHVelP3bemb+LIpGvFS6zcgsRX8/t0AujMih6iyrpRpKCK06zsew3d5WqimGI/afU1jyKPSXxYo@vger.kernel.org
X-Gm-Message-State: AB4q+uETVI7iHDncrnJPDiGoUQVupx0Iwq5yiGXN4r586vimGbep3CJ8
	M2hvKaKsuF9nx9gqPEs07Gm5GeTfq1nMlpeI/I9uZjHEpsD5BAjhGHOp9ShSwzJryOYjGONWYkF
	8Oev3cD23fg==
X-Received: from ilef9-n2.prod.google.com ([2002:a05:6e02:6189:20b0:54e:aa51:59c4])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c3f2:b0:4fb:bfc2:1a64
 with SMTP id 5614622812f47-58272ba2998mr2528597b6e.31.1797550340987; Thu, 17
 Dec 2026 15:32:20 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:29 -0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <cover.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 00/36] mm: BPF OOM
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

This series adds support for reactive and proactive OOM handling with
BPF, along with three precompiled policies inspired by systemd-oomd.
The policies can load automatically at boot.

Note: Following the v5 discussion, v6 brings the reactive and proactive
pieces back into a single series. It's organized as follows:
 - Cleanups and small groundwork
 - Reactive hooks, kfuncs and policy
 - Proactive bpf_out_of_memory()
 - Free memory threshold trigger
 - PSI tracepoint integration and PSI trigger
 - Runtime disable support
 - bpf_mem_cgroup_raise_max()
 - Documentation

Rather than duplicating candidate selection across policies, the
proactive triggers now simply invoke bpf_out_of_memory() and delegate
selection and termination to the attached bpf_oom_ops policy.
The reactive policy observes that the OOM was BPF-declared and modifies
its behavior (slightly) in response.

Motivation
----------

OOM handling must strike a balance between reliability, so as not to get
stuck, and flexibility, so it handles specific workloads well.

The in-kernel OOM killer does not make good enough decisions to be
relied on when hosts are intentionally overcommitted. Shakeel put it
well in his reply to the v4 cover letter:

  "The current kernel OOM killer is conservative by design. It acts only
  when reclaim fails, and then it only knows processes, not workloads.
  This can keep the system in an unusable state for hours and may kill a
  random process of a potentially higher-priority workload."

To work around that, many (Meta, Android, Google, etc.) have moved to
userspace OOM daemons such as oomd [3], systemd-oomd [4], and lmkd,
which better understand workloads and cgroup hierarchies. However, under
the very conditions they are meant to protect against, userspace daemons
stall. Again, from Shakeel:

  "With the push for aggressive overcommit, they are reaching a breaking
  point. At Meta, we see oomd stuck in memory reclaim in syscalls and
  heap allocations, and stuck behind global locks like cgroup_mutex and
  kernfs_rwsem. It gets stuck exactly when it is needed. Today we need a
  reliable OOM killer with the same flexibility and high-level knowledge
  as userspace OOM killers."

Moving OOM policy to BPF stops the OOM handler from getting stuck and
makes it easier to enlighten. Past attempts to add more OOM heuristics
to the kernel [1][2] showed that victim selection depends heavily on
workload mix, NUMA topology, and cgroup hierarchy layout. In other
words, there's no one-size-fits-all solution. Exposing a cgroup
struct_ops interface (CGROUP_OOM_OPS / struct bpf_oom_ops) creates
flexibility while keeping the existing kernel OOM killer as a simple,
reliable fallback.

To make BPF OOM immediately usable without requiring clang or kernel
sources on target machines, this series includes three
precompiled lskel policies under kernel/bpf/preload/oomd/:

- Reactive policy (CONFIG_BPF_PRELOAD_OOMD_REACTIVE): attaches to the
  root cgroup at boot, and terminates leaf or memory.oom.group cgroups
  in response to an OOM. It uses root-owned cgroup xattrs, mapped to
  the oom_score_adj scale [-1000, 1000] to prioritize which cgroups to
  terminate. Existing systemd-oomd xattrs (user.oomd_omit,
  user.oomd_avoid) are translated to the oom_score_adj scale. A new
  xattr (user.oomd_priority) allows some cgroups to be prioritized.
  This is useful for low priority batch jobs which might be overcommitted
  and are not costly to restart. The algorithm ranks ties in priority
  by pgscan delta then memory.current, and enforces a configurable
  proactive_min_priority floor (default 0) on BPF-declared
  proactive OOMs.
- Proactive free memory threshold trigger
  (CONFIG_BPF_PRELOAD_OOMD_THRESHOLD): polls available memory (free
  memory plus clean evictable file page cache) on a 1-second timer.
  It invokes bpf_out_of_memory() when below target. The policy starts
  inactive with free_mem_target = 0, until configured via
  oomd_threshold_config in bpffs.
- Proactive PSI trigger (CONFIG_BPF_PRELOAD_OOMD_PSI): attaches to
  tp_btf/psi_avgs_work_tp and invokes bpf_out_of_memory() when 10-second
  full memory PSI reaches pressure_threshold_pct (with per-cgroup
  cooldown). Starts inactive (pressure_threshold_pct = 0) until
  configured via bpffs.

All three boot loaders can be disabled at boot
(bpf_preload_oomd_*.enabled=0) or torn down cleanly at runtime by
writing 0 to /sys/module/bpf_preload_oomd_*/parameters/enabled. Any
user-loaded bpf_oom_ops policy can override or replace the built-in
reactive policy.

Series Overview
---------------

- Patches 1-4: BPF preparation
  - Mark struct oom_control::memcg as TRUSTED_OR_NULL
  - Fix a -Wunused-value warning in the !CONFIG_BPF_SYSCALL
    register_bpf_struct_ops() stub
  - Add an is_kfunc_allowed() verifier hook for struct_ops programs
  - Allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()
- Patches 5-8: Core reactive BPF OOM infrastructure
  - CGROUP_OOM_OPS struct_ops
  - bpf_oom_kill_process() kfunc
  - Cgroup hierarchy handling selftest
  - Verifier negative tests (including bpf_dummy_ops kfunc filter check)
- Patches 9-15: Built-in reactive BPF OOMd policy
  - Default target_fd == 0 to caller cgroup ns root for cgroup
    struct_ops (requiring CAP_SYS_ADMIN)
  - Reactive policy with root-owned xattr selection and xattr selftests
  - Asynchronous pgscan delta ranking (BPF_MAP_TYPE_CGRP_STORAGE)
  - Scalar user.oomd_priority on the oom_score_adj [-1000, 1000] scale
  - Generated little/big endian lskel headers
  - bpf_preload_oomd_reactive boot loader and shared oomd_preload.h
- Patches 16-18: Core proactive OOM invocation
  - Clamp oc->totalpages in constrained_alloc()
  - bpf_out_of_memory() kfunc
  - Userspace-initiated proactive OOM selftest
- Patches 19-24: Built-in proactive free memory threshold trigger
  - Generic list-based bpffs map-preload registration API
  - proactive_min_priority floor in oomd_reactive
  - Free memory threshold trigger with atomic oomd_threshold_config map
    and selftests
  - Clean evictable file page cache accounting (global and memcg) and
    selftest
  - Generated little/big endian lskel headers
  - bpf_preload_oomd_threshold boot loader and bpffs map pinning
- Patches 25-32: PSI tracepoint integration and built-in PSI trigger
  - Bare psi_avgs_work_tp tracepoint (with psi_cgroup_free() teardown
    ordering fix) and psi_group::cgroup_id
  - Enable CONFIG_PSI in BPF selftests, allow bpf_out_of_memory() from
    tp_btf/psi_avgs_work_tp, and add PSI OOM selftest
  - Proactive PSI trigger policy, generated lskels, and
    bpf_preload_oomd_psi boot loader
- Patch 33: Runtime disable and teardown via writable enabled parameter
  across all three boot loaders
- Patches 34-35: Non-destructive memcg limit expansion
  - bpf_mem_cgroup_raise_max() kfunc (cgroup v2 and v1) and selftest
    (included for custom policies; not yet integrated into built-in
    policies)
- Patch 36: Documentation/bpf/bpf_oom.rst.

Base Tree, Testing & Tooling
----------------------------

This series is based on bpf-next/master (commit 76baf9192468), which
provides struct_ops support in light skeletons (commit 466ae6570ce8).

Testing:
- Built with CONFIG_WERROR=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_BPF_PRELOAD_OOMD_REACTIVE=y,
  CONFIG_BPF_PRELOAD_OOMD_THRESHOLD=y, and
  CONFIG_BPF_PRELOAD_OOMD_PSI=y.
- Ran BPF OOM and PSI selftests in virtme-ng (--cpus 4, --memory 4G):
  - test_progs -t oom: 8/28 PASSED, 0 SKIPPED, 0 FAILED (oom, oomd_psi,
    oomd_reactive, oomd_threshold including clean_file_cache_credited
    and builtin_oomd_threshold, oom_neg, oom_proactive_kill,
    oom_raise_max).
  - test_progs -t psi: 2/2 PASSED, 0 SKIPPED, 0 FAILED (oomd_psi, psi).
  - Verified runtime disable via writing 0 to
    /sys/module/bpf_preload_oomd_{reactive,threshold,psi}/parameters/enabled
    (all transitioned to N, re-enable rejected with -EOPNOTSUPP, and
    subsequent bpffs mounts no longer pinned oomd_* maps).
  - Verified zero lockdep, atomic-sleep, or kernel warnings in dmesg.

Gemini and Sashiko were used to help refactor the shared built-in OOMd
policies, re-integrate the proactive and PSI triggers, run
pre-submission reviews, and draft this cover letter and v6 changelog.
Everything has been reviewed and verified by hand.

[1]: https://lwn.net/ml/linux-kernel/20230810081319.65668-1-zhouchuyi@bytedance.com/
[2]: https://lore.kernel.org/lkml/20171130152824.1591-1-guro@fb.com/
[3]: https://github.com/facebookincubator/oomd
[4]: https://www.freedesktop.org/software/systemd/man/latest/systemd-oomd.service.html
[5]: https://lore.kernel.org/all/20260917200542.3689605-1-ameryhung@gmail.com/

---

Changelog
---------

v6:
  1) Re-merged the proactive OOM, PSI tracepoint, and
     bpf_mem_cgroup_raise_max() patches back with the reactive series
     (rebased onto bpf-next/master commit 76baf9192468; dropped
     TRACE_SYSTEM_STRING __maybe_unused now merged upstream as commit
     a7d4471f85bf).
  2) Reorganized built-in policies under kernel/bpf/preload/oomd/ so
     oomd_reactive provides shared systemd-oomd-style selection while
     oomd_threshold and oomd_psi act as lightweight proactive triggers
     calling bpf_out_of_memory() (with proactive_min_priority sparing
     protected cgroups without falling back to select_bad_process()).
  3) Switched policy configuration from custom allowlist maps to
     root-owned cgroup xattrs (Roman Gushchin, Chris Down) generalized
     to a scalar oom_score_adj [-1000, 1000] scale (user.oomd_omit,
     user.oomd_avoid, user.oomd_priority), hardening
     oomd_cgroup_is_root_owned() against group/world-writable non-sticky
     directories.
  4) Split reactive policy into progressive commits: core xattr
     selection, asynchronous pgscan delta ranking (using
     BPF_MAP_TYPE_CGRP_STORAGE + bpf_spin_lock), scalar priority
     generalization, lskel headers, and boot loader.
  5) Replaced cgroup_bpf_struct_ops_attach_cgroup() with defaulting
     target_fd == 0 to the caller's cgroup ns root (requiring
     CAP_SYS_ADMIN) so light skeletons attach directly via standard
     BPF_LINK_CREATE (Alexei Starovoitov).
  6) Added clean evictable file page cache accounting (global and
     scoped memcg, with ancestor memory.max walking) and an atomic
     bpf_spin_lock-protected oomd_threshold_config map to
     oomd_threshold.
  7) Added built-in proactive PSI trigger (oomd_psi) with 1D/2D CO-RE
     psi_group::avg support and serialized fail-closed per-cgroup
     cooldowns; fixed psi_cgroup_free() teardown ordering in
     css_free_rwork_fn() to prevent dangling group->parent.
  8) Added writable enabled module parameter (0644, CAP_SYS_ADMIN)
     across all three boot loaders for clean runtime disable and
     resource teardown, deduplicated shared preload helpers into
     oomd_preload.h, and split bpf_preload_maps_lock from
     bpf_preload_lock in kernel/bpf/inode.c.
  9) Hardened core MM/BPF paths and selftests: allowed
     CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new(), re-checked
     memcg containment after find_lock_task_mm(), skipped
     oom_notify_list on BPF-declared OOMs, backtracked at DFS depth cap
     when !oom.group, filtered ineligible children in
     oomd_collect_populated_cgroups(), and added bpf_dummy_ops and
     clean_file_cache_credited selftests.
  v5: https://lore.kernel.org/all/20261209183232.2129429-1-bgardon@google.com/

v5:
  1) Split off proactive OOM patches (bpf_mem_cgroup_raise_max(),
     bpf_out_of_memory(), PSI tracepoint integration, and proactive free
     memory threshold policy) into a separate follow-up series to make
     this reactive series smaller and easier to review.
  2) Added a built-in systemd-oomd style BPF OOM policy under
     kernel/bpf/preload/oom/reactive-systemd-oomd/ using precompiled
     light skeletons, with a lazy-loaded bpf_preload_oomd loader
     (disabled/unloaded by default; enabled via
     bpf_preload_oomd.enabled=1 or sysfs) and bpffs map pinning (Alexei
     Starovoitov).
  3) Extracted cgroup_bpf_struct_ops_attach_cgroup() so built-in cgroup
     struct_ops policies can attach to the root cgroup without
     overloading target_fd == 0 in UAPI.
  4) Added is_kfunc_allowed() hook to struct bpf_verifier_ops (split
     into a standalone prep patch) and rejected sleepable/dual-mode
     kfuncs in non-sleepable bpf_oom_ops callbacks, with dedicated
     verifier negative tests.
  5) Fixed -Wunused-value warning in the !CONFIG_BPF_SYSCALL
     register_bpf_struct_ops() stub.
  6) Deduplicated test_oomd.c to include
     kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c directly
     and added the builtin_oomd selftest subtest.
  v4: https://lore.kernel.org/all/20261202210415.517651-1-bgardon@google.com/

v4:
  1) Taken over from Roman Gushchin by Ben Gardon.
  2) Rebased on top of cgroup struct_ops attachment infrastructure.
     (commit 369d9dcd8fb8, Martin KaFai Lau, Amery Hung [5]) Dropped custom
     cgroup struct_ops link patches, adopted CGROUP_OOM_OPS.
  3) Dropped mem_cgroup_get_from_ino() and read_cgroup_file() selftest
     helper patches (both merged upstream via Shakeel Butt and Jiayuan
     Chen), and split the standalone libbpf -ENOMEM bugfix out to target
     the bpf tree separately.
  4) Dropped bpf_task_is_oom_victim() kfunc in favor of reading
     task->signal->oom_mm directly (Matt Bobrowski, Alexei
     Starovoitov, Michal Hocko).
  5) Dropped oc->bpf_memory_freed dual-reporting check so handlers can
     return > 0 to back off while a previously selected task exits
     (Michal Hocko); treat only positive return values as handled so
     negative errnos delegate cleanly.
  6) Bypassed bpf_handle_oom() on SysRq-triggered OOMs (is_sysrq_oom(oc))
     so SysRq-f remains an unconditional failsafe (Michal Hocko).
  7) Hardened bpf_oom_ops: added .validate requiring
     handle_out_of_memory, validated ops->name with bpf_obj_name_cpy(),
     switched bpf_oom_func_proto() from tracing_prog_func_proto() to
     curated bpf_base_func_proto(), walked offline cgroups up to the
     nearest online ancestor, added lockdep_assert_held(&oom_lock), and
     encapsulated sleepable RCU Tasks Trace helpers in
     include/linux/bpf-cgroup.h.
  8) Hardened bpf_oom_kill_process(): switched to find_lock_task_mm()
     with MMF_OOM_SKIP and OOM_SCORE_ADJ_MIN checks under task_lock(),
     enforced oc->memcg hierarchy containment via
     mem_cgroup_task_in_hierarchy(), and fixed
     bpf_oom_kfunc_filter() to check set membership with default-deny
     (Martin KaFai Lau).
  9) Hardened bpf_out_of_memory(): registered directly on
     BPF_PROG_TYPE_SYSCALL and BPF_PROG_TYPE_TRACING (restricted to
     BPF_TRACE_RAW_TP on btf_trace_psi_avgs_work_tp under
     CONFIG_PSI && CONFIG_BPF_EVENTS), moved BPF_OOM_FLAGS_ALL outside
     enum bpf_oom_flags, added oc->bpf_declared to prevent panic() and
     sysctl_oom_kill_allocating_task, clamped oc->totalpages in
     constrained_alloc(), normalized root_mem_cgroup to NULL, rejected
     dying memcgs, and accounted MEMCG_OOM.
  10) Switched psi_avgs_work from TRACE_EVENT() to bare DECLARE_TRACE()
      (psi_avgs_work_tp) to avoid exporting a pointer-only tracefs ABI,
      added include/trace/events/psi.h to MAINTAINERS, and guarded
      psi_group::cgroup_id with CONFIG_CGROUPS.
  11) Generalized selftests for parallel/multi-CPU execution (serial_test_*,
      pipe-synchronized pre-allocation without cgroup freezing, SIGKILL
      and runtime PSI checks).
  12) Added systemd-oomd style BPF OOM policy selftest (Alexei
      Starovoitov, Roman Gushchin).
  13) Added bpf_oom_proactive_kill() for proactive OOM prevention without
      select_bad_process() fallback or dump_header() noise, with selftest
      and negative/verifier kfunc tests.
  14) Added bpf_mem_cgroup_raise_max() kfunc in mm/bpf_memcontrol.c for
      non-destructive memcg limit expansion during OOM (Michal Hocko),
      with cgroup v2 and v1 support and selftest.
  15) Added Documentation/bpf/bpf_oom.rst (Michal Hocko, Matt Bobrowski,
      Hao Ge).
  v3: https://lore.kernel.org/all/20260127024421.494929-1-roman.gushchin@linux.dev/

v3:
  1) Replaced bpf_psi struct ops with a tracepoint in psi_avgs_work() (Tejun H.)
  2) Updated bpf_oom struct ops:
     - removed bpf_oom_ctx, passing bpf_struct_ops_link instead (by Alexei S.)
     - removed handle_cgroup_offline callback.
  3) Updated kfuncs:
     - bpf_out_of_memory() dropped constraint_text argument (by Michal H.)
     - bpf_oom_kill_process() added check for OOM_SCORE_ADJ_MIN.
  4) Libbpf: updated bpf_map__attach_struct_ops_opts to use target_fd. (by Alexei S.)
  v2: https://lore.kernel.org/all/20251027231727.472628-1-roman.gushchin@linux.dev/

v2:
  1) A single bpf_oom can be attached system-wide and a single bpf_oom per memcg.
     (by Alexei Starovoitov)
  2) Initial support for attaching struct ops to cgroups (Martin KaFai Lau,
     Andrii Nakryiko and others)
  3) bpf memcontrol kfuncs enhancements and tests (co-developed by JP Kobryn)
  4) Many small-ish fixes and cleanups (suggested by Andrew Morton, Suren Baghdasaryan,
     Andrii Nakryiko and Kumar Kartikeya Dwivedi)
  5) bpf_out_of_memory() is taking u64 flags instead of bool wait_on_oom_lock
     (suggested by Kumar Kartikeya Dwivedi)
  6) bpf_get_mem_cgroup() got KF_RCU flag (suggested by Kumar Kartikeya Dwivedi)
  7) cgroup online and offline callbacks for bpf_psi, cgroup offline for bpf_oom
  v1: https://lore.kernel.org/all/20250818170136.209169-1-roman.gushchin@linux.dev/

v1:
  1) Both OOM and PSI parts are now implemented using bpf struct ops,
     providing a path for future extensions (suggested by Kumar Kartikeya Dwivedi,
     Song Liu and Matt Bobrowski)
  2) It's possible to create PSI triggers from BPF, no need for an additional
     userspace agent. (suggested by Suren Baghdasaryan)
     Also there is now a callback for the cgroup release event.
  3) Added an ability to block on oom_lock instead of bailing out (suggested by Michal Hocko)
  4) Added bpf_task_is_oom_victim (suggested by Michal Hocko)
  5) PSI callbacks are scheduled using a separate workqueue (suggested by Suren Baghdasaryan)

RFC:
  https://lwn.net/ml/all/20250428033617.3797686-1-roman.gushchin@linux.dev/


Ben Gardon (26):
  bpf: fix -Wunused-value warning in register_bpf_struct_ops() stub
  bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops
  bpf: allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()
  selftests/bpf: Add verifier negative tests for BPF OOM ops
  bpf, cgroup: default target_fd 0 to caller cgroup ns root for
    struct_ops
  bpf, preload, oomd: add reactive policy
  selftests/bpf: Add BPF OOMd reactive policy xattr tests
  bpf, preload, oomd: add pgscan delta ranking to reactive policy
  bpf, preload, oomd: generalize oomd xattrs to OOM_SCORE_ADJ scale
  bpf, preload, oomd: add generated lskel headers for reactive policy
  bpf, preload, oomd: add bpf_preload_oomd_reactive boot loader
  mm, oom: clamp oc->totalpages in constrained_alloc()
  selftests/bpf: Test userspace-initiated OOM termination
  bpf, preload: add generic bpffs map-preload registration API
  bpf, preload, oomd: add proactive_min_priority to reactive policy
  bpf, preload, oomd: add free memory threshold policy
  bpf, preload, oomd: account for clean file cache in threshold policy
  bpf, preload, oomd: add generated lskel headers for threshold policy
  bpf, preload, oomd: add bpf_preload_oomd_threshold boot loader
  bpf, preload, oomd: add PSI policy source and tests
  bpf, preload, oomd: add generated lskel headers for PSI policy
  bpf, preload, oomd: add bpf_preload_oomd_psi boot loader
  bpf, preload, oomd: support runtime disable via enabled parameter
  mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc
  selftests/bpf: Add bpf_mem_cgroup_raise_max() OOM test
  Documentation/bpf: Document BPF OOM handling, kfuncs, and built-in
    policies

JP Kobryn (1):
  selftests/bpf: Enable CONFIG_PSI

Roman Gushchin (9):
  bpf: mark struct oom_control's memcg field as TRUSTED_OR_NULL
  mm, bpf: introduce BPF OOM struct ops
  mm, bpf: introduce bpf_oom_kill_process() BPF kfunc
  selftests/bpf: Add BPF OOM struct ops test
  mm, bpf: introduce bpf_out_of_memory() BPF kfunc
  sched/psi: add a tracepoint to psi_avgs_work()
  sched/psi: add cgroup_id field to psi_group structure
  mm, bpf: allow calling bpf_out_of_memory() from a PSI tracepoint
  selftests/bpf: Add PSI tracepoint OOM test

 .../admin-guide/kernel-parameters.txt         |   18 +
 Documentation/bpf/bpf_oom.rst                 |  307 ++
 Documentation/bpf/index.rst                   |    1 +
 MAINTAINERS                                   |    6 +
 include/linux/bpf-cgroup-defs.h               |    1 +
 include/linux/bpf-cgroup.h                    |   16 +-
 include/linux/bpf.h                           |    6 +-
 include/linux/bpf_oom.h                       |   46 +
 include/linux/memcontrol.h                    |   43 +
 include/linux/oom.h                           |   36 +
 include/linux/psi_types.h                     |    6 +
 include/trace/events/psi.h                    |   19 +
 kernel/bpf/cgroup.c                           |   11 +-
 kernel/bpf/inode.c                            |   91 +-
 kernel/bpf/preload/Kconfig                    |   33 +
 kernel/bpf/preload/Makefile                   |    9 +
 kernel/bpf/preload/bpf_preload.h              |   34 +
 kernel/bpf/preload/bpf_preload_oomd_psi.c     |  148 +
 .../bpf/preload/bpf_preload_oomd_reactive.c   |  170 +
 .../bpf/preload/bpf_preload_oomd_threshold.c  |  142 +
 kernel/bpf/preload/oomd/.gitignore            |    1 +
 kernel/bpf/preload/oomd/Makefile              |   82 +
 kernel/bpf/preload/oomd/README                |    9 +
 .../preload/oomd/oomd_cgroup_priority.bpf.h   |  221 ++
 .../preload/oomd/oomd_cgroup_selection.bpf.h  |  578 ++++
 kernel/bpf/preload/oomd/oomd_common.bpf.h     |  129 +
 kernel/bpf/preload/oomd/oomd_pgscan.bpf.h     |  151 +
 kernel/bpf/preload/oomd/oomd_priority.h       |   23 +
 kernel/bpf/preload/oomd/oomd_psi.bpf.c        |  290 ++
 kernel/bpf/preload/oomd/oomd_psi.h            |   16 +
 .../preload/oomd/oomd_psi.lskel-big-endian.h  |  798 +++++
 .../oomd/oomd_psi.lskel-little-endian.h       |  797 +++++
 kernel/bpf/preload/oomd/oomd_reactive.bpf.c   |  248 ++
 kernel/bpf/preload/oomd/oomd_reactive.h       |   18 +
 .../oomd/oomd_reactive.lskel-big-endian.h     | 2932 +++++++++++++++++
 .../oomd/oomd_reactive.lskel-little-endian.h  | 2932 +++++++++++++++++
 kernel/bpf/preload/oomd/oomd_threshold.bpf.c  |  468 +++
 kernel/bpf/preload/oomd/oomd_threshold.h      |   31 +
 .../oomd/oomd_threshold.lskel-big-endian.h    | 1577 +++++++++
 .../oomd/oomd_threshold.lskel-little-endian.h | 1577 +++++++++
 kernel/bpf/preload/oomd_preload.h             |  144 +
 kernel/bpf/task_iter.c                        |   14 +-
 kernel/bpf/verifier.c                         |   65 +-
 kernel/cgroup/cgroup.c                        |    8 +-
 kernel/sched/psi.c                            |    7 +
 mm/Makefile                                   |    3 +
 mm/bpf_memcontrol.c                           |  128 +-
 mm/bpf_oom.c                                  |  216 ++
 mm/memcontrol-v1.c                            |   17 +
 mm/memcontrol-v1.h                            |    6 +
 mm/memcontrol.c                               |   38 +
 mm/oom_kill.c                                 |  283 +-
 tools/testing/selftests/bpf/Makefile.skel     |   16 +
 tools/testing/selftests/bpf/config            |    5 +
 .../selftests/bpf/prog_tests/memory_holder.h  |  294 ++
 .../selftests/bpf/prog_tests/test_oom.c       |  226 ++
 .../selftests/bpf/prog_tests/test_oom_neg.c   |   14 +
 .../bpf/prog_tests/test_oom_proactive_kill.c  |  359 ++
 .../bpf/prog_tests/test_oom_raise_max.c       |  136 +
 .../selftests/bpf/prog_tests/test_oomd_psi.c  |  469 +++
 .../bpf/prog_tests/test_oomd_reactive.c       |  875 +++++
 .../bpf/prog_tests/test_oomd_threshold.c      |  949 ++++++
 .../selftests/bpf/prog_tests/test_psi.c       |  116 +
 tools/testing/selftests/bpf/progs/test_oom.c  |  154 +
 .../bpf/progs/test_oom_fail_dummy_ops.c       |   19 +
 .../bpf/progs/test_oom_fail_ops_dual_mode.c   |   23 +
 .../bpf/progs/test_oom_fail_ops_oom.c         |   21 +
 .../bpf/progs/test_oom_fail_ops_sleepable.c   |   24 +
 .../bpf/progs/test_oom_fail_syscall.c         |   15 +
 .../bpf/progs/test_oom_proactive_kill.c       |  123 +
 .../bpf/progs/test_oom_proactive_kill.h       |   12 +
 .../selftests/bpf/progs/test_oom_raise_max.c  |   55 +
 .../selftests/bpf/progs/test_oom_raise_max.h  |   10 +
 .../selftests/bpf/progs/test_oomd_psi.c       |    2 +
 .../selftests/bpf/progs/test_oomd_reactive.c  |    2 +
 .../selftests/bpf/progs/test_oomd_threshold.c |    2 +
 tools/testing/selftests/bpf/progs/test_psi.c  |   89 +
 77 files changed, 18930 insertions(+), 30 deletions(-)
 create mode 100644 Documentation/bpf/bpf_oom.rst
 create mode 100644 include/linux/bpf_oom.h
 create mode 100644 include/trace/events/psi.h
 create mode 100644 kernel/bpf/preload/bpf_preload_oomd_psi.c
 create mode 100644 kernel/bpf/preload/bpf_preload_oomd_reactive.c
 create mode 100644 kernel/bpf/preload/bpf_preload_oomd_threshold.c
 create mode 100644 kernel/bpf/preload/oomd/.gitignore
 create mode 100644 kernel/bpf/preload/oomd/Makefile
 create mode 100644 kernel/bpf/preload/oomd/README
 create mode 100644 kernel/bpf/preload/oomd/oomd_cgroup_priority.bpf.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_cgroup_selection.bpf.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_common.bpf.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_pgscan.bpf.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_priority.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_psi.bpf.c
 create mode 100644 kernel/bpf/preload/oomd/oomd_psi.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_psi.lskel-big-endian.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_psi.lskel-little-endian.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_reactive.bpf.c
 create mode 100644 kernel/bpf/preload/oomd/oomd_reactive.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_reactive.lskel-big-endian.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_reactive.lskel-little-endian.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_threshold.bpf.c
 create mode 100644 kernel/bpf/preload/oomd/oomd_threshold.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_threshold.lskel-big-endian.h
 create mode 100644 kernel/bpf/preload/oomd/oomd_threshold.lskel-little-endian.h
 create mode 100644 kernel/bpf/preload/oomd_preload.h
 create mode 100644 mm/bpf_oom.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/memory_holder.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd_psi.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd_reactive.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_psi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_dummy_ops.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_proactive_kill.h
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_raise_max.h
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd_psi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd_reactive.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd_threshold.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_psi.c


base-commit: 76baf919246880becc4ab46566c88f68003de31a
-- 
2.98.0.rc1.299.g237ac43ce3-goog

