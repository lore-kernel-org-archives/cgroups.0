Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345679;
	b=ITQJ/wN911px6E0yMwAX1z3uJKTsjPCOmy9uDNFxauH/BfqluV3d2lPfwB49m6UaByVn
	 bnDoCB8/wQpNeGyJw3+NRwnj/pFZI0lxbt8IR75M0uIfXwHg/ZIjwR7pxgxYetIRH84E8
	 uUGjvdU/ASGO5ZvRpAyBDPscvffslcSzWky7guQxbJJpa7uVK+7B6JyFjDK3k7pNJZY/J
	 svfUQXJuEbSg/+eqdTwjXYp0Jksrq4XJkaA37aEsjCGJKGmpLBHCKU1vSoBcVn7RxrxKY
	 o/goZ37KGWWuke98lN1Gs6+5NATSqgNDAdiw90RxXSSccpiqIGuySZbhbI0sEV/uGUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345679;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
	b=bGSTOyaWXKc4RduNE89kTOXxQHe3o5vP4S/tCLAcld6SsxCEyHgsWCX6l76ul4jOq5IU
	 EjDFKFQxeX57vdNUaO2+1nAnuLnAlrXyaLM+JYwtN/fdAJQ8z1HVKk7x/Sy/z0OsctcER
	 L405Eyra/t3jt9DgxV/UKhD7AFr1rYt9Xok1iunlZg6MZxP34Jzo/CKv7BGYGFUObSozJ
	 sEAkJUMYxCJugG+tR+EpCGHXKPvzKZEnLbhyYnxDjiKz4DJpq0ogC3YQYPE2/2thuf3Lg
	 RCD+p4MunFfz5b34NtcVZChDHc081LEpB3l1PXFIC3ONFWIJl6VekxdoJfgwlzrdUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NS3A8BPE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bB7QKi3O;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814A5606A321
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 14:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814A5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NS3A8BPE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bB7QKi3O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797345677;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
	b=NS3A8BPE56V81jMJES3XS6LM+9zVHbdA6zwq21hZzF5x9xGYRr9RR1iq+FKCFQiTuHobBW
	z+qXcrWwoliu73TkDD2xHj0CcQykiZNrC7EUur12hkZTefNUyLrJFmQqb/qR34HNdNAxX5
	JyQKZyruhPWhmOav91ZOdjcpPqd01w0=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-199-3rKByhoiOxW9HhFAOqdFPQ-1; Tue, 15 Dec 2026 14:41:14 +0000
X-MC-Unique: 3rKByhoiOxW9HhFAOqdFPQ-1
X-Mimecast-MFC-AGG-ID: 3rKByhoiOxW9HhFAOqdFPQ_1797345673
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso758597f8f.1
        for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 06:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797345673; x=1797950473; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
        b=bB7QKi3O4/ep0yqwwvqtZvKJisXSiOiwgBl0xkAz0ezxrzW8cKdNyd9ZJwsegnZe/c
         tqlzImD72FprkYSO9my+NCUbRO9Gqr384zA2NGQqeTAEQ4tNOeCMDGbf9rz6dK+ZJQP2
         iLJalXrBVKPCblqlFyRoZhO2awGLggtP40ediDxWA3sRXTflZTQ7lr6Pez1siUlWVaXy
         9oPwgcrdJGRqd0bEDv7fmO+AJxa1IwAtBdkCRrBm4ODUnCGRlZhHN5YVs3lbRbquJoy6
         A+sCvKCKqk8iPG5VlTw9ZpQk1/dQ719gqN11CmTV/eCVwYzGIq4AyTMv/lwp/YHBP1fW
         Xq+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345673; x=1797950473;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqlXxP+OspdZOQ2R0ClqEm2iknXapB9Ao6y9FhiKTUQ=;
        b=qvMe4IuJtKVCgjfnKoOdOkPnvQcMfKbhFuaZ6QLF3XP6QMAMfpvObSjG3569jg6yXw
         c9GqULWqLiAPq40vqUCmujOm9luRARob2VNqtoq8wZ//9ZJ99lV6hs6VceRM8+lVeUKY
         r9P2gI+CfbUzP5P0UN4zWDcewDSFdTAbinP+lf5NApUUgAhz/i2SZSWfXO6SqugbXKvu
         aZQD2pbt4YbQ/Wa7HHP8D8VQ/hQwwK2zZ78kYe7MjKhPZ0KLePTIt195PR8N8sBYDRVd
         cJBfKfVBS+6/Ua2kP7g6uWCTJE3C9NR4c3lOTI3Ng9wwN9jf+MnypIf0UDto4R4b0z02
         i+DQ==
X-Forwarded-Encrypted: i=1; AL+hErFk4AaKMS3HmWm5VyzpIchEYpJiewwRxGGzkeg+b8NxOL9jn1vwX1E1TFDHvE5cGZz17wEpUiLm@vger.kernel.org
X-Gm-Message-State: AB4q+uEfqPFkzqdhVcCvDpoefZIXcJJ3Z5RUZYlijGUJDx1q5ukCmyUe
	Rsh3jrzbshU/YSW4LTdCqupHvaEtlxYJTj3SvnwxjAtuFDJiRU4lymi6jyXW5tNOM20uDsm+ar7
	ebxzGC353ZCwjLJJHZp9aS8cQeuDuQgqOgrtfp9zBtOATBFN2mBKp7vXEWCU=
X-Gm-Gg: AZFdTZcnPfn/3+lbQeH7QvdNaNpTXNcIEkDqUVtlsCkF6m48dAXdT+Ta8+HfhRlbKwo
	LwnEcoGIWuz4GAXw29cuP0OojLIuQStXXtvBnoWO9h9aq3HGHGAQXhiPhO7tFHDYEh1B64cVM63
	1cvp6MuW5lG50aJ1xt8UcreOOT3y186+E9wowGmYXbnPv6wq4yu6OXe81hjYQIzQHlBy++iOC37
	l47XXOaLNOaUxfwnpAiQVKY8dqa+oVe6U5yV211T1RRhXCLaMi0mAu/fWK+tTWctknJTEWrfpkC
	ntuZjFNqOcA8k2eA/ZP+rZk7V+q2p6wnUEUCwn/36AQn/g80sE/Q2IdV2I8J5q3d+OlejcDKAH4
	sxzWZgQMsSbTsm5lQhonJVAKLoq1FSRvRuVCzUr+b3eddYBQTCWwmbuFyfeIiVUcc9Wbe+gFyEg
	/GqmGpniRuX/dcRA==
X-Received: by 2002:adf:e006:0:20b0:4e4:203:5ab2 with SMTP id ffacd0b85a97d-4e55aca4e03mr12885187f8f.51.1797345672714;
        Tue, 15 Dec 2026 06:41:12 -0800 (PST)
X-Received: by 2002:adf:e006:0:20b0:4e4:203:5ab2 with SMTP id ffacd0b85a97d-4e55aca4e03mr12885105f8f.51.1797345672176;
        Tue, 15 Dec 2026 06:41:12 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fde7sm4123274f8f.7.2026.12.15.06.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:41:11 -0800 (PST)
Date: Tue, 15 Dec 2026 15:41:08 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, anna-maria@linutronix.de, frederic@kernel.org,
	will@kernel.org, boqun@kernel.org, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 02/58] sched/deadline: Hold a reference on the
 deadline donor of a boosted task
Message-ID: <ayFRhPKS_LTS0dRm@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <bc7a9cfb2d6661aac7873435e2377f0f8096603c.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:
> A task boosted by a SCHED_DEADLINE waiter runs on the parameters of a
> donor, dl.pi_se. The top waiter can be a boosted SCHED_OTHER task,
> with no deadline parameters of its own. So
> commit 2279f540ea7d ("sched/deadline: Fix priority inheritance with
> multiple scheduling classes") made rt_mutex_setprio() copy the donor
> of the top waiter to the owner. Each owner along a chain then points
> at the deadline task at its head.
> 
> rt_mutex_setprio() keeps the top waiter as a plain pointer, because a
> blocked task cannot exit. The donor further up the chain can exit. An
> owner keeps its donor until a chain walk reaches it, and that walk can
> be preempted.
> 
> M, O and P are SCHED_OTHER tasks. W is a SCHED_DEADLINE task. L1, L2
> and L3 are rt_mutexes, such as PI futexes. A task points to the lock
> it waits on, and a lock points to its owner. At the start, M, O and P
> run on the parameters of W:
> 
>     W --> L1 --> M --> L2 --> O --> L3 --> P
> 
> Then:
> 
>   P                   M                         W
> 
>                       times out on L2
>                         O deboosted
>                         walk from O: preempted
>                                                 times out on L1
>                                                   M not blocked: no walk
>                                                 exits
>   runs out of runtime
>     replenish_dl_entity() reads P->dl.pi_se:
>       W's freed task_struct
> 
> P would read freed memory until the walk of M reaches it. If the memory
> was reused, P would run on whatever values it holds. By reading, it
> could run before every deadline task of its CPU, with no limit. Only W
> needs CAP_SYS_NICE. The FUTEX_LOCK_PI calls with a timeout need no
> privilege.
> 
> KASAN reported this use after free through the case which "rtmutex:
> Pass a deadline donor change down the chain" fixes. The preempted walk
> was found by reading. No test covers it.
> 
> Fix this by holding a reference on the donor, for each task whose
> donor is another task. P can still run on the parameters of an exited
> W, but they stay readable. Once they are cleared, replenish_dl_entity()
> gives P a deadline of now and no runtime. It already does so for a
> donor which left the class.
> 
> The comment of dl_set_donor() explains its lockless read of the donor,
> its bound of 8 tries, and its fallback when they all fail. In that
> fallback, a task can run with a deadline of now, ahead of the deadline
> tasks of its CPU. This lasts until the walk of the CPU which changed
> the donor reaches the task.
> 
> Stable trees need these with this patch:
> - "rtmutex: Pass a deadline donor change down the chain".
> - Before v6.17: 8671bad873eb, named in the Cc: stable tag. From it on,
>   put_task_struct() frees every task through call_rcu(), and
>   dl_set_donor() relies on it.
> - Before v6.12: tryget_task_struct(), added by
>   commit a8532fac7b5d ("sched_ext: TASK_DEAD tasks must be switched
>   into SCX on ops_enable"). Only that helper is needed.
> 
> Fixes: 2279f540ea7d ("sched/deadline: Fix priority inheritance with multiple scheduling classes")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> Cc: stable@vger.kernel.org # 6.16.x and older: 8671bad873eb: sched: Do not call __put_task_struct() on rt if pi_blocked_on is set
> ---

The changes since v13 look good to me: no WARN after DL_DONOR_TRIES
(as Peter asked), the narrower fallback, and the old donor now put
after the rq lock is released.

Nit, not blocking: I found the comment above dl_set_donor() hard to
follow. Maybe start from the big picture and then go into the details?
Something like:

/*
 * Make the deadline donor of @pi_task the donor of @dl_se, and hold a
 * reference on it: a preempted chain walk can reach @dl_se after the
 * donor stopped waiting and exited.
 *
 * pi_task->dl.pi_se is read without @pi_task's locks, so another CPU
 * can replace it and put the last reference on the old donor. That CPU
 * stores the new donor first, so if tryget_task_struct() fails, read
 * pi_se again. The rq lock holds off the RCU grace period, so the old
 * task_struct stays readable meanwhile.
 *
 * Interrupts are off, so give up after DL_DONOR_TRIES reads. This is
 * safe: the CPU that changed the donor also walks the chain, and that
 * walk will set the donor of @dl_se.
 *
 * Until then, if @dl_se is already boosted, it keeps its old donor.
 * If it is not, it needs one now (enqueue_task_dl() would not queue a
 * non-deadline task without it), so use @pi_task: it is blocked on the
 * lock and cannot exit.
 *
 * That gives @dl_se the parameters of @pi_task itself, not those of its
 * donor. If @pi_task is not a deadline task (it is only boosted), they
 * are all zero, and replenish_dl_entity() handles it as a donor that
 * left the class: the task of @dl_se gets a deadline of now, and runs
 * ahead of the deadline tasks on its CPU until the walk fixes it.
 *
 * Called with the rq lock and the task's pi_lock held. Returns the old
 * donor, to be put after the rq lock is released.
 */

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
