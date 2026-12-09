Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841184;
	b=Sn3dFHn3SA4wlqraOCUftglBGVcYv9ng62n82ccDAzk3V0m97MvtXHJfhDo1HrPsk6J3
	 orVHnjeQStX2ESmrg4nqXkuom+HmqLvEY6P47GavTwY64WNdC0Da10hMMILaApVZZU61p
	 3fN7LT/CD1Ja/xm9DjvZkOnxYnp0pjx6+DqYId9AQKGCsIClK7/IvDT7+jfGQt0Lzh6KQ
	 Nh9YDbzBDaqdqBToxIqWkB81qDMaEy5fI8T0Y2i+uM5mJI2UgiHkPSdI690sL8m89WWtO
	 MW8GC17DpqLPc+jPLmQ1bwX7yG8NwZJ5NKVTUeI186NcrUgcyRT8xHU5GNGD4t8hOQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QaVQAm/GrgXlBQPdAT0/W2++t67PJ1VA1aPGpmWeKhA=;
	b=Tgllo4sOY7kAWRuYbhXMaYfvrQ5iv3lyLLQaGIyA+Ud3+iW9eldtK4BN2qF1rB397sn9
	 RJJaAO608TzXcWBWXpQoFfqvosU5FIe4s5k+MelBYYE2+q3dp2BOHcFknazZzaad4xgnf
	 mOQ3NYT8IpGrAuu6MidK/OgY4MA5IRJK0R5Elek8lYh7NnizotBP13zWPhW22GU83nZiR
	 3RJ4Ce/mABmvBDVH+VXzgv7kCUOkCqDUHS6657JHpKkFrje78z1a3EfSsC8OHSH5Hw6cl
	 WBeidNjrrQrrrWxhTeRLy7i7GUpoIBWqFKuvr2bLr3BKAVsM5dwUeio/YYH3omQJB5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=loVKrNq3;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D828606A6B6
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D828606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=loVKrNq3
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cc89e86e4dso1615782b6e.2
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 10:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841183; x=1797445983; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaVQAm/GrgXlBQPdAT0/W2++t67PJ1VA1aPGpmWeKhA=;
        b=loVKrNq3NJQJYgSJ7RPHGHdQqaXKk/E7UHV1RU7iFVaSKn1gP058HysYSSPrSTPN0C
         fI7fOseWoXCYHgBQhsbak1iOFX2rzj2HpGdll/xQIjkRufhnu63BchEeraPZDn7JRlLd
         4EPMqnXOdZg3HeYAQQapcBrK7EBeZ9FF9z0WhzWrqlbK8YoJx+6g56EvC3wJa1J0Mpl4
         4xazleYsuk/enCjfPrDb+C8OJXS76wMn/HIYyRS5j2rosVG6KaNpjC9RvOS8Cy3ytQRc
         XCwlxCbLcK8SEdbhAE4lAwOzR/KRd5Li9/JriOmJIuRiqPp3efvFL4tkUQsI/9ANsinf
         pjbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841183; x=1797445983;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QaVQAm/GrgXlBQPdAT0/W2++t67PJ1VA1aPGpmWeKhA=;
        b=kFMdMXuEwa0Bv/c+8ZcR2V6TP9l+bxUYodPiIP+SZG3RHdRS8xYYJaoXDi/2f19/05
         eEPgyjMafV8anZ5/MV5MRjLofAlWp41OZPztjLlSXD0sRJvt68KMZgdD/IyEGz2z5YIZ
         mWPZDKNXGPKN5t02PJm84Xzu35bW+co6NsE98KxkBSwzgdQbQLIxva1n0VPlvDXIlAmo
         dxUT+/is3mSUVtIl2J4O2L91oRR7OHlw5gg0ofnXY1gsgc58Puy7zgqkV0LvwKdMkoje
         FPEwPy1JeSeJrHCMpa9jwgERWyL5/GvtehOZ3O4lNRmxObEdi9+ZlKVMEL8DfL9jvKxs
         +6KQ==
X-Forwarded-Encrypted: i=1; AL+hErGK9+k5j2La7q3CyfB5cZn+Q1Jou8Zd4bGXsO40OjWYdwFHoB0dQRIOq+4Xzp/VS+71KEw2idWZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEcef2bhD30TZnfb8+Xn9W7hltDnlmc5vtZ6Wwmg1DLlg4buGY6
	85aTedsGmzGvZDmaXerhnEfJeLnwGts6o+CMY+bDRV49FrTGgPOVILm7At8kpYJlDkPqGbvQn7g
	uF1cAERY7vg==
X-Received: from ilbdx13-n2.prod.google.com ([2002:a05:6e02:420d:20b0:522:f1fe:e456])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:191e:b0:572:82c4:55b5
 with SMTP id 5614622812f47-57f93e8ce86mr3021889b6e.33.1796841182875; Wed, 09
 Dec 2026 10:33:02 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:22 -0800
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
Message-ID: <20261209183232.2129429-4-bgardon@google.com>
Subject: [PATCH bpf-next v5 03/13] bpf: add is_kfunc_allowed() hook to struct bpf_verifier_ops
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

Add an optional is_kfunc_allowed() callback to struct bpf_verifier_ops
and invoke it from bpf_fetch_kfunc_arg_meta() after standard BTF kfunc
checks pass.

For sleepable programs, mark dual-mode sleepable kfuncs
(bpf_dynptr_from_file, bpf_arena_alloc_pages, bpf_arena_free_pages)
with KF_SLEEPABLE in the flags passed to the callback so verifier ops
implementations restricting sleepable kfuncs cannot be bypassed by
dual-mode kfuncs.

This lets struct_ops program types with restrictive locking contexts
(such as bpf_oom_ops running under oom_lock with page faults disabled)
enforce an explicit sleepable kfunc allowlist.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 include/linux/bpf.h   |  3 +++
 kernel/bpf/verifier.c | 23 +++++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index b0efd2d4b3ea..496cdf356c53 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1255,6 +1255,9 @@ struct bpf_verifier_ops {
 	int (*btf_struct_access)(struct bpf_verifier_log *log,
 				 const struct bpf_reg_state *reg,
 				 int off, int size);
+	bool (*is_kfunc_allowed)(const struct bpf_prog *prog,
+				 const struct btf *btf, u32 kfunc_id,
+				 u32 kfunc_flags);
 };
 
 struct bpf_prog_offload_ops {
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 6e7c5a7b2018..7632f017573f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -15929,6 +15929,16 @@ static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env)
 	}
 }
 
+static bool is_kfunc_dual_mode_sleepable(const struct btf *btf, u32 kfunc_id)
+{
+	if (btf_is_module(btf))
+		return false;
+
+	return kfunc_id == special_kfunc_list[KF_bpf_dynptr_from_file] ||
+	       kfunc_id == special_kfunc_list[KF_bpf_arena_alloc_pages] ||
+	       kfunc_id == special_kfunc_list[KF_bpf_arena_free_pages];
+}
+
 int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 			     s32 func_id,
 			     s16 offset,
@@ -15951,6 +15961,19 @@ int bpf_fetch_kfunc_arg_meta(struct bpf_verifier_env *env,
 	if (!kfunc.flags || !btf_kfunc_is_allowed(kfunc.btf, kfunc.id, env->prog))
 		return -EACCES;
 
+	if (env->ops->is_kfunc_allowed) {
+		u32 flags = *kfunc.flags;
+
+		if ((env->prog->sleepable ||
+		     (env->cur_state && in_sleepable(env))) &&
+		    is_kfunc_dual_mode_sleepable(kfunc.btf, kfunc.id))
+			flags |= KF_SLEEPABLE;
+
+		if (!env->ops->is_kfunc_allowed(env->prog, kfunc.btf, kfunc.id,
+						flags))
+			return -EACCES;
+	}
+
 	meta->kfunc_flags = *kfunc.flags;
 
 	/* Only support release referenced argument passed by register */
-- 
2.56.1.987.g2ec0ab4260-goog

