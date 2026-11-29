Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930710;
	b=bNexjPdQYsWYjT7elp/jrPDB+iGU1FpBPpSvEl3omrEvd4ALp74C5patpm7U5xwMfzmh
	 p90Z7NpUnRmM41m/4fS2Vi3PPTm8gjNR6U2cP47gr8Pu++u+cbKizn3l9vrDGWGX2NYA4
	 saQQlHaT0K/RYeJO7rtdZQP8D48jjp1LKECijM1yn2A4tHpnWQgP708a1ujVD1XH3VVIp
	 Wsl16/ekALf2Sc1OxKLFaNSjv5+qvmQ6AxaAL1uszLHto78GRJIMqD9APXKZG6loAqHPV
	 CtrL6/mW169OdKvVeq/junwfkc7dJ1fk8/JWs+1AOmxxbQoL27GdC3zKJEtKZp3vnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
	b=oHAU9R9noSYK2GUebd8JUmZ93zJe7aTR9ZFdeJAt+Vi7il4FUdiBsijpWy+wnXD/pmqu
	 TSbu2XKzwXGmwl7EA/7byCLuyHyz2FdAhSfMZruJ/ICVM84C11MnL9yfIYaRTL2WMcWaJ
	 kLGCc028dqzGOEOEKTABal0CruOrVb6S4YRWdJmqWoWZd9yiW94Iw+Aex+JWnBUleBwVp
	 C9SmQTGeTFTUIzqrG7jj5jNK6/HRzwUbjTxhy36nYSLvVCzN0Jif8GHsbTTDLsrikQwe/
	 PfoE8c2i/dU0Bc53Dx6rPMQ449Gy08XC2fUs1x6z9AHk4y8EZd3IY8lEXS8lHm2lt1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hr0nNEgT;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF0C606A32C
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 05:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF0C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hr0nNEgT
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db35e7953so9179469d50.0
        for <cgroups@vger.kernel.org>; Sat, 28 Nov 2026 21:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795930709; x=1796535509; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
        b=Hr0nNEgTx50x8dL8ESoE4vJLY+psFieYCebiQxDdTLXfAlauxZ/0qErPicoKbW2KgX
         XBOkVUoVS/EdEjW1XOJ6bBxqII+RUD99G+1V9sXKiaPjG1j9q+GqhMcZvtmLQQzZQ0mf
         /RIKWuxRlmTeJEmzvUG0zBpGBtquDhPPnRXBw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930709; x=1796535509;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
        b=w7N3QC0QfEIJKQ95mM513qPzt1Qh6C1kHgVqtUNp+XhDNaVLmV6T5f1fcUXOM7S1Xn
         Wiuo+EbLwsgnoh4l4lzhVbg2KeFqpWXRyNmXI7D+BiNplG3IoUM81HmLaAUY/SHGSu++
         9vK9u+FntteuwXpRTEn5KCcQxRiSNn+3Bpbeoxd0iVPPRftfjNyUEHspRoglCzXW29Yr
         XHv3SoMypZZcgI8eAW3yhpatIwzhUg5C95TW7yV7RJWuSrozYA8buYP9REJobtjt+rUR
         vs7tgyCbseKkLE3QESs0B27YYGwBMXrF8SO5Km/HcuuW6+srKP32QplM+ZwS2v1AHNb+
         PTPQ==
X-Forwarded-Encrypted: i=1; AL+hErGqOugK29Ua9eo+B3pipAAUjSYuue3R9vygTjUflK7aslBXasbgFgM+6kt7fUEqyyxKtkng7g7+@vger.kernel.org
X-Gm-Message-State: APuU4Z8CS2+Rmak3Gr6jUmKYhYyNLQGD20K4HPdi3N7n6uUVLc3GafFN
	1GBQKoFbTc8M4UnWvbZAzZnfi1sDVz4jVoXbKsB0UrlE/jji2VQ4thpyZjcn+JWFeBs=
X-Gm-Gg: AZFdTZdVpR2egQiMkNo4YzV/v0VMOCFxTegt5AyBGKH9eCBJ11dIKtSBIwfVFhOdv76
	KFI6h5UW3rVG+pDZ32ywS8NZ5lnuO4+ehwwFX2bbWwLUCLlqKvIophtR/qirvu9FNSAx9fkZMNH
	MkRlsHhtFe6CRlZgzZ7Q/zzVM69OXeM85/KA3hc4Ejn44OWvUGt+i4CIuca5e6lTpYA/sy1HQId
	HZAhPLugtFHGbjnrcHfKjBHgLKG24wQakx5eXODllNQxLzgoIl0npF0Mlap0XAmIWP69uIRIuD1
	vUR0MxKxQ3xU9wI7RDKcPpG4fXdqs+NtLrYxDOJkJsR1tpVbiioSMla63jvI25B/j0QQ1jM5aQr
	jetV+Pns9/UuxnGL96pIKqQnN8iAXA19MIa5l5x17wSzF4pl3fYGQE5L0eiXRHdQExrnc5xKLxp
	r6yGSUUqPdRCybDaW6K51OZnDvRVT4uBIFjhFLi38yrvw2VvuYRqFmjZtxhJ7LjmlOVcdW86+nq
	oglRJxMpyuKym32O8g7UN7nMV+4ouqp4JP5UscDirbeDow3qJAB99duJEsPXz6I+tA0tFXhDMMC
	juNIJ3Z69zrLJFeMTH2kczKY7z2hR00GxrDj3yj72J+FFml1+s7amHRRB8Ik8IRaLNHHWzwr1Iu
	heZLDOoorNWQIjQznr1oywKPg+SLWZEeBoD7KI0T+IYVlNiXBcsjwVW+tGw0DzQkeh5TiMp7RUB
	eLnfKUU9vuAnue/tpZcEaebbLr0IeqCyhavyJEsxOZwUvjr0II4XWad4CrJBeslKZM5c42PwkB9
	u25b8eIDQgSfYi7dKT9lHc=
X-Received: by 2002:a05:690e:1248:b0:67d:b995:a5c3 with SMTP id 956f58d0204a3-67df44b55admr11563028d50.70.1795930708932;
        Sat, 28 Nov 2026 21:38:28 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm13560645d50.2.2026.11.28.21.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:38:27 -0800 (PST)
Date: Sat, 28 Nov 2026 21:38:25 -0800
Message-ID: <0543b8377d56713b74126cb9d4916e0a19f272b5.1795930577.git.chris@chrisdown.name>
In-Reply-To: <cover.1795930577.git.chris@chrisdown.name>
References: <cover.1795930577.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] sched/debug: Mark a truncated group path at the start
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
    Ingo Molnar <mingo@redhat.com>,
    Peter Zijlstra <peterz@infradead.org>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

When another reader holds sched_debug_lock,
SEQ_printf_task_group_path() builds the group path in a 128 byte buffer
on the stack, and writes "..." over the end of it in case the path
filled it. Since the previous commit, cgroup_path() keeps the end of a
path, so a long path now prints as its last 124 bytes followed by "...",
which suggests the end was cut off when it was the start.

Let's have task_group_path() put the "..." at the start when
cgroup_path() returns -E2BIG, and drop the suffix.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/sched/debug.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index e6a3b516c703..b5ed9eeecd49 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -935,15 +935,15 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
 	if (autogroup_path(tg, path, plen))
 		return;
 
-	cgroup_path(tg->css.cgroup, path, plen);
+	/* An overlong path keeps its end, so mark the start as cut off. */
+	if (cgroup_path(tg->css.cgroup, path, plen) == -E2BIG)
+		memcpy(path, "...", 3);
 }
 
 /*
  * Only 1 SEQ_printf_task_group_path() caller can use the full length
  * group_path[] for cgroup path. Other simultaneous callers will have
- * to use a shorter stack buffer. A "..." suffix is appended at the end
- * of the stack buffer so that it will show up in case the output length
- * matches the given buffer size to indicate possible path name truncation.
+ * to use a shorter stack buffer.
  */
 #define SEQ_printf_task_group_path(m, tg, fmt...)			\
 {									\
@@ -953,9 +953,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
 		spin_unlock(&sched_debug_lock);				\
 	} else {							\
 		char buf[128];						\
-		char *bufend = buf + sizeof(buf) - 3;			\
-		task_group_path(tg, buf, bufend - buf);			\
-		strcpy(bufend - 1, "...");				\
+		task_group_path(tg, buf, sizeof(buf));			\
 		SEQ_printf(m, fmt, buf);				\
 	}								\
 }
-- 
2.56.1

