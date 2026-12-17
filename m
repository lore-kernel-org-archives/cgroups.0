Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550343;
	b=oJofJ8Sq3bE/9HIUUKIsq0EhpGhXEiQS9S4xMJwHLWB/2mis6Q8YSWpvKhYxyOGHlRtK
	 CGn3i8saqPvzS48M0aGWU46QLUCAxnNNfFnQr/v8qEm9pAwddGuSihM1mKFVxcYvIt2W4
	 gIfrQUrHMsjFF0hLuRlPmR0kZnBh8WoBgQ7KwR24VbW7QC/FfKTEwPIDgBctCzl9mZ0oS
	 MvIlnX8RN+nB2AUN4Oz63vzj1IkmlT3xxoVR0aHrYdVffQ55xDDbygecOKf8mTMXkDo5l
	 HDzffJT1eejzpkwZdQTW67XbEtuUKwtysSH5fJZT/wg+MokPa6xgbvQ4BX1hbCBHnHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=80YwD+wBDEWhIJzNlByCgOoZybRq/UCAkvsOpMK6pGI=;
	b=46So0oYSsgRK7gxNunm4/a5U37odqh9nTDlj4Zn+7P/WyfJbdwm4AQfC//Mb+JWj3Z+p
	 sTw/TKHWVggs0HOixq6MybeUFwodu7QFfsK5dPFhrCetvXrzuC0rVlgjp67TMInFCrSAE
	 pusQK0E5mHgWoFdTUKyUblElMcHiVs0pvquZ3nygHTipkBdPDXT2SolnycW/AKjqLm6sn
	 5r4uTNSWOj0pPwpr8AWPdhvrEdh9bPvoOlGYP3xXevQfKCi2tTgL2XLQ3bIz8a6ATsukP
	 sF4e7nr4bXaa8Et7Mw8jPwIgsbuMXyHOTOW9YhAG1ysuFO7Fz/h8nMT7YaHGx3Dfyvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P1jJyafG;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8145C606A332
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8145C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P1jJyafG
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862b2e1885cso1786495a34.3
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550342; x=1798155142; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80YwD+wBDEWhIJzNlByCgOoZybRq/UCAkvsOpMK6pGI=;
        b=P1jJyafGvjsv7mGKVbdSKMcT2yrHwqYlsX8zkh2dYl5RLJ9abHalaNzAUfSb48zY6F
         Aol6CODwmC77h5OYkVUfxoYR63yQ0LuVueCFsNJHVCEUanoN34B3FtRjk2f2G5A0fWZ5
         8IjrfaHgyeNHxVvh20UqURoER1BoyCezvBYV9Ov0YhSpMrEs9PQuS8JQ34vAoAuKT8nK
         ae78Fed9w3OjGXLzqfVrr/M1v9gpEtBLLp65WSrxV8ijmcMGl7vio3etjKqvf6aH7FVI
         /GDzkyPa4Fsux3tDvSvuZBW8bkyoV6BL3c10p2uxxRcMZCbT5VNxM6jWimOcX2H+hV8d
         j5CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550342; x=1798155142;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80YwD+wBDEWhIJzNlByCgOoZybRq/UCAkvsOpMK6pGI=;
        b=wK8gPcaMcuVNqfCCWLgAVFB0ICUpiikHuzmwTYoFblYQZGHYMRQwGgFzoHH0RSNNTz
         LOYDda8cI6f9TfKC0QHjCZYJWy4yM5QAq+pxyUG0kGEHfSefPAy30os6yR7puy877kn9
         cCajnA8nSNK0qQJZoZTYTc2DCogQLCPnzWLAB6Ko+3KhJxQVA6SeXkXEKtpEnAeWIKB7
         I552CFLEbCmQuher0cDgx5X/dnLuzoSsAgdZ832Ep3funOkBf8neCrJ7gn+CHSF/Rj+O
         4L5sOR8SIGJoewwXI5X0dtkkIEqWRtb+vsymm+ypgv0pESDvvVkrLFok+TYHOi5otOwy
         oTZQ==
X-Forwarded-Encrypted: i=1; AL+hErGPFlWF74sdQfpHXE7JmlcqS+LCOuUNyAqE0puOmWi7idCGMaR7yMw4oJyYpITfkKn/vi2bgkuD@vger.kernel.org
X-Gm-Message-State: AB4q+uFK3M6nfviMz0OpGYVvqyZLa1mRL8aKNGlGELDVFvFGYmnVtO+y
	FKYMKHtJBEAr54ctVh0ekWXKp8HYcunv269CNifSFLD5kl6N85cLkik+g5By9/P2Z5vBF6CgFf8
	UbNODtM3BGA==
X-Received: from jabda8.prod.google.com ([2002:a05:6638:4a48:b0:624:7c64:5767])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:f05:b0:4e4:627a:e0a5
 with SMTP id 5614622812f47-582732bbd9cmr2808913b6e.40.1797550342225; Thu, 17
 Dec 2026 15:32:22 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:30 -0800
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
Message-ID: <ebf1e0d13a0f4347e927be434ff6fac4aa492122.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 01/36] bpf: mark struct oom_control's memcg field
 as TRUSTED_OR_NULL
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

Struct oom_control is used to describe the OOM context.
Its memcg field defines the scope of OOM: it's NULL for global
OOMs and a valid memcg pointer for memcg-scoped OOMs.
Teach bpf verifier to recognize it as trusted or NULL pointer.
It will provide the bpf OOM handler a trusted memcg pointer,
which for example is required for iterating the memcg's subtree.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Acked-by: Yafang Shao <laoar.shao@gmail.com>
Acked-by: Matt Bobrowski <mattbobrowski@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Fix commit message typo ("It's" -> "Its").

v3: https://lore.kernel.org/all/20260127024421.494929-6-roman.gushchin@linux.dev/
---
 kernel/bpf/verifier.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index cc2aa0391b43..81ad79307b77 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7109,6 +7109,10 @@ BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct) {
 	struct file *vm_file;
 };
 
+BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control) {
+	struct mem_cgroup *memcg;
+};
+
 static bool type_is_rcu(struct bpf_verifier_env *env,
 			struct bpf_reg_state *reg,
 			const char *field_name, u32 btf_id)
@@ -7156,6 +7160,7 @@ static bool type_is_trusted_or_null(struct bpf_verifier_env *env,
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct dentry));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct linux_binprm));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct));
+	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control));
 
 	return btf_nested_type_is_trusted(&env->log, reg, field_name, btf_id,
 					  "__safe_trusted_or_null");
-- 
2.98.0.rc1.299.g237ac43ce3-goog

