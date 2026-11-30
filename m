Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047950;
	b=s6Htpg8f6oDy82JeHCY6sMHmmuqJbTL203/z5zOLWd6j6PdywuxzOxALzMl10THCYVRX
	 ZjFp77u3d1DYXcgzcTAXOTXnpSaWHPw2qiofHk9DqJtz1XT4zP152OHs7ZfFGe353sqwN
	 JxfdnQXlPUIhnN3JpYld1K8BGXEIPRAwObVYcffyvfLx3H2gJc4OtY5wPQiQsICQ1ajnL
	 3q1br9vvix8RYSyt2UZba1OdVEhxSeteicoGwSUT1dDF2QkbjpVUXemZ2lSgD0u7xTwES
	 tUuQxItfVDK7v/Sbw+9bzv0TN5tghCAUoxwQ6r2TPP6tO+sYoujeVDSzsVrrJPBZuQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A8kaaLF3LbRoc4EYNSmMHmu1512JRet03500xbuEAl4=;
	b=5WuUD9gXlbRBlG15/pI8T0qbQ2dpohTIEyQ7O/+ra72Q8Le7GSsNvgJKayIP5ttvLhgT
	 1aGaE0t2LlOKcz/tWIf5MtYTQcaRJRBq/MNyOlbqRO2aeHpdOq+Y8y6SUFl2z1pny0gP3
	 E4H6ird8es+WLQNWEi7Xgg+2Jhs6Npbh44UfNu9FLRH4epbX6UoKnraz9cNuNkGFasu6j
	 fLct5y3sR9f5M1+/7gmBZuZIoYdo2TskYOVZ+SjrBR6hRAIFLWt47aFYaMoZmFnZNYCJM
	 QrKRKe5/a1xIAhj2QNPEY50C5KBawQhkfBHfaJaGUOF7PvusZ41pTvYTe1geLY+lvGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ree2+JV7;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA85606A329
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 14:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA85606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ree2+JV7
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso94637315e9.3
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 06:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047948; x=1796652748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A8kaaLF3LbRoc4EYNSmMHmu1512JRet03500xbuEAl4=;
        b=ree2+JV7B9dL0hA0/YjwsMQkJjXTTIbwRfD65rEkLDZjqgr6fUv02BVmc3zWsrNlt+
         iTzz5AbhRSJVC73+Ix4fIwB7iaNT2baJNMlE+d/XlmoA8288kt7PSAeKEzFnUvYSIirv
         5psP6mCQxaepHkH/9K0jpsqx0S9hKwKnEBEUbhQZHu55damfXV64YrvxwfzVHSW5Lqve
         abD2PZ67meqYOWUAp0d8FZwwHY3j6SoDbECcZgR2dCaSlOaFI9+OiH80ARjyCu/FEXm6
         tyT6GkYLgKffJa6inRfc7NZYAyvz0G63lgi7cUpBQyPtvlZqgejXJXVTNZnQ0sWaVfrO
         NruA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047948; x=1796652748;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8kaaLF3LbRoc4EYNSmMHmu1512JRet03500xbuEAl4=;
        b=dMmvfinzX1eMKd4zZ7BYeVeAcWTiU6Ibjl8SXZ7RJYHV52yS9Mpqp+8bBvPhGz9kfg
         H9kUXV2MH57Ka5gliVf7u82hxEcE7pmj4dFG+IQbRHcxaNCf340MYg0jBhmxAvZ/F6o/
         kAgQUAP6Iy6Lnt5sa16jwClzV3PSQAt6JgXgBZan2N5WpgTraVTFCy009ctgZay+1Xfx
         isI44jAZKXtSrCgBEC+OxKZr8vs43+U0+njbfXk93zr4KJxCj+Oier8RSGlNx/z23Fe9
         eoEZ0oqALIQ/g5nXlaZGUS9JXh3vAJXIH5KhIRGjCBWl8eZo/3x09eHZZR/QPgtjgjtg
         KLPQ==
X-Forwarded-Encrypted: i=1; AL+hErH+/Yk0/gCHAy2bMBcVR1bQY0Q/m1FTP8vNYtkaCEZUSiJOpTUoVh8g5yhBAuecKwiKSqI/8ttS@vger.kernel.org
X-Gm-Message-State: APuU4Z+TZ6STMM23KyJ5IY7GvhXRHjp1Fmr9WUFcV+b8Rl4h8yQ/5g7j
	yzFmz8tlrTLtj7qMj6WfRdKyZLVEI0mdD5cgPTrWQGVnPvHREbFwL7Vq
X-Gm-Gg: AZFdTZdIOBTguZpMUGXpdPUnhSQRzVEB8fv6OKvpu/TuL4FE5ZPg93NuiwJ9J3+u3x4
	OaMWipaiM9spikhUATloCdOXSmD9g318O+MIXcDh+eUmvilOB7S6A2fxJIzfDt1KYTA9PgCQ4AJ
	5rlaYCNZIG3KsGI2CYDE7KeKWebbo36MOh9DbunNJmU0/YqHqkFEt68wDd0M+5kIdbmDnc7sAl5
	XdN2lSLfFwyWO3y/BRfnzTs5Ds594VG2jkrEztHvL0ZVnTaUsQyljbbb5rbe3hZazJL2vQaqd/i
	Ewdd6yuKjdiXKzkJdTy6h6QCoZ9SNsMUvvrADLAmo6RGuAFpKotUkwYxGpgJzYxuIuGnoPSeM6f
	bhAmUPsu7yzDBXihctbtLE5kYUjgxA1Xkz3OR/MCdeNH5nHRl58Ato4CUsS//PLHr846ruw/1di
	cuiCvf3PeD90xxQGpfGhI4yd6bbVjHuMrE2t9dz/5edFk8DGgyZTpBF1ZD2N1pc5LCFXS1mCJiC
	4mSplS3m0dEQxUHPC5obgSFtlFk9mDh1Ke2mbeGHlv+aCfQIpt3N843kZysBOICW2zDEbqYupk1
	vJy8+1lcClShdvRR2rcqS6jt0/fTWqUFqUwEGNBx8ZItQ+7cT1PT5K+bkDWIba3GYA==
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr743644175e9.18.1796047947488;
        Mon, 30 Nov 2026 06:12:27 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm259499355e9.0.2026.11.30.06.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:12:27 -0800 (PST)
Date: Mon, 30 Nov 2026 14:12:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: juri.lelli@redhat.com, peterz@infradead.org, mingo@redhat.com,
 vincent.guittot@linaro.org, tglx@kernel.org, will@kernel.org,
 boqun@kernel.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
 tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org,
 longman@redhat.com, ridong.chen@linux.dev, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, shuah@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, parri.andrea@gmail.com,
 m.szyprowski@samsung.com, kayracizmeci@gmail.com, weihengqiuu@gmail.com,
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [PATCH v12 20/43] sched/deadline: Do not truncate a bandwidth
 to 32 bits in __dl_add/sub()
Message-ID: <20261130141225.1e78e5f2@pumpkin>
In-Reply-To: <3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
	<3300daac81b2483e451bca006dfaa2da5b21fced.1795771148.git.mathieu.desnoyers@efficios.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 27 Nov 2026 09:35:47 -0500
Mathieu Desnoyers <mathieu.desnoyers@efficios.com> wrote:

> __dl_add() and __dl_sub() spread a change of total_bw over the extra_bw
> of the active CPUs of the root domain. Commit daec57983670
> ("sched/deadline: Reclaim bandwidth not used by dl tasks") added this,
> for the bandwidth of one task. That is at most 1 << 20, the bandwidth
> of one CPU.
> 
> But cpuset_can_attach() reserves the sum of the bandwidths of all the
> deadline tasks it moves, with dl_bw_alloc(). __dl_add() and __dl_sub()
> cast the bandwidth to s32 before the division. Past S32_MAX, more than
> 2048 CPUs of deadline bandwidth, the cast flips its sign. The extra_bw
> of each CPU then moves the wrong way. GRUB lets reclaiming tasks run
> more than the free bandwidth, or less. This was found by reading. It
> needs a machine with more than 2048 CPUs, so no case tests it.
> 
> Fix this by dividing on 64 bits, with div_u64().
> 
> The Sashiko AI review of the first series found this.
> 
> Fixes: daec57983670 ("sched/deadline: Reclaim bandwidth not used by dl tasks")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org
> ---
>  kernel/sched/deadline.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
> index 3f02d150e15d..7a6057326611 100644
> --- a/kernel/sched/deadline.c
> +++ b/kernel/sched/deadline.c
> @@ -205,7 +205,7 @@ void __dl_sub(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
>  {
>  	dl_b->total_bw -= tsk_bw;
>  	if (cpus)
> -		__dl_update(dl_b, (s32)tsk_bw / cpus);
> +		__dl_update(dl_b, div_u64(tsk_bw, cpus));

It looks like the casts were added to avoid an expensive 64bit divide.
So I'm not at all sure it is sensible to remove them.
Changing to (u32) is enough to stop the sign being flipped and requires
4096 CPU before there is any overflow.

The code seems to have loops across all the cpu - so I'm not sure how
well it actually scales for large systems.

I'm also not sure of the locking for the 'rq->dl_extra_bw += bw' in
__dl_update().

If this code runs every time a deadline process suspends it could
get very expensive even without the divide.

David 

>  }
>  
>  static inline
> @@ -213,7 +213,7 @@ void __dl_add(struct dl_bw *dl_b, u64 tsk_bw, int cpus)
>  {
>  	dl_b->total_bw += tsk_bw;
>  	if (cpus)
> -		__dl_update(dl_b, -((s32)tsk_bw / cpus));
> +		__dl_update(dl_b, -(s64)div_u64(tsk_bw, cpus));
>  }
>  
>  static inline bool

