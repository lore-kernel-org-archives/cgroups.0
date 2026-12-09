Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841182;
	b=ttDIXMBRnf6WMAS56zr8f5DFgkeRrMzbh+E9ys13oYWahGl74CEpvDuj3K5E36STn52R
	 vtEW3nmklivFY+FLnWC8gTEl62eAwRXbyETfwwfWhEW1Md/GiBpaJ4ydK3yDMX2iTmrak
	 2GP7lY8CJutYGd5TblfN+vkXWQ4lmQ6W6TTAc86MjlKSWL2Cw1VOps2xIlVyjV6Xz37Dp
	 XU9nLjbcVsmzRYFrQ8FdEW497+rJqYsNyd1EgTAhJyHWcFGfBHGOopEXoseH/Ni6uWFSm
	 cp3xpjiY0D3mXDVFI9posOEQryA5DXUMe45UNVXHhuSzZa7wf6bUOrwfa0ePiZj3EfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/4gnpmvYH9ihu16MR8x9oO90iOe2EadurprKKwmpNi8=;
	b=aLKAIw144acujwHqHM1Yb1YPVBc37gqd0io86c5qPJ89cQ81WVJ1rYp4ymaQrK5N+QG/
	 TyM4Uwei+BqEd+swDK8Lf7wKgkIjSzLvbarqijP8WmgIm37qHDQk5Vp85fTLXN0/b9wEN
	 7gtBGSPt0/7yLoM5Qe9f9tZUNHNtKrra6mm/rInfQqaXTx6guCEuHAQORWagF5OJDZmeK
	 eHwpGfzncP7VdBNkGH7YCuLYmsovITAzEnEzmNAUTu2LTwYShVxJ0z2f9kvN06HpJG0Se
	 KNk8VV53BwCwP3H/xgHtXfRM4JgSaNehZ8dKf/e51al5NH2mIBgGh+UNxThxinszLKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LjQMxXzC;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E975E606A33B
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E975E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LjQMxXzC
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4ab90cdf747so133592fac.1
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 10:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841181; x=1797445981; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4gnpmvYH9ihu16MR8x9oO90iOe2EadurprKKwmpNi8=;
        b=LjQMxXzCcy/i1tYVHO/RUFFb5j5EuJG0CepEqoSH7Qa/9yARdXxnQzdvJSPEKFCQfR
         fO7n0GpSDI9wCmgk+8udo495+LoKMQ2uhSJVT4eEvxwgyuLwji7pEGpYi+oNazVCACQP
         FDg6zSMQGaPjIhFSPpVQITOmOwhubvud25F4/Qh7Cg8omXkLF9VZlJ9+1AtLY6pk/oG1
         AXtu6bFHDlDSwN33ecZv8yhuIMX4gNtUtlEQf5GBIZt7xMIkIF9D5Eqmqg41rgEphJcc
         5wBJEroa2rs0+MC+7iCcicBelUV3UUj6thQw03JVbnEhFPuDktCIUG6lC+cloMWq9ycI
         6M/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841181; x=1797445981;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4gnpmvYH9ihu16MR8x9oO90iOe2EadurprKKwmpNi8=;
        b=P71yfhgsnb9b6EVJkSzGNZJIYjCP9eK6J5Hyfl5WypJLvH+11YMgr0Lad1r3GRI0gB
         hBCXiaHUW2QEht4pEGrmB+pv2RiXsF3wY6smKfjBwtsiVHah7KdNUHgUcX1q+pcDJsGB
         +564RODw9NQlOmn1nouUn/HoNPfictDCZgeGY/vv/W5q9TvwNOuVG742pheK/nyicSXG
         b3ss9rRkM/CzhOBWcKPBalBYsoDyg2qON8NHT0JVTDwyQ3Ey764Q+cZrIZnN7jvuQaYT
         DRWhachYPxojNAyaEzRjJHUhMzny/JMseVlf/LaDhfXtfF9YbwzMJCGVwmMGayhq1xbz
         ZeIw==
X-Forwarded-Encrypted: i=1; AL+hErFibLpn4D9qNRZ02wp3BXd7QqdPXc6vw3mcI0OyiBQQIoKY6Ya9onP7ZTBoVH7BIkW3d3CxSecf@vger.kernel.org
X-Gm-Message-State: AB4q+uGhW5cLPVSGmxVz6dUWgbfDnv2F3VvCt9swnDfFCHUNbcawMr3I
	TupqmBlsdOSBe5NGpHv5lRoscAa8ij3xGS6XkoNb8TlRYYjiL3cbc4d5cjPXfaI8mmHGqjTJM2d
	diQuGWFHTAw==
X-Received: from ioi21-n1.prod.google.com ([2002:a05:6602:c655:10b0:9cb:41b6:2064])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:e88:b0:4b8:4703:db97
 with SMTP id 5614622812f47-57faafde764mr229168b6e.32.1796841180527; Wed, 09
 Dec 2026 10:33:00 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:20 -0800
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
Message-ID: <20261209183232.2129429-2-bgardon@google.com>
Subject: [PATCH bpf-next v5 01/13] bpf: mark struct oom_control's memcg field
 as TRUSTED_OR_NULL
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
	linux-kernel@vger.kernel.org, Matt Bobrowski <mattbobrowski@google.com>, 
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
index 8021afe783b6..6e7c5a7b2018 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -6978,6 +6978,10 @@ BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct) {
 	struct file *vm_file;
 };
 
+BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control) {
+	struct mem_cgroup *memcg;
+};
+
 static bool type_is_rcu(struct bpf_verifier_env *env,
 			struct bpf_reg_state *reg,
 			const char *field_name, u32 btf_id)
@@ -7025,6 +7029,7 @@ static bool type_is_trusted_or_null(struct bpf_verifier_env *env,
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct dentry));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct linux_binprm));
 	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct vm_area_struct));
+	BTF_TYPE_EMIT(BTF_TYPE_SAFE_TRUSTED_OR_NULL(struct oom_control));
 
 	return btf_nested_type_is_trusted(&env->log, reg, field_name, btf_id,
 					  "__safe_trusted_or_null");
-- 
2.56.1.987.g2ec0ab4260-goog

