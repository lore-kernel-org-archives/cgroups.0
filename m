Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223357;
	b=4VrsYYDolLXy6mJyekuaRukkCqGuz2OZzTBtH6NzNqALhvRkB1VPoeznjQaNnrenz5DP
	 v6molbZzHoAXTFoC5a6Z7hTt6tbpHBt6DWmLUCVE2//y1QsE+Pv6w+gVF5AWq9w6E1Qs5
	 dZ87gJuMzeLGcX8rhiqUH9K3Ht4sR59RrMrFWhRgjxhp2Ef/LKEf6/MIuuFkbde/f9YCf
	 v+ulAkWC3MZGzThhtnhYD2mJL0xYLFEJ0lo0diStq5/Ty3Wanu1hFc+yzID+Vl1HaSg4p
	 a2UYhbVA56WC3OMsOGw3HBRYEK1Bmb7GkLGdTjL4Rn68cSARRevkl0ifxQfk4LyrtEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223357;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tYvM4GTqBOyk4VesOzaURMIi9BPaOPfWvhoWexHpYPg=;
	b=1B+GE4rVvrQIJgPTVBcjFsc3hFax1MI50aCvWUN4sCQguUIt52soyHBeH0NpoXQ7fQOb
	 aN9PCOkM2KLdSTQwjGJVSZvqoOnWr+QHJk/giISviBU8e1S2qnAVQEssmuzUxTb2Ino0r
	 kTrxsKBumwWtqm6voCgG92rIjN2kgXxHR4X2s28bceHN0U4hBCjoMTKTNwygNiw6IHlEi
	 fYayuj9BgIoZXx953wzgcen2pZNDJcnl8wb+lkgrrv5Pj+BmMTxe6u+Er0+Viy6hoYym3
	 vFlPrys8qq7DomzGW3giltKWrf/sj07muGpBOZMWbSX6G8zS4A/wO+8P9oJI/9VdHaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=il2JXPnI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=djt0RH8v;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C237606A32E
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 14:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C237606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=il2JXPnI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=djt0RH8v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796223355;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tYvM4GTqBOyk4VesOzaURMIi9BPaOPfWvhoWexHpYPg=;
	b=il2JXPnIKfHCIp1ATyFAtRJd+7OvWoO6LVXZli84JDIrX7a0Vd2FR3K8mcg2HlhZPs6AOG
	RLWWPWGUAA85RC2J9HB3Z3QJGsq/ouc1iwcQ1ZLWkiOgcdXX+6plx1TtftXg6ypebhnfXl
	Jvj0ApsozA0ckrub1VcrPzG28htEMDk=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-226-RHrgSAldPB6GQEUemlLsAQ-1; Wed, 2 Dec 2026 14:55:53 +0000
X-MC-Unique: RHrgSAldPB6GQEUemlLsAQ-1
X-Mimecast-MFC-AGG-ID: RHrgSAldPB6GQEUemlLsAQ_1796223352
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso66333615e9.3
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 06:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796223352; x=1796828152; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYvM4GTqBOyk4VesOzaURMIi9BPaOPfWvhoWexHpYPg=;
        b=djt0RH8v+mHeRpfudeGjOPDC2NDiP8jguEMcUz9eq0fTc/LCQbGFV5UGp7v0EG3hat
         HMUVH3QmlYeU2Cjve7LRR/AoRIn8YlhoyxfaLN7Qp9qYZM6T40GAkxND0lLTnLuRc3F8
         fxIqaTeNyAvqR3q74FF9DZQIi2RNbHJvCyGwSOlLURWCy7NR5rKXqGvYEGqY27xZyXkj
         uzVjwhJKs1TWFXWOknrIbj5CoKkmQi3M9E71myvmXKDHgG5+EWz6oqCLJAZRczjz0KqF
         rIzgu+lDFdlWFUjcmxSLXsXtzVoYfOl1km3+8EsxsaFVNrY783hz7XfgxOmyorlBIft7
         VTyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223352; x=1796828152;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYvM4GTqBOyk4VesOzaURMIi9BPaOPfWvhoWexHpYPg=;
        b=nndjnCL0YFXjEXKbQV6wIKdl+7LfFGBNsV+WHtTrW4OWm+u5drl2KpuvOcyjrqsp9+
         PWTpRxWSQW+V9sk+uleftxr5fdkyLZ3M5chkGpRvHjygTOqXorctXr4C/fx3/ozFVEXG
         5uvaWghjm9S0vargWoTWLgKTaZh4xhVh280BxuSmAIVVSm5CBnlzjLe3LSgnqCJV9tBs
         0/i6ClG01CngmHuJEaJnrGVrX49rBn6GIZaeuudGb0B+j6ucNkOsj0P7DEu9FS+yicob
         2bUe/VW353Sz412gZmkHhYj+D/SF8ymAHaP1BzpK5Sr5rVlLP+OEjUDH+ojCbMBJxJ5S
         6q5g==
X-Forwarded-Encrypted: i=1; AL+hErFVdsu0yR8J8JznXSt2mQyu3Rh7sw/kZKd6KF4i1q5zucJ9LrK7/cf0r4N+wwu7Pa/AkSbdbq4I@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZlExjAALTjlLPO8XBkpZvtP4/asiYBBZqR7aSKHZGJMpiCreH
	7IqpDUoDE0lubKW6rf/Spprk6tcKTL8tK73voY2xOaUgydOYFVpkUIQJ2RRNCGSmushJAIiSeK2
	F3LfQ/wIFg4/rjXlKQejY1qRgSoclfkXoA0v2vcwUd/mH5Pqn66upyn8oLEs=
X-Gm-Gg: AZFdTZfosOZjO4aAlkCTLOfKjh/OiJFa3VRAcjNUbCu7BD/eOvb/adDFPCohwm4MTPW
	VaRI/tKMrFXZd18NdRXlmU9rJiEHkImlsazSIT0HUvKf48GF7S01aalSZFjS4l3A/JMx7dE3Ppr
	olBmFNbrvBUtDHA2sAlPR5AOTQd5LkejuZMqFVVZf6O02Gra9m9y7pVfGMFcjgN8E8mBOwj+aw9
	bMkdbWWpRn0lMZcNcC3kw/TXoZSMc4TnNLHoq+wbQ4klz46IL/ptuLQ1CiYZqqfgbpbojy2F/vv
	cSna09afo5HMOqXERoG03QSw84Sc1D5nBGL5W7tiDmxfwXKnjmH3lY0XdLne3osB9A/+xnbvEjg
	vv+nEgeXE+3aGQ0cQ7FmGcAxO+s5DZ1gKSkx0wS628MUMa5+665cje+FuF8vUV7i/RgIEeIa4XG
	8lcGg=
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr789294235e9.3.1796223352271;
        Wed, 02 Dec 2026 06:55:52 -0800 (PST)
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr789293875e9.3.1796223351830;
        Wed, 02 Dec 2026 06:55:51 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm79882767f8f.52.2026.12.02.06.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:55:51 -0800 (PST)
Date: Wed, 2 Dec 2026 15:55:48 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: peterz@infradead.org, mingo@redhat.com, vincent.guittot@linaro.org,
	tglx@kernel.org, will@kernel.org, boqun@kernel.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it, tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org, longman@redhat.com,
	ridong.chen@linux.dev, tj@kernel.org, hannes@cmpxchg.org,
	mkoutny@suse.com, shuah@kernel.org, bigeasy@linutronix.de,
	clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v13 05/36] sched/deadline: Keep a departing constrained
 task until its next period
Message-ID: <axAxdNEE1Q2OuxNQ@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1796146461.git.mathieu.desnoyers@efficios.com>
 <835511935d961be832cbaf24e902762d1926e611.1796146461.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <835511935d961be832cbaf24e902762d1926e611.1796146461.git.mathieu.desnoyers@efficios.com>

Hello,

On 01/12/26 12:43, Mathieu Desnoyers wrote:

...

> Fix this by keeping the bandwidth and the deadline of a constrained
> task that leaves the class until its next period. task_non_contending()
> and inactive_task_timer() wait for the later of the 0-lag time and the
> next period.

I went through the patch and I don't seem to have a correctness
complaint about the code. But I find the patch somewhat hard to digest:
about 100 lines, half of them comments, and a 120 line changelog :).

While thinking about it I ended up with two fixes we seem to need
anyway, and a question about the approach.

The fixes first; neither is new with this series.

1. check_dl_overrun() clears dl_overrun with a plain store, without the
rq lock. On x86 that is a load and store of the whole DL bitfield word,
so it can write back stale dl_throttled, dl_non_contending, dl_bw_oncpu,
... values. On !RT the window is a few instructions against another CPU
holding the task's rq lock (sched_setattr(), rt_mutex_setprio()). On
PREEMPT_RT the task work runs with interrupts on under an rtmutex
siglock, so the task can be preempted between load and store and the
stale value can stay in a register for a long time. Clearing it under
task_rq_lock() should do (siglock -> pi_lock -> rq lock is already a
valid order, from signal_wake_up_state()).

Fixes: 34be39305a77 ("sched/deadline: Implement "runtime overrun signal" support")

This is also the reason dl_inactive_pending is a bool at the end of the
struct (8 bytes more per task at this point of the series)? With
dl_overrun fixed, it can be a bit like the others.

2. sched_dl_overflow() admits a task coming back to SCHED_DEADLINE
before its 0-lag time with old_bw = 0:

	if (dl_policy(policy) && !task_has_dl_policy(p) &&
	    !__dl_overflow(dl_b, cap, 0, new_bw)) {
		if (hrtimer_active(&p->dl.inactive_timer))
			__dl_sub(dl_b, p->dl.dl_bw, cpus);

so the new bandwidth has to fit on top of the old one it still holds,
and a round trip with the same parameters can fail with -EBUSY in a full
root domain. The in-class branch just below does discount p->dl.dl_bw.
Discounting it when the timer is active (and, after your patch 6, when
the recorded root domain is this dl_b) would make the two consistent,
and would also close the window where patch 6 counts both.

Fixes: 387e31300b57 ("sched/deadline: Fix the update of the total -deadline utilization")

Could you add these two as separate patches ahead of this one (or I can
send them, if you prefer)?

Now the approach. IIUC, the only thing a returning constrained task
needs is its deadline. A constrained task that sleeps in the class and
wakes after its 0-lag time never gets a new period before its next one:
before its deadline update_dl_revised_wakeup() keeps the deadline and
scales the runtime down, and between the deadline and the next period
dl_check_constrained_dl() throttles it. The 0-lag time only drops
running_bw. A departed task loses this only because, with patches 9 and
11 of the first series, the release at the 0-lag time also clears the
deadline.

So, what about keeping the release at the 0-lag time as it is now, and,
for constrained tasks only, clearing the runtime but keeping the
deadline when we release? Something like:

	/* in the two release paths, instead of __dl_clear_params() */
	u64 deadline = dl_se->deadline;
	bool constrained = !dl_is_implicit(dl_se);

	__dl_clear_params(dl_se);
	if (constrained)
		dl_se->deadline = deadline;	/* runtime stays 0 */

A task coming back then goes through the in-class rules:

 - after the next period: new period, as now;
 - between the deadline and the next period: dl_check_constrained_dl()
   throttles it until the next period, for a wakeup and for a runnable
   return (it runs before the ENQUEUE_MOVE/setup_new_dl_entity() path);
 - between the 0-lag time and the deadline: runtime 0, so nothing left
   to spend from the period it gave back.

The bandwidth goes back at the 0-lag time as today, so admission of the
returning task is a normal check (plus fix 2 for an earlier return).
Implicit tasks are unchanged: for them a new period after the 0-lag
time is what CBS does in the class too, so clearing the deadline is
right.

If this works, the timer restart and dl_inactive_pending shouldn't be
needed, departed tasks wouldn't stay around longer than today (one less
thing for patch 6 and the rebuild to deal with), and the change looks
like a handful of lines.

What do you think? If you see something that breaks with it, I'd still
suggest splitting the current version: the bail in inactive_task_timer()
for a task back in the class looks like a standalone fix (exit race,
already on v7.4-rc2), then dl_inactive_pending on its own, then the
rule. Reading the state once in task_non_contending() (it is read up to
four times now) would also help.

Thanks,
Juri
