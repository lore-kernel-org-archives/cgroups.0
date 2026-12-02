Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245460;
	b=dFnAMZz449vol/j++y7ecrBS2lQwHCawfawAt5WOikq24of3ZHFRCWpzssM5YArChMrz
	 QOAYu/8WGFXLL7SRI7MZpY8KaO+Vpv3ofErrb1GoX+kEYHIEAsEDI8HnfXTk4lXTiFNtM
	 dQc0St3wyONST1MbaMrRaHUDnnsYTdhmejRyquOKHi/lRvj6znX2QfWUod9Q0SV/g0/r1
	 6dkDdBQVT54eXgqny8vV2z/nxIXC3qNjzBBsVTRCg50P1l2QvCmqVnCdVBVheXCZV6puL
	 G/c982p48Eg6yviJEmVgt7iWA220AGLB3ba4Dr37AdldNeI1SLtuCF6TOdaO/zVNglg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QNZI17mDOdo6WEUcc15Rhg+NFlB7qgT8+Ggv1+EHWxI=;
	b=DpeLwX7lWc6IF5p1eDzzoLjP3P8dYDoSMLig7wxb0c8kt5yAkxyFC1emwES2woL77fOP
	 5cWWwAK6coXPMd/71trigRLxYz+nw9RwHbokefCGnMYVi2nNlTsRwcP+OpLf5haZhH0U3
	 cdfj1r539KEWghh0SXVSNUToYmlsXp2acZbujVTCli+1SuC9WDiM/uferxBIyyFLCMf4j
	 l/fFgkjJWlcJwZfxc9lRsGqch/lTTMw/2SWMaI92uZl6O15PUcZ633kWvabwmrysz5b0D
	 y28Nv/FXbLmV+yDolgLNIQXxDtub5mp+Aq2Cc7ryTu385TGicuIp3ja4VMjBSfhg78Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cC7gkZJ9;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494D3606A32C
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 21:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494D3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cC7gkZJ9
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4a7de733fa9so14020837b6e.3
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 13:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245459; x=1796850259; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNZI17mDOdo6WEUcc15Rhg+NFlB7qgT8+Ggv1+EHWxI=;
        b=cC7gkZJ9LjQZ0H+V/Smt2LXGQsd+UEvKq9AlBnM0q64y7hYl9vpyROyUnxV4OySP01
         NqU9PmqhnSHTNTpY3Zo9CbNCCSvEbLBa0+Dl5EhcQsY3jtV25zcyppmghBgQQK4NAcHI
         +fP2Zd58OniIo+GeFl1hznM6dTBUTbIzqdOH6m3kPbbRNTT3IFb438WG0FMiqkkxb7HU
         cUto91hc+huSicwaUN/AJkecnWBb+t7xUW7HapIOPi8ufzz5PXYjp+N2CqpqWct/AzPo
         2PNu4fTjxgZzigkPR/uHcmKcPzuEoYAjQ/V/P/9XV5RO6AGayJodyDGmA79VXd07WNLR
         N5aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245459; x=1796850259;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNZI17mDOdo6WEUcc15Rhg+NFlB7qgT8+Ggv1+EHWxI=;
        b=P+HY54BbtmIcP3DmN/I3JTppFr0XZtRuAx4kFZaUC6621wwxMMB4uwqpqTrHEPUqt8
         YyFZEJ3ZoutrqnomnxIw+a9qQJeMo0TURUMySOFkZWAJ/lBwuLZYiWVLPwj5FJDP1s2/
         a3HL5lPxmC9WXSAUDnClcyIWZVLb3NUH4AJC3dLB683neYjjc/SdOA/eBpFgnUTCgmLd
         cQEgF0HwIAmAalvUpIzUMAEnCMm8Q81YXKtA/jBGrvPN170IfZTMaOXBc+dGGdE3pWCv
         BTy42xwIY8QDdoiOGNmsBahKvGzkTVPfYffe1TFiK+3Y2ryGXdYPsCETos2cV1tYBv1X
         999g==
X-Forwarded-Encrypted: i=1; AL+hErFgXMpahm9N3Xn4VrAhItFAZqA2yYf8Xer9q8IgNxaLkngaiQG0VveoUmTfTCHyDeMCAZ0I1ucC@vger.kernel.org
X-Gm-Message-State: APuU4Z/WT6TqX3cgF68NJ8LsebxWlMU63lwc0/Np6+kr/ce6NzEDg1NE
	whMDFzCevNCDqEGMDwum531F7Tzc/8oDZduENIGNHW7bu7w3qSRL48DSQyM3tywANzLeJjMQ8j7
	mJo+nKReY5Q==
X-Received: from iowb19.prod.google.com ([2002:a05:6602:14d3:b0:9c7:bd0f:3947])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1484:b0:4b3:7b31:8df7
 with SMTP id 5614622812f47-57a0a93091bmr44408406b6e.14.1796245458882; Wed, 02
 Dec 2026 13:04:18 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:50 -0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-1-bgardon@google.com>
Subject: [PATCH bpf-next v4 00/17] mm: BPF OOM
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
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Note: I am taking over this patch series from Roman Gushchin.

This series adds support for BPF OOM handling and proactive OOM prevention.

One might want this to:
1) Implement custom reactive OOM handling policies with smarter,
   application-specific victim selection.
2) Add greater NUMA awareness to task selection.
3) Create proactive OOM prevention policies, which terminate tasks before a
   kernel OOM is invoked, to preserve memory QoS.

This creates a generic cgroup struct_ops interface, which is invoked before the
kernel's OOM selector. A policy linked to the struct_ops can select which task
to terminate, or expand a memory cgroup's hard limit to resolve the OOM
non-destructively. Earlier proposals [1] have augmented the in-kernel task
badness heuristic, but this series goes farther, leaving policy entirely up to
the BPF program.

Past attempts to standardize a single memory-cgroup-aware OOM policy [2] have
shown that selection depends heavily on workloads and cgroup hierarchy layout.
A BPF interface will provide flexibility while keeping the kernel OOM
handler as a relatively simple and reliable fallback.

To prevent OOMs in the first place, PSI-driven userspace daemons such as
oomd [3] and systemd-oomd [4] terminate processes before thrashing or hard
stalls, while leaving the kernel OOM handler as a last resort. Moving some of
that logic into BPF avoids deploying and monitoring a separate privileged
daemon that must itself survive severe memory pressure. It also unifies OOM
accounting and logging, and gives policies direct access to kernel memcg and
task state.

Series Overview
---------------

- Patch 1: Preparation: mark struct oom_control::memcg as
  TRUSTED_OR_NULL in the BPF verifier.
- Patches 2-5: Reactive BPF OOM infrastructure: CGROUP_OOM_OPS
  struct_ops, bpf_oom_kill_process(), bpf_out_of_memory(), and
  cgroup hierarchy handling selftest.
- Patches 6-10: PSI integration: psi_avgs_work_tp tracepoint,
  psi_group::cgroup_id, allowing bpf_out_of_memory() from
  tp_btf/psi_avgs_work_tp, and PSI selftest.
- Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
- Patches 12-14: Allow proactive BPF policies to directly terminate chosen
  tasks without falling back to select_bad_process().
  This complements bpf_out_of_memory(), which runs the full
  out_of_memory() path and delegates selection to attached bpf_oom_ops
  handlers or the in-kernel selection algorithm.
- Patches 15-16: Allow OOM handlers to resolve memcg OOMs by raising memory.max,
  as suggested by Michal Hocko.
- Patch 17: Documentation/bpf/bpf_oom.rst                      | 138 ++++++++
 Documentation/bpf/index.rst                        |   1 +
 MAINTAINERS                                        |   4 +
 include/linux/bpf-cgroup-defs.h                    |   1 +
 include/linux/bpf-cgroup.h                         |  16 +-
 include/linux/bpf.h                                |   1 +
 include/linux/bpf_oom.h                            |  44 +++
 include/linux/memcontrol.h                         |  27 ++
 include/linux/oom.h                                |  39 +++
 include/linux/psi_types.h                          |   6 +
 include/trace/events/psi.h                         |  19 ++
 kernel/bpf/cgroup.c                                |   1 +
 kernel/bpf/verifier.c                              |   5 +
 kernel/sched/psi.c                                 |   7 +
 mm/Makefile                                        |   3 +
 mm/bpf_memcontrol.c                                |  24 ++
 mm/bpf_oom.c                                       | 187 +++++++++++
 mm/memcontrol-v1.c                                 |  16 +
 mm/memcontrol-v1.h                                 |   6 +
 mm/memcontrol.c                                    |  38 +++
 mm/oom_kill.c                                      | 313 ++++++++++++++++++-
 tools/testing/selftests/bpf/config                 |   1 +
 .../selftests/bpf/prog_tests/memory_holder.h       | 158 ++++++++++
 tools/testing/selftests/bpf/prog_tests/test_oom.c  | 218 +++++++++++++
 .../selftests/bpf/prog_tests/test_oom_kfunc_neg.c  |  79 +++++
 .../bpf/prog_tests/test_oom_proactive_kill.c       | 119 +++++++
 .../selftests/bpf/prog_tests/test_oom_raise_max.c  | 135 ++++++++
 tools/testing/selftests/bpf/prog_tests/test_oomd.c | 274 ++++++++++++++++
 tools/testing/selftests/bpf/prog_tests/test_psi.c  | 107 +++++++
 tools/testing/selftests/bpf/progs/test_oom.c       | 132 ++++++++
 .../selftests/bpf/progs/test_oom_fail_ops_oom.c    |  21 ++
 .../bpf/progs/test_oom_fail_ops_proactive.c        |  23 ++
 .../selftests/bpf/progs/test_oom_fail_syscall.c    |  15 +
 .../selftests/bpf/progs/test_oom_proactive_kill.c  |  46 +++
 .../selftests/bpf/progs/test_oom_proactive_kill.h  |  12 +
 .../selftests/bpf/progs/test_oom_raise_max.c       |  55 ++++
 .../selftests/bpf/progs/test_oom_raise_max.h       |  10 +
 tools/testing/selftests/bpf/progs/test_oomd.c      | 346 +++++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_oomd.h      |  33 ++
 tools/testing/selftests/bpf/progs/test_psi.c       |  88 ++++++
 40 files changed, 2760 insertions(+), 8 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

