Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550364;
	b=38hZ3XpfY7gcqFilF+nqr23dXY4kkozylL4GRYgA4DFzPMtcQlF3uYB0pJ/S6UMGlc8I
	 7JnTSmtWuPmPURSOw1Ep4aUYsr6crCvC/NR4+I2kXRxylLPfXJxlS4Kp8TH40q0c8CDV2
	 1j1dlFarsM0Yknx5N8N17NFz0QDmy6HAK29BQ7K6wexgc6JqRFJedukReWdTrKAniP2JC
	 dO/+DQv3cS8deLd4USZ82fEY1FTs0RMcmgB1gaOgxsihHtmlvQ4o+13bRWQJIJNvPZ/Ru
	 eI4mwzauSkaqmSd2QKGEOGbFI4rencTDpmtYTW67gRsdOAUvwWPdGGgChEusu9Xw11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2h6kIh4T7rOSUUuraHBEOOsM/cr4hg47Lw2DhFLcgPs=;
	b=Q61ScnmUQwvXpephJx5M39yRGzPGxTONREFbG/NcSweD12bgSajm2erJIsUX+flWpSqv
	 zBrEXULHu/l5OQB4wFTqpljJ12WZfPa5WFrEh9JmlTYjtQwlsBzBJF4QuhiBvnbj5gjrs
	 6jlZ6jq18ULYE6KSjLp9TfSHYELoVNwXCteSOXcKlrr1Nporrp9xKf3A/ewPILKk4sBZ7
	 k0Q7r8FUWaVh3R+7YBRDXml3NHmkb/+j6l6SaXN06MTuitT5hmBP4mtsNUidb2ngrzlSl
	 BeTzoBogPmJjyaN4R/XFynnE1Wbs+9erEwFvQk2Hi2CXwcACiKEcVJ6uVxMftEtuRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LXUVZmJt;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D173D60A382F
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D173D60A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LXUVZmJt
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4eddb5e483fso1201544fac.2
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550362; x=1798155162; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2h6kIh4T7rOSUUuraHBEOOsM/cr4hg47Lw2DhFLcgPs=;
        b=LXUVZmJtMToYPwLARzkxr+ZzgJNnGg7RcGNCegzjJR20zk5wTrJ9LTqxjm+ex5tqB7
         DrtZSLGvedACYnbzSMyzF3RO+Zu0XYYi/To9/q703Kz9+qDGVBnPxdxX7xe4vBRVTnE/
         m4FeTSFMjTnCvM0JNsNxpdAgXwm0tKaW+tjIEZoWcvgyr1ZKL79MTrdhCiwXsq76PFiV
         IVNsAtfgWOAe4/ZChOhSIFEPpvHGI7o8bNiqaXRRwKo7jjRPJ1imhQ96cboaLyP8cTW/
         JFqPnZ0ARBnWQOZwVOKJWbG+bbtblt1RSN4BEeSQ3C4MIOh8j458B0D9tR+O9jk9SoK9
         v7qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550362; x=1798155162;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2h6kIh4T7rOSUUuraHBEOOsM/cr4hg47Lw2DhFLcgPs=;
        b=ydEDpIlkJvc9j9BEbzWeq9R6hxdB8MqoGtbFeD+Ks8W3JVWn8NjoGUEwTJm7i9hQwk
         g1tZAz+vWwMy7WVXj2KEgOYNsjIfl4Gmk2q7GgEcKOptwTyKkukNKVEYNUHvbydxPjSo
         A5DXPcI6QDPA0xdLucaxFIOpVKAA0JlJnCrQhpAnc6yOZzbfcYrsDSozc1kXqo0cNuEI
         YgDc95btUpqcVG9jdRcDH5KjM1XHDCQK0NKnAgH91HX1/W5g8CVI8DQ8wIZyuMEpio0E
         0zhfewUqxT+bbc+rpGph/epLR99SbrPgVgKvHbGxtuBoXbdPX0v7PcZx4tP5GYnolcjZ
         R1Xw==
X-Forwarded-Encrypted: i=1; AL+hErGdbbVGPPZImXqXT9CUqxr0HQRKvl++gJp54io1XBy3tfNgqVTMk/rhw9YJJ0TrffnnVH57Pikk@vger.kernel.org
X-Gm-Message-State: AB4q+uHP4BGpF7pBODOtLXZrgR1Y5slS9Qt+tuxb0W1Kstj5omNv/Cr7
	frbSKmL2RQqAD5yE3rBe3+zI0HShaDYCZzI4JD+5njirTaSrodeYvZbPr1SHrKdPMmem86Y93Qy
	Euh71KoHCsg==
X-Received: from jajj17-n2.prod.google.com ([2002:a05:6639:191:20b0:622:24d6:7d27])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:640a:b0:581:4c78:292b
 with SMTP id 5614622812f47-58272dacb32mr2925029b6e.25.1797550361573; Thu, 17
 Dec 2026 15:32:41 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:45 -0800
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
Message-ID: <7d08587213f818bb20bb0a7929fb2e151bfacf71.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 16/36] mm, oom: clamp oc->totalpages in constrained_alloc()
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

When out_of_memory() is invoked on a memcg whose memory.max is unlimited
(PAGE_COUNTER_MAX), mem_cgroup_get_max() returns LONG_MAX on 32-bit
kernels (which overflows signed long in oom_badness()'s
adj * (totalpages / 1000) calculation) and LONG_MAX / PAGE_SIZE on
64-bit kernels (which severely distorts oom_badness() scores and swamps
actual task memory usage).

Clamp oc->totalpages to totalram_pages() + total_swap_pages so proactive
BPF OOM invocations on unlimited memcgs compute valid badness scores.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- Re-merged from proactive follow-up series (split out from
  bpf_out_of_memory()).
---
 mm/oom_kill.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 438e440486be..a3075412a78b 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -256,7 +256,9 @@ static enum oom_constraint constrained_alloc(struct oom_control *oc)
 	int nid;
 
 	if (is_memcg_oom(oc)) {
-		oc->totalpages = mem_cgroup_get_max(oc->memcg) ?: 1;
+		unsigned long max = mem_cgroup_get_max(oc->memcg);
+
+		oc->totalpages = min(max, totalram_pages() + total_swap_pages) ?: 1;
 		return CONSTRAINT_MEMCG;
 	}
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

