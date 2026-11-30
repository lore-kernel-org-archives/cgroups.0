Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010505;
	b=IntdSrY6xhR9no83UBfxNhUKJp2UcTymbgeXuvP2/K+PH5FpE+JGXGfvneov+ihGfAek
	 +DGmJ7g/gzChXFnKvwt5lnY2M5tc4d5u7esR2xDJzl2QjzrFoB0Hfv4JGdWm3YIjSvzXo
	 kG8mplfW5Cf5u22ZhGwe4AK+nz/fLWlPb+FFElFvYRBi34+nAjvyYcm1caVCkFSj4pvfu
	 aSQ954nHKplR9diLNE2cAFsMXmIcYZcGCrWQg7sYZLJsEo6vPiKAbH9oBiBv+BwidwZk7
	 BYcI8Vww1ZphU9+sWvGP9ua+u/ROFM2uDp1+/p2aMOUjYbxQr6PvttJhFPPaUFG20xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=DeLi+QXt0okG28buVrGSQd+bvV3qA1PMwKWbOSMOHHU=;
	b=UYIveJeWzLMw1W4Q0TXhhVtHnNEA6OmRw+C6PSvxEyxWCGpw6zs69NO4Aq0zwUxwYZH8
	 IFkA/pVQ9wrCZWBePQIFKJPVGR8IIRm3AkJgnbNm0+tsEq/eKIG5k3pRQrK9meyNqe64E
	 y31ca+CUs1ZqRjRMPjOJmwVYXNpNtsbPXrsUURcIipW5euPpHSkZVOGuQSSelg+0hpr5f
	 iXV4ns5PTjaGiaZjQehVaxvXHBzFdeeW0nQtg0/w+aNF53x/VrMkKMQd6rkwaGSUH06+u
	 F4AXVrLX5N+cYy1mFz1QuOdSpApiE+nD0wLdvfeR1j/EY45nFOB4w6HWtz6NUdgosHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VzllPFP7;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C37606A68F
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 03:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C37606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VzllPFP7
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db0791748so11185948d50.1
        for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 19:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796010504; x=1796615304; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DeLi+QXt0okG28buVrGSQd+bvV3qA1PMwKWbOSMOHHU=;
        b=VzllPFP74alCgi0zExQxxrJXVN95y2tfdUEgAt6sVVPF3hf+Jy15VjkLIirPTVDEV6
         V9k2LNoFRYmkjvoDE+q7pGnKSYbbGbL82xM6z9ss1rNdRgROWxGJ83bdveiwu57nbGig
         Tkwx2SiYEg1VDaB20QpdQOsi/zCYSe7hcoeS0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010504; x=1796615304;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DeLi+QXt0okG28buVrGSQd+bvV3qA1PMwKWbOSMOHHU=;
        b=EZTeVFgj8PwYqNnOA128dQUBK/K/rGs0coDEL8lhW6na9gstkK9FjTXKY/P9Lo8ory
         GTVv7jhGpAhL3+fJnpw/F3Zj0CkNgx7datk21gM2jzJNpMkK0141mLLoOm1GhSmu0oQJ
         IG7GYLFI2HN81siMIu+zPu6cPwSxO41kZO3DjNTwH5q5Gq2Ao+CnCrYC6bmRKuPuCATj
         xIDNoE7fKA629SCTEQDT87M+DfjlTbmK/WTYjSeyGBmb+oNF45y7gZ/tI72aHJ34rW2Q
         NQPhc1CBwZQHcN23NxTF+ZHaM7Hm7pGm36kf4JFAMgqCObBK3fIylTmngWTvaQ6jxCd4
         FtNg==
X-Forwarded-Encrypted: i=1; AL+hErEiPbLgtdnpw9iO8BYOtdi20s7WDrhToSuInbc3wQOHxkP898LdmfFbkkEWt+iafgYU45PM+p+W@vger.kernel.org
X-Gm-Message-State: APuU4Z8OVSnSZ/UaSTavpOxmwcU02x83sEjYeguxZFyyG1Xpg1bSW7l0
	xtOVi7rNboLwM+2rBtdmzI13YpKT7t0vGzv2d3cLhRT2+PrWB0FCO7JSc8W5bNSLtcE=
X-Gm-Gg: AZFdTZe8GXLNUqrei4iMKot7q7zvwtNbNpb23WFkT8LC3st/E5OPrxlNNbXeZcUC+I6
	0MoJBR5mZ8pK77Ry3c+d8g18ezcPC/hXi9f0ljtXKtt7nYK3H8efKbYHGZB2jh8YXgHRxuBz1Zq
	yKZUXCURxCttbozBv6Spp+U833yh9RXZcZeB109AFRy/BSvTnzY9ah8XaY9L4VULh4MYh2skHrp
	/8MoY3LwvUcEmcxZplkcChZ7x0eiioR2LZgkZNn+TuFO4uZsSlkpN959Pba5T9ma0WZVmiiZdhh
	RwHbUlCbaLwIEpK4CKraNNUSWYYDC9YNpc48qzTNpTZWtN21JLRS6SrIip4iH5IAoPH9kzbzUNL
	Fe6I95Gs6tgbJhSs2KrbSpB+/tskCxBPMgBx0wGec7Ua0t4VvksinhfYfJp4+Zc6YCuJKw1ZvKP
	PQU1FJfjSWaGP6hcut5vsfRoJdPMPiMA6wTwQWc5wQnC28H9G2b8AErDUwm8l2NYfoARHizQKj8
	hLA8aojNApc4uCgw5R7hSSqDQMQu/dqVVLgjhZF35PP9RNZRChJwow3BBpWYsMh00A5zGuuQ9uH
	HSLy1whamkMIPQQh/HzW+YmMgVRfh9NvxSMFmrNsJHvdYQ4yE2cg6EFyDloOeI0neWnUyjlXpg9
	5Tl2FU36CXBy/e1+7MnK8MHjD6a/5/1ztPAmw8QDIaxy3huQrs/xHES31+iWbaRb7K1c93iTeMs
	2i/3bBTUrfGCuBGrENq2XYFlfhRJi6wDvftEEKOIUlLqQDHbHWhLJ+6OTb/gpWUhChMPsM+k7Xz
	5PrtHB0iA5nZat2yGUizD5Mu5peCrDdufh0JPPdzd/f
X-Received: by 2002:a05:690e:1512:b0:67d:e867:89c5 with SMTP id 956f58d0204a3-67df447ea91mr10534581d50.92.1796010504166;
        Sun, 29 Nov 2026 19:48:24 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33105fesm14625602d50.7.2026.11.29.19.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:23 -0800 (PST)
Date: Sun, 29 Nov 2026 19:48:20 -0800
Message-ID: <e862fbf44f8775897fde00c76fcf111f4ab87857.1796009856.git.chris@chrisdown.name>
In-Reply-To: <cover.1796009856.git.chris@chrisdown.name>
References: <cover.1796009856.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/3] sched/debug: Drop the "..." suffix from truncated
 group paths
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
path which doesn't fit and puts "..." at its start, so a long path now
prints with "..." at both ends, which suggests the end was cut off when
it wasn't.

Let's drop the suffix and leave marking the truncation to cgroup_path().

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/sched/debug.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index e6a3b516c703..328db4809780 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -941,9 +941,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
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
@@ -953,9 +951,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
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

