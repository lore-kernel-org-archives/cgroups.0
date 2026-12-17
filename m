Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550347;
	b=KitQALY5sm2ZnxmrTLlm23LTUSlCURDcmQQ7EIYtDCasoKcPMnVOGyVIIyaBh2eF5iEw
	 9XK8jLHGVbwa7Lkyg9xOHXIQtKQdUl0nBnfgPISq6w2gAPKZweQmdVNBLNpSxM23BPIua
	 E0iFYaIw03KG9UuAPSgZRyseRyetYMJ3/W2Kve8cvs93mRbdcZbXmAvqseqMZ8H43h3kc
	 dVbZgJr9BYpfXv3S/8Zffstz7pgzaBiLgKNpfrHnR/UC+Yx3kdvZsbyWhXEfYOw6drd0H
	 257RiNEDjAUfRIi7gy+6/GJBA99zLM3H4tTZpl/tI66PcH1fk+1TJI5cT2uoYkfmocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
	b=5WNGkZkIsNZ2rHDTr8fArwWVsVlpBQZmXLJg9n+Wb6y6mxZqWD9e25WGSggwizIMF2b3
	 gNOFpkgK2lnd4VxwQ4gBDpBnvtI83uW+0Vvwy/8xPyv2CG1pp3qXWzcwdHVqAqwYUzX+N
	 SJwSqHqRAehV+rgmqN9TH1aUsvqEua4GRG0iOQRgq9YXcWyisty2K3PP+fVoaegJnvk3R
	 s3OyvfX98/vyjTL3Q282uIA/rVsqFpFlvyGr2X/BCu7D9kv5hM0jEYdHLVi3Txxo3MCgo
	 XzcITpGe5xMHSBczUCUNAN3XZZgIht/BIVlHTlWwfMrZZsViyOosiMxCqpAWjE16VzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hvq7YH5X;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D74C606A6B5
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 23:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D74C606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hvq7YH5X
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c7f887ac6bso1873049b6e.3
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 15:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550346; x=1798155146; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
        b=Hvq7YH5XJCcdlQ0OHH2/yynFii110g7Ak7vgesuGT1YjWQuDyNhXkadvhR2JUjYMUh
         pKmDPbaatB5mJp5OXVyrQhG0dX2kgMIay0Knp2gsvUy6Rhj0zW3mvVxBiRn7k9LuLeDW
         aV5b6VgPrNymhbCX7wM7nM0scfTa19k6S3F/Tyu6/GfCwzL7oQFzRc90u0Jjl0igQUMD
         kagoBh1kkDCyyKIbq25yxUSLA/hYO6a9REpVEKODSx+6Wd8KQBe4051Wo86AuQ8PTzjt
         Vln8RCj8ZiVDpO8pmaJxCxh5Ww4WqNMaIx54m8UIanKtbboXc3gHB5HVFZ0XVGUvq8GV
         Werg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550346; x=1798155146;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y83U5vloix3/eIFoeZM9zMa5M5Ax8M8E0fHgcoOwJqU=;
        b=jFOoPhLvgi6QNpG501i8ivh4666Og4ywR7QxGK3pYu0raVGk6YF6jqPUpjEM7JyHgb
         HPhxdG4JYDYwNoxRgVx5taC2efFrQpUx6DIg84k5W1X544eN+yLQ0QoQ4FB10YKuO5yW
         6akBRVoIfOiNasAFfhhNwwYrlayxSGqB6nc8GA464neiS7Ph9E1xa/j/qPZ+QeZXAU/e
         eR0yKwZ53rmndsMwHN6/0fw4Zq/G9x/ReL8+DAtbZdkAbp1h2xnEYlaaoLda2jMnfgMe
         BcAud1nWx24cZV0T+qdODGM1tzU0Kl4IQnfavMU54Qua+EgMA0xkg0HPv0+UJmxQNbqx
         z2bw==
X-Forwarded-Encrypted: i=1; AL+hErESBUzhpvTKuKbUTVKTkLiU4tODxMSR+ZebComKgaY1sR5B9Pzrr6gcab7KEqAgvjJSD5V//nwn@vger.kernel.org
X-Gm-Message-State: AB4q+uGuW/3svAMZ+CLTpHl4h3ZQfqHN1tuO9Ba69YMG6N4Ozelr4wEY
	Ajh0hDys3boRpIo7GDFhJaTAdKePMugrUDqJAjJ7KUxaGYYr1ZqjrjlvRJIEZNg2+yBbnzg2LZW
	ozeyTGHfiwg==
X-Received: from oigs27-n1.prod.google.com ([2002:a05:6808:68db:10b0:4f3:479c:2cd8])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6713:b0:503:8f9d:f11a
 with SMTP id 5614622812f47-582716db06amr3074877b6e.29.1797550346502; Thu, 17
 Dec 2026 15:32:26 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:33 -0800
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
Message-ID: <1cf3734e49c7f41e7367467eb93b15cd5ee58775.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 04/36] bpf: allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()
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

Allow BPF css_task iterators to pass CSS_TASK_ITER_WITH_DEAD. Policies,
such as BPF OOM handlers, can observe PF_EXITING tasks with
signal->live == 0, when checking whether a cgroup already has an
exiting OOM victim in exit_mm(). This matches mem_cgroup_scan_tasks().
Also reorganize the flag validation to make the additional flag handling
a bit easier to understand.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch allowing CSS_TASK_ITER_WITH_DEAD in
  bpf_iter_css_task_new() and simplifying flag validation.
---
 kernel/bpf/task_iter.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 89661d74df92..ccd2f08efd97 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1083,14 +1083,14 @@ __bpf_kfunc int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
 	BUILD_BUG_ON(__alignof__(struct bpf_iter_css_task_kern) !=
 					__alignof__(struct bpf_iter_css_task));
 	kit->css_it = NULL;
-	switch (flags) {
-	case CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED:
-	case CSS_TASK_ITER_PROCS:
-	case 0:
-		break;
-	default:
+	/* Check only valid flags were passed */
+	if (flags & ~(CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED |
+		      CSS_TASK_ITER_WITH_DEAD))
+		return -EINVAL;
+
+	/* CSS_TASK_ITER_THREADED should not be set without CSS_TASK_ITER_PROCS */
+	if ((flags & CSS_TASK_ITER_THREADED) && !(flags & CSS_TASK_ITER_PROCS))
 		return -EINVAL;
-	}
 
 	kit->css_it = bpf_mem_alloc(&bpf_global_ma, sizeof(struct css_task_iter));
 	if (!kit->css_it)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

