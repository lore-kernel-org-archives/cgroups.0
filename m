Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245474;
	b=k7tqUocyA/EyhqDKeshA1o0E+VG6iz4/cEL7KLPpGycqLIq/6brZxG4biqXbISj3i8Yq
	 stU0q2wLdbJM1t3JGumeIO6w38QgFhfTP+gbMyVD0MQH85Xx9J1FpuvWRGivN/gTw2psV
	 HipKl0uYTp0vhDVsiTudnIncuDHkAZLqMbxtC755a4V49F6kq0eaIpGzmOy8Qeu8cdElC
	 FsBnRXvPuZiNw9iMti1+hy/fzOClAZR5kSaPFabltRsb5WqIvklRiOHA5Weyv2pgVjkfj
	 xPzJlOKIOGQ+CLa4rlznj9zapvEhItmnA2oqY3Px2ppcV9YQjPrQI3N4BwsP7cNNCrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ROsuQWvD89TP4t5E0z/wu3SpxhoGooS8RpB5oiH+U7U=;
	b=Sak6l8O04l4G5pCVeI20APs6DXM/856XnxzEiX1wEtxkBWUf5G3LwqsNt1YujIe7579N
	 x6k1QinPMr2Ao3oyVrxw8/L7D3btOPdFqUiwjLFYaP5P0Su8/8R0HxvzykjZMBT6vthmq
	 3C5TxXJr1CzpVWsRtyDWjD0LIyjM06JVsgKqPu28DaaO3oC7WW1a8bUC9ZEY5IYs5rZJS
	 mGZhz29XFUkB0Jj8qkey6Lk9S2kB9cH5lO/2QQ8M0wP3v23KEzJjGz6SYc0qIwAVQ53Qd
	 p0flWYDkKZ+evIfxfCb7BQ4cVFNDfR3i68JXde03ure5o0m6ujdECn0i0SjC7xRA8fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pwCo6s0J;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71FD606A696
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 21:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71FD606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pwCo6s0J
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-571bc0b66d7so12263701b6e.3
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 13:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245473; x=1796850273; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ROsuQWvD89TP4t5E0z/wu3SpxhoGooS8RpB5oiH+U7U=;
        b=pwCo6s0Ja0HLPNf3Gfpc207BJu32Rz4kWtSVrhjFHlgHfK2FuGIU5HOibP50yvUvO7
         nszSNdIPoUYv87vFF0zqPRssk8hyaNSmfrwzKEcNlDa1jwZszEcb0dGcnhz117jdMCuH
         sa503vJ6YdltISfpsppRkdRM/0VZH8AYhwn7LhCbQ0zFY6eUARPZ6Esv5FsO6X853oLn
         pz4pAMT/ZAEiV8QOAIJI3FK+wOaHrGZwx2vl4d0Wln6SNCeqnMDop1iHWATnCX7Cdtzo
         3y8cL40AWEsMFYOLjXK1rVUXn8SkratqW1RfPPLBPKxLzgc8SQJh2ldJG93m/AJMLyVc
         DPtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245473; x=1796850273;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROsuQWvD89TP4t5E0z/wu3SpxhoGooS8RpB5oiH+U7U=;
        b=cKsS3LbJOIRHjkBI+BZZhZVDmdylAfuuCT1AaJ7b/7W6rHgsZXG9nRqddGXSjyQuno
         jk+1RAR1QzIjBovQg9LP95d1lAwvNRfU3cuq7kDKZ4mrfVABBCOiOYH0TA4jHjaWGDKd
         8mswdTN2aK82C79NlG8IHreNhohF1+mUhWOr+jt6MKLer6QR0azu3qKjkYUQ2dtbYxF9
         WXPW3Dl/8pmA01+DU0PPLlpKVRUre97aSSl+tJ8Y9qTBpIXhpLMCMHlsuIzyPZgVoLhJ
         1uAbTlFDlxoFTVHkOF0WCajVBb0psRfDkO02dFldcsVbM0TV6M9vZZ8MIN0qFn/ZHrFs
         GsCA==
X-Forwarded-Encrypted: i=1; AL+hErHrHv6kyQB4juCc1f79MZwf11V846AYFns6eU2sKWoe8c4qqX8gQgnpCZPTRy1wclELpBWAstcm@vger.kernel.org
X-Gm-Message-State: APuU4Z9C+wV66dCPopoKD6116PujatDhfKsfgZjm6IGX/PiSH7krWNrH
	Ej01TpkfKzQUGTHPYF6rUbpoIW78T0W1gf/o2RL2BFOKEIOaicWXKQTKqM57kacWUkYzPlXtS3X
	Tg31T28j4xg==
X-Received: from iouw26.prod.google.com ([2002:a05:6602:35a:b0:9c7:75ad:5e83])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f2c:b0:4d6:90f4:48b4
 with SMTP id 5614622812f47-57a0cae5223mr43070255b6e.54.1796245472534; Wed, 02
 Dec 2026 13:04:32 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:58 -0800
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
Message-ID: <20261202210415.517651-9-bgardon@google.com>
Subject: [PATCH bpf-next v4 08/17] mm, bpf: allow calling bpf_out_of_memory()
 from a PSI tracepoint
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
	Ben Gardon <bgardon@google.com>, Michal Hocko <mhocko@suse.com>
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
v3 -> v4:
- Registered directly on BPF_PROG_TYPE_TRACING with a tracing-only
  filter checking BPF_TRACE_RAW_TP and !prog->aux->dst_prog.
- Guarded with CONFIG_PSI && CONFIG_BPF_EVENTS and updated to
  btf_trace_psi_avgs_work_tp.

v3: https://lore.kernel.org/all/20260127024421.494929-16-roman.gushchin@linux.dev/

 mm/oom_kill.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 9b5df00f98ab..21b88332a46a 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -1420,6 +1420,32 @@ static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
 	.set		= &bpf_declare_oom_kfuncs,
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
@@ -1438,6 +1464,15 @@ static int __init bpf_oom_init(void)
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
2.56.1.911.g883d8bcb20-goog

