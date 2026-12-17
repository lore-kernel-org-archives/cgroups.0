Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550378;
	b=dS70fWZzEhGRqyEiekU4bWkSkd5P6Cn8wO1rhh1uFm9RZnn6J/rFYNVoh9Ez4XUjYYNq
	 QgcJ8yLEfEMjvNiFvVtTho5gDzDilt+5nuX3DfXuxST1c0g3cyb+H1U8AH/s0qLVO+++R
	 1GeS7QOmsveZAxw+qZF9rBBXLSsdcfRvWxJ/wKE6h+pxXfXLu+K480LM/7ZN/nOaI1uM8
	 r6ya7Gu6T5OCBnTZYmqKGG5c/j0cHmm1noMco2IHUz1GMFZG19NpG5hRV4FUoiPhKEtQL
	 YNUccq2FfSzGKeOH+vjagketT3rJxKcGmgrgjQaZTwpAK4wbSqoqJcIM6PgEPgzjnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Gv1h9v+zbCO7pg9QzNEDkUAfHEzqbN7fhJ1fposjOnE=;
	b=nJh8ELWZr+IlonWu9EgD7WkiVSQrzSYQ+NFGA0Zgxd75eYRivPcS2+AUgQ00JhIEptOL
	 ZL9W36ZmuMPHoYuk1r9mNZXD2zGIemUp2JGE5fB/xryjQoyU507/hZHCBVY20YB6YFnvo
	 xdqJoFsCdj1E5XQ52hI0ayizy8VDsvsSX2vIPF/pQFPTER3GpW5sk2KjhsTggCcLS+o73
	 43VJCshXbobawJg5NqV1X5B2nfCxWeu8IpGIzpV47Rgpt5w+qpRzsfQb0iahj6Z118yZm
	 AQYMqqdCipmOlx0jMd/wswN3xKcTaPdrIw+gKpNxzFMuyv8oLyP2G/WF6bJUSX/sA3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P52qEB5B;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC13606AF8A
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC13606AF8A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P52qEB5B
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e4dso2270679b6e.2
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550377; x=1798155177; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gv1h9v+zbCO7pg9QzNEDkUAfHEzqbN7fhJ1fposjOnE=;
        b=P52qEB5BxBdynE1SS3hwc2cWzIdSknT7xLLpCdUDqgx6aHeEsSCR71ECblJ41G15Ny
         EoPvSyrd9ZHJ2WXIk6RHttnclvnEyMDE+6Md76hgX3GUBPZS0gQvEg8ifUu+eBLSwgrv
         3oLtEOKQMBFvLsX10ZXIRv2cw8B2mNdHCa88fMU+9HnQOC0UrPTqEygguROh2eTBpCIG
         1KKLGiktyhBtZbTjpknvuHqgsZ/82roSDZ/oiAj8BEx5zIB64J0AvgEkbtARf31QMsRG
         zW0v7+XFvx6AcppZvYXJK9o0uLcQQD73mMXsK4mkJBKWxfsMcKycVIUVDa7qTKFn8e2S
         533w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550377; x=1798155177;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gv1h9v+zbCO7pg9QzNEDkUAfHEzqbN7fhJ1fposjOnE=;
        b=c5dTE/EgSzuVjPs6J6AMyo/c5CuAAaqiAo14cUXdCer9j6fWcOcG2ct4fQWhZZ4R9W
         TYSxqDqyQc5foYGvXWwIF0DDcK/n/gxzqJFi8t02aiP97jl1q8+T7GwOcLDm22o1Y8H1
         Qhw9I4ynF0DQu6NnOAbl7SI0pWz/uC9NX42/lZncHbh/S3RYyhCFfsG6tSXVq8PIKpw6
         Hz4wdwMxtbaz3bEHXs8gV+yzBg2nyax5rfUbis+NBsOK7XMWYuB6897OrIpMRk27xnCQ
         /dMCWiXuBlScOZ1kdnE83FaUbu0fhu0EfJU1k4C3/HLGPWz46RH4GJw5vOh6USuSRVzu
         mDpQ==
X-Forwarded-Encrypted: i=1; AL+hErHcEdNTZsySgaML21srxRFBtY8l57TeSSMyMrUS4VXY6EUOwEYsaVwId1Z3Df4tPLSFzIh/z7RR@vger.kernel.org
X-Gm-Message-State: AB4q+uHORX/JIh9GkK57H9QASNfQ8ygdXjfIwWEmYXL6eWtgZOq9+xDa
	OXf7cFrQQ6QslNTaPcTwOeDGILmdFAmCtKcFHWI+M7lIvfv6Xk2KYsV+OI4qnJdFrJiwvH75EZw
	r1BnPonjzvg==
X-Received: from ioms15.prod.google.com ([2002:a5d:928f:0:b0:9eb:7456:2e0d])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c3c8:b0:532:d9f5:1de6
 with SMTP id 5614622812f47-5827296a73emr2715894b6e.65.1797550376583; Thu, 17
 Dec 2026 15:32:56 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:57 -0800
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
Message-ID: <194f9f6395ce9543e504daeed8269fa296d6d493.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 28/36] mm, bpf: allow calling bpf_out_of_memory()
 from a PSI tracepoint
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

From: Roman Gushchin <roman.gushchin@linux.dev>

Register bpf_declare_oom_kfuncs on BPF_PROG_TYPE_TRACING with a
filter restricted to the btf_trace_psi_avgs_work_tp tracepoint.

psi_avgs_work() runs in workqueue context outside oom_lock, and because
bpf_out_of_memory() is KF_SLEEPABLE, tracepoint programs invoke it
asynchronously via a sleepable callback (such as bpf_task_work
or bpf_wq), avoiding any deadlock on oom_lock or avgs_lock.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series.

v3 -> v4:
- Registered directly on BPF_PROG_TYPE_TRACING with a tracing-only
  filter checking BPF_TRACE_RAW_TP and !prog->aux->dst_prog.
- Guarded with CONFIG_PSI && CONFIG_BPF_EVENTS and updated to
  btf_trace_psi_avgs_work_tp.

v3: https://lore.kernel.org/all/20260127024421.494929-16-roman.gushchin@linux.dev/
---
 mm/oom_kill.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 70e6e56bb2fa..90d6dc7dfa0b 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1450,6 +1450,35 @@ static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
 	.filter		= bpf_declare_oom_syscall_filter,
 };
 
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+BTF_ID_LIST_SINGLE(bpf_oom_trace_ids, typedef, btf_trace_psi_avgs_work_tp)
+
+static int bpf_declare_oom_tracing_filter(const struct bpf_prog *prog,
+					  u32 kfunc_id)
+{
+	if (!btf_id_set8_contains(&bpf_declare_oom_kfuncs, kfunc_id))
+		return 0;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (prog->type == BPF_PROG_TYPE_TRACING &&
+	    prog->expected_attach_type == BPF_TRACE_RAW_TP &&
+	    !prog->aux->dst_prog &&
+	    bpf_oom_trace_ids[0] &&
+	    prog->aux->attach_btf_id == bpf_oom_trace_ids[0])
+		return 0;
+
+	return -EACCES;
+}
+
+static const struct btf_kfunc_id_set bpf_declare_oom_tracing_kfunc_set = {
+	.owner		= THIS_MODULE,
+	.set		= &bpf_declare_oom_kfuncs,
+	.filter		= bpf_declare_oom_tracing_filter,
+};
+#endif /* CONFIG_PSI && CONFIG_BPF_EVENTS */
+
 static int __init bpf_oom_init(void)
 {
 	int err;
@@ -1468,6 +1497,15 @@ static int __init bpf_oom_init(void)
 		return err;
 	}
 
+#if defined(CONFIG_PSI) && defined(CONFIG_BPF_EVENTS)
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_TRACING,
+					&bpf_declare_oom_tracing_kfunc_set);
+	if (err) {
+		pr_warn("error while registering tracing bpf oom kfuncs: %d\n", err);
+		return err;
+	}
+#endif
+
 	return 0;
 }
 late_initcall(bpf_oom_init);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

