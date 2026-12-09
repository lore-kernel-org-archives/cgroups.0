Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841181;
	b=Sd1jCEv+LCotYYxs76Mb9Fnw2iCjzI4RRVRDsmR3pcTSFvZ1AMLLdHVOjEMWK5heYZBp
	 YEtgQ0+zGqmBoalBMH/A8yOV/X1q2ktPkjmdi5Gq5draxxbj1KdenhGqblJLfbjiiWCuQ
	 Bg4bDx+/79zccKHthj49WiJHwtDfYdXWDj6WybD3m5kAZ0tadJKqf/F3uMPphgP1jTyhe
	 PB9jF6YYGoM7+Hn7DJxeaeWOtlSaUdVOuN5hA6DzdSU5joeWi1/R3BfyE3NLQGTnRuk1t
	 +b85tJKxyr7K+Xfn/F2CwIrsQm6yHkzUH5uBYeynAFNaFJ9Fu7NxiD3ny2v/ETPJf5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=WhRT6zF0vjvfnzoRCQAhKmAmQ3ZkEFOnzKDeEhQfj0A=;
	b=0TRM9p84RAXjvMZ+6ubaUWExBBLv8JdfsMwb0bzbZSzPs6EwJ5jKu20hEjSLQizGUINm
	 zLCO0bQTUYCS0PsOUcVc7zwjjDz0eahJFCEIdkxcKaG4O0fVp34Wpqz0Qid7C1n1v5K9s
	 DWr0hG+fruLRHV5E11qFSl+4Ya5NIZ7oEmWQ97Lzjtp38GjOaJKK5HX0ahSfBL/739f58
	 fymvnnbb0qhHcgKwPkBy4wNCy9kBtrtSbUJJT4weftdp/rv7FMKdSbkMOId391NgPEI5a
	 Y1t5V3DBDzeW9eR+Ku4WD2goxWsWYobJ/3WOR86Hwd1H9lbQxvsqaMO7kbVZ+akqrdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eXrocJhi;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B53606A331
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B53606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eXrocJhi
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c467e19391so1727979b6e.3
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 10:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841179; x=1797445979; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhRT6zF0vjvfnzoRCQAhKmAmQ3ZkEFOnzKDeEhQfj0A=;
        b=eXrocJhiIehtk5NMKD7ncrFmvTyIf5zPkDo84Qe5hKDrfGceXzUwqoXLBg6rie9C6o
         VUY21mjEW9HF0UscQ4+pMgV1fT0BHy99NN4tbHweD96vHbN70BB3idP475XOSsFgIhiw
         jNifUCadPjDF/8c7y7lkg383Bvo7AO+Qk0qp04vEFJ3CfJfbUru2+gX+MsHlriXirPXj
         pQsenfIL3//I+HEiotsvhblYxrObsH8fIDzhgmmu2/KAv1fXsm6YZUMzgqb/3mFV4vou
         xoW4oml6VawpkzkFz8JBByPjK6VTpNggcfGxWkDkcpHhw5i7Qcyw/LDZoWa4NZjkURBT
         p3oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841179; x=1797445979;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WhRT6zF0vjvfnzoRCQAhKmAmQ3ZkEFOnzKDeEhQfj0A=;
        b=HruuoEgGc/JzhltVdPdJ+wUyTMMpnDju+kiEzidLfv2ClHPem7BaaSgPIfBWklkJU9
         +9gH1mkqcpBKUoQh+ox2+eCFW5T77lFVM4ZQj4sRtTursK4tvjOWfWZCv1PhiyVRduma
         ZbeC88jqY2gQCCadzNJlwgZkA8c9GUsuQnzVIpcNLrmHvlHKApTkBx1aRjRtrtfYj0ph
         hF+zOK3ENDv1x2W0Zu1Qori7ewrHscCLFvRwLkXPHSN7X0ka4qSkNrs9mZ8sXQ/RN2cz
         cob/7W3K2lFYS9ZmLr62MEw3FE9eHGbPFZPxTdt+y12Ki5Qoco/O7s/W4Akujjt1BV7j
         8ZRg==
X-Forwarded-Encrypted: i=1; AL+hErESs2LkFgedCk2pUf60Awpa5DB/GbBebntM14HWQpzm9mt+iahWb/Mm6HZTulTk94nrSO2hAHxa@vger.kernel.org
X-Gm-Message-State: APuU4Z8fR8N7k1zBH78mkCrGoprm2472bJaAOo2qg6/1ccKP09IsR2DT
	5dCiwlKwmegJQoCWn2x1JF8ZAcb15w4VHN03l2gkCUSaSQryh6uIg+OrPVkbHt7xKpT9JIeC5Mr
	GNjQKfciE1g==
X-Received: from ilbdx6-n2.prod.google.com ([2002:a05:6e02:4206:20b0:54f:8d15:4dbc])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4fd2:b0:573:b907:d551
 with SMTP id 5614622812f47-57f93b485f8mr2919296b6e.6.1796841179347; Wed, 09
 Dec 2026 10:32:59 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:19 -0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-1-bgardon@google.com>
Subject: [PATCH bpf-next v5 00/13] mm: BPF OOM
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

This series adds support for reactive BPF OOM handling, and a
built-in systemd-oomd style policy.

Note: To keep this series manageable, I split off the proactive OOM
pieces:
 - bpf_mem_cgroup_raise_max()
 - bpf_out_of_memory()
 - PSI tracepoint integration
 - Proactive free memory threshold policy
into a separate follow-up series. This series covers only the
BPF OOM struct ops foundation and a built-in reactive policy.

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

This series, part 1 in a larger effort, delivers BPF for reactive OOMs
and lays the foundation for proactive OOM handling.

To make BPF OOM immediately usable without requiring clang or kernel
sources on target machines, patches 8-12 provide a built-in
systemd-oomd style policy compiled as an lskel. It is disabled and
unloaded by default, can be enabled at boot via
bpf_preload_oomd.enabled=1 or at runtime via
/sys/module/bpf_preload_oomd/parameters/enabled, and can always be
overridden by user-loaded bpf_oom_ops policies.

Series Overview
---------------

- Patches 1-3: BPF preparation
  - Mark struct oom_control::memcg as TRUSTED_OR_NULL
  - Fix a -Wunused-value warning in the !CONFIG_BPF_SYSCALL
    register_bpf_struct_ops() stub
  - Add an is_kfunc_allowed() verifier hook for struct_ops programs
- Patches 4-7: Core reactive BPF OOM infrastructure
  - CGROUP_OOM_OPS struct_ops
  - bpf_oom_kill_process() kfunc
  - Cgroup hierarchy handling selftest
  - Verifier negative tests
- Patches 8-12: Built-in systemd-oomd style BPF OOM policy
  - Kernel-internal cgroup struct_ops attach helper
  - Standalone policy source under
    kernel/bpf/preload/oom/reactive-systemd-oomd/
  - Generated little/big endian lskel headers
  - Lazy-loaded bpf_preload_oomd loader with bpffs map pinning
  - User/built-in selftests
- Patch 13: Documentation/bpf/bpf_oom.rst.

Base Tree, Testing & Tooling
----------------------------

This series is based on bpf-next/master (commit c846c98451b9), which
provides struct_ops support in light skeletons (commit 466ae6570ce8).

Testing:
- Built with LLVM=1, CONFIG_WERROR=y, CONFIG_PROVE_LOCKING=y, and
  CONFIG_DEBUG_ATOMIC_SLEEP=y.
- Ran BPF OOM selftests in virtme-ng (--cpus 4, --memory 4G) via
  test_progs -t oom across oom, oomd (user_oomd and builtin_oomd), and
  oom_neg (3 verifier rejection subtests) with zero lockdep,
  atomic-sleep, or kernel warnings.

Gemini was used to help implement the built-in lskel policy loader,
split the proactive series, address v4 review feedback, run
pre-submission reviews, and draft this cover letter and v5 changelog.
Everything has been reviewed and verified by hand.

[1]: https://lwn.net/ml/linux-kernel/20230810081319.65668-1-zhouchuyi@bytedance.com/
[2]: https://lore.kernel.org/lkml/20171130152824.1591-1-guro@fb.com/
[3]: https://github.com/facebookincubator/oomd
[4]: https://www.freedesktop.org/software/systemd/man/latest/systemd-oomd.service.html
[5]: https://lore.kernel.org/all/20260917200542.3689605-1-ameryhung@gmail.com/

---

Changelog
---------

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

Ben Gardon (8):
  bpf: fix -Wunused-value warning in register_bpf_struct_ops() stub
  bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops
  selftests/bpf: Add verifier negative tests for BPF OOM ops
  bpf, cgroup: add kernel-internal cgroup struct_ops attach helper
  bpf, preload: add systemd-oomd style BPF OOM policy source
  bpf, preload: add generated lskel headers for BPF OOM policy
  bpf, preload: add bpf_preload_oomd loader and bpffs pinning
  Documentation/bpf: Document BPF OOM handling and kfuncs

Roman Gushchin (5):
  bpf: mark struct oom_control's memcg field as TRUSTED_OR_NULL
  mm, bpf: introduce BPF OOM struct ops
  mm, bpf: introduce bpf_oom_kill_process() BPF kfunc
  selftests/bpf: Add BPF OOM struct ops test
  selftests/bpf: Add systemd-oomd style OOM policy test

 Documentation/bpf/bpf_oom.rst                 |  117 ++
 Documentation/bpf/index.rst                   |    1 +
 MAINTAINERS                                   |    3 +
 include/linux/bpf-cgroup-defs.h               |    1 +
 include/linux/bpf-cgroup.h                    |   25 +-
 include/linux/bpf.h                           |    6 +-
 include/linux/bpf_oom.h                       |   44 +
 include/linux/memcontrol.h                    |   20 +
 include/linux/oom.h                           |   17 +
 kernel/bpf/cgroup.c                           |  148 +-
 kernel/bpf/inode.c                            |   61 +-
 kernel/bpf/preload/Kconfig                    |   13 +
 kernel/bpf/preload/Makefile                   |    4 +
 kernel/bpf/preload/bpf_preload.h              |   16 +
 .../bpf_preload_reactive_systemd_oomd.c       |  244 ++++
 .../oom/reactive-systemd-oomd/.gitignore      |    1 +
 .../oom/reactive-systemd-oomd/Makefile        |   67 +
 .../preload/oom/reactive-systemd-oomd/README  |    5 +
 .../oom/reactive-systemd-oomd/oomd.bpf.c      |  555 +++++++
 .../preload/oom/reactive-systemd-oomd/oomd.h  |   30 +
 .../oomd.lskel-big-endian.h                   | 1289 ++++++++++++++++
 .../oomd.lskel-little-endian.h                | 1290 +++++++++++++++++
 kernel/bpf/verifier.c                         |   28 +
 mm/Makefile                                   |    3 +
 mm/bpf_oom.c                                  |  214 +++
 mm/oom_kill.c                                 |  117 ++
 tools/testing/selftests/bpf/Makefile.skel     |    3 +
 tools/testing/selftests/bpf/config            |    2 +
 .../selftests/bpf/prog_tests/memory_holder.h  |  158 ++
 .../selftests/bpf/prog_tests/test_oom.c       |  222 +++
 .../selftests/bpf/prog_tests/test_oom_neg.c   |   12 +
 .../selftests/bpf/prog_tests/test_oomd.c      |  408 ++++++
 tools/testing/selftests/bpf/progs/test_oom.c  |  132 ++
 .../bpf/progs/test_oom_fail_ops_dual_mode.c   |   23 +
 .../bpf/progs/test_oom_fail_ops_sleepable.c   |   24 +
 .../bpf/progs/test_oom_fail_syscall.c         |   15 +
 tools/testing/selftests/bpf/progs/test_oomd.c |    2 +
 37 files changed, 5268 insertions(+), 52 deletions(-)
 create mode 100644 Documentation/bpf/bpf_oom.rst
 create mode 100644 include/linux/bpf_oom.h
 create mode 100644 kernel/bpf/preload/bpf_preload_reactive_systemd_oomd.c
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/.gitignore
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/Makefile
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/README
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.bpf.c
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.h
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.lskel-big-endian.h
 create mode 100644 kernel/bpf/preload/oom/reactive-systemd-oomd/oomd.lskel-little-endian.h
 create mode 100644 mm/bpf_oom.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/memory_holder.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_neg.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oomd.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_dual_mode.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_sleepable.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oomd.c


base-commit: c846c98451b96c2e3f0e7f792f7b3424b3b03479
-- 
2.56.1.987.g2ec0ab4260-goog
