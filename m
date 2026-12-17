Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550345;
	b=PnCSsioNFNb773pysBHTg5SwxKb8I9f7Ic2nCuInpcN9XgqWYV+aO3VAGm8Le4SaM9PH
	 SH/CH79mXCfIRZjWe3llEjbA+TUWw69Dg4rNJTBgHdg8Svm43KmRM/P7fW6i7PQ/kIfHA
	 FQrYC8df6H6B/i4817N/OH2XpGkO82gPhCVIVyYMsDE1oxqhObAA/0vWAEGcWzmo8uL14
	 S6aOkLvz5nWP90X7BaCpFobUqUELEBd7PLyj/H+6vvwnVLVD2wrLy9dG8I6Mjdf2PyEn9
	 tfAWSUv7oXMUWOSH8dT6Ml+iOrnYhI3Cju9BTgY+6TFyhkwRWhwSMmAZqbZdHlaBEUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CCcQpcsOjylmvFLchWfHRRIGpxo+ZG/w9H8ZHFTfWG8=;
	b=ObAgU4Mdn5AhdQc73V87GUi7tzJpD2wMeMVypeQn9v7mXCzJ2Gek4PCfg99rkUjn1+DT
	 /EbwFVNDF1qvl7mHYb806n/lzqZWWWfgNF6+AdW0XV5Nj+TvtAh2D0Rd7Zq2SKX6emaPL
	 JyV3QYT5O+mJrnKs5tYQxo5BToZKIa3CdvoVMsUtaE9jrRofmqlc8ucCyoxidoL4/DM8v
	 cR4CuaGeqMRUQI/uAT5n0JveDC348sWfyIWmavoGfL44//QNj74LEpvIZ1hpy0V73BDxg
	 KHwP/Sw9GMjiJw+NDsDQzBS2gg4RswIAImPGv+6uBtQe8SpK8d6nvgAmXFvu1jBdVSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DK6MJiPW;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16A6606A695
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F16A6606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DK6MJiPW
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4fb73e868aaso1914943b6e.0
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550344; x=1798155144; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CCcQpcsOjylmvFLchWfHRRIGpxo+ZG/w9H8ZHFTfWG8=;
        b=DK6MJiPWrlrlxyde+ipGTZjuY6OLUAz6Y21Y6yr0Ceyui2iDEuqQItFVKMQnQx90vM
         8PdtAWOxIDUpaAaQTCv9XA00VzWhI2hXESp2INsg0fUsL7AQWhR4UhulwScHd9RdqQsF
         xexPK9HF6l+H9y3bn5Az0MeQ/uNKXcPxaBHAHuDy9MtAW7nyWShUf+50Ooyyn37rcqIm
         1EjUfBGdYTt2SVqO19klC0SJTC3fp6rNTWRvxkLArn6X4YuKA+qQuY/zx6bLMq9siOsV
         2raBDqAI8tXmFU9GahWXhyjQ+V2hIB4hdNkeI+gknhCkJoE0dyO6EgKfbo+xCjLqRXGt
         dqZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550344; x=1798155144;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CCcQpcsOjylmvFLchWfHRRIGpxo+ZG/w9H8ZHFTfWG8=;
        b=gX/FUqGSFVSRPZxwjDWCT7SPAMqPIWbPXWIWrHDO7Nhi9mvnHvDDgFR6ldOB2bEFkd
         8YyHidY1BdszJntFDUYk8GxNDah91JtP5ieBo4Y/e2/MnUV4pUtb+kjRWD53fknt1nhn
         LFMzk0+OBOO+CVaQGCnjnuj1/U1wFoRzc3m84HBhiPmuYCMLV1zYm+hMXjCMvW2a7WFL
         9vDtrf7MM3YK0tQTwt/t8bciG8rFf206cQyPnvhI1tfQeymMoPzTVydYl0WuTd7c0i7a
         WjVzj44jQuMEgbNLPJjv9cxKKKpiPRl0IQWfN1tW4MsghZUwogLJhf4iTvA4yg9ib6sm
         m8cg==
X-Forwarded-Encrypted: i=1; AL+hErFpLqrAU9aenrutvdrWc+Fnn6qT6MUYeutT9H5klsgtvdL8B3X/88lALfOtrNCUXr3l08gGJZGf@vger.kernel.org
X-Gm-Message-State: AB4q+uECKzl/8HqSdXUFTXHgyJmglyyTwdi7XYt+lJTi1A0MQnRuQLBb
	6irHokljt0S7KhmiWNsiwOwkyFpS6JBxZ0fX7RecHDZtvA8WlxOGsQeFZPW3AflmUoVtTqYM0Bp
	a8a4eRc3C4g==
X-Received: from iouo10.prod.google.com ([2002:a05:6602:124a:b0:9cb:8099:40ad])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c1cc:b0:4e6:db9c:9a7c
 with SMTP id 5614622812f47-58272969fd1mr2793188b6e.63.1797550343558; Thu, 17
 Dec 2026 15:32:23 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:31 -0800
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
Message-ID: <81cebb84191db784e6c6a5323acadb58a79236d6.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 02/36] bpf: fix -Wunused-value warning in
 register_bpf_struct_ops() stub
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

When CONFIG_BPF_JIT is disabled, the register_bpf_struct_ops() stub
macro casts st_ops to (void *) instead of (void), causing GCC to emit
-Wunused-value ("statement with no effect") under W=1 when a built-in
caller invokes register_bpf_struct_ops() on a !CONFIG_BPF_JIT config
(such as nios2-allmodconfig).

Cast to (void) to silence the warning.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203132803.GZKi3lWU-lkp@intel.com/
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New prep patch fixing W=1 -Wunused-value warning on !CONFIG_BPF_JIT
  configs such as nios2-allmodconfig (kernel test robot).
---
 include/linux/bpf.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2b2d7df14575..5778967a8758 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2544,7 +2544,7 @@ int bpf_struct_ops_desc_init(struct bpf_struct_ops_desc *st_ops_desc,
 void bpf_map_struct_ops_info_fill(struct bpf_map_info *info, struct bpf_map *map);
 void bpf_struct_ops_desc_release(struct bpf_struct_ops_desc *st_ops_desc);
 #else
-#define register_bpf_struct_ops(st_ops, type) ({ (void *)(st_ops); 0; })
+#define register_bpf_struct_ops(st_ops, type) ({ (void)(st_ops); 0; })
 static inline bool bpf_try_module_get(const void *data, struct module *owner)
 {
 	return try_module_get(owner);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

