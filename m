Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353249;
	b=HOWE0zKoh8kBkzPAgKlAXShx2MGLMyzM5a2vB1Rryx9ZJc2yM8GxvfQaDzApTRHDD1CL
	 1EbOLYDoS1Nxdm+zwcyrZ5FajbUOBkj3nY7Y28jvSGYMnCh6E5pTZ0iUOmRCbH7Zjznc9
	 cwJ0pvJ6dtdbuBM0SZHrIdvUZfbtCIUbnizv9Y9YfmCXVNxU2V9qu/zRkZGmJv84LObu3
	 ZU7QZRRFP8u9lv1amjAGq4/2rVMeOTQvJ7WyZgynRmNRTk1BvaWDQnUN+znYe80+2de87
	 RbshEphapmoyc8cE7OKqv7zTYltD3W/eroHk+1hXaLxjsiXYZogO0asaoc274wvpREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353249;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
	b=Wn1J5vyMIFFBDBagnXtUIYM+tgkrerRMx0FcojQNyvO0lLrJpXs24mgdPuBZNYG9zcwC
	 UkK59d6pJWcxEIdUMl5KXDdbrc66wY0++ni7BV0Bh9oHDB34onDn8Zu+YuB+ZE9E8vuOC
	 6jqc0MNlHkhIqPtAtZqkKHpiSQlC5QwKfUWDI4sfG72T/sAozHaWtnJTIclKNe2y7GwiH
	 r8YNAr/tGKr7m99Xd1GMNPzf8EV4Yz+q4ru9iTWxH2z6MpcteOcbkwz4vfutll8TeqGx0
	 oTcKVOfs3xKPfJ7iiqMKToubhnBX7K4OOK/2kC45KxgfLWtBx6DMCKc1CxDnkkoFpFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X84WRtvL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pGVoEFV1;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99758606A31F
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 16:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99758606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X84WRtvL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=pGVoEFV1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797353247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
	b=X84WRtvLljXVH6VZIBZoV0ckmKsIkPRw/K47X+3sJyI0Vmbfh6X17e0kB+R5zq01w+kBvD
	EwRiJbEgGdWXwhk/eiVkjfI3k8d9H0sFV7miFueMVpx9y2g4BQJu8uQKAegglHw8Dgwvuo
	ivCZ38YONo7gwEQDwJnJuqU5kMjc8FI=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-607-8X2OC41ePY6oWbvmCayN1w-1; Tue, 15 Dec 2026 16:47:25 +0000
X-MC-Unique: 8X2OC41ePY6oWbvmCayN1w-1
X-Mimecast-MFC-AGG-ID: 8X2OC41ePY6oWbvmCayN1w_1797353244
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4e9a85bf034so380800f8f.3
        for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 08:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797353244; x=1797958044; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
        b=pGVoEFV1YZZ2PlJ++4GKYZ9h5CEDMvkBmvf8EtxnvsC49UREHeFx2WDGwT7/FI2uxT
         n5k7B/PHBDZ2pKYJQnAZXfRtkeoJO12OTREH0XXAPsMZxoz3iWbgdZhanxd1FJG66CQL
         7C0XYemr5CrPPgN01uLa3owFo0UNha8hstJ7AJz1nNQgE02L+WjRep0C+rIP/fE9f0YM
         5nfrRodtH/ELsDCX3nJd0nbzNbmc7NsrscrWTnTaTRoigGKWhbMXxfi1Ti4JctUlAHPA
         Fhs9KM/r7YqQ91pXl23q0qm85+RtKUaxP0AWAsceB6ZOCX+N2tb7OHBjigvxvXM6279x
         C9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353244; x=1797958044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YfzhdD8jOxr5VZAc4joV4hPz18KTvEK5qTZocMxNvA=;
        b=JvNLL6KRTjeA6Ypm6aCa5DewjsMQ9KcRfme1ls+kkVw1gF5Jz8Sxeof8RMj2KGb4ae
         J0j5ZpnJOY44CQlc7EBOgx0cBi6T5fcpoTTxZxEhZb8T3FPuGG5skaouQPB+FHn6S+Fi
         0NnHyA9DlFsZW4V0hA04aYvxX0095BifjZXPmSfVRUNOxkCxyi5Ik0VqUTNkFV+AJBWp
         3HRsZR3vVQxtHrME/FG8f4hzrQmO3S3l9ucaVCSu6RoVGmpqNq1T7J2N82NH2aoGglK5
         4yeRA58a/ZLMa0sSObWCC8tX3SP/e0vwqgMXxIqv5NtHllWD6uzl9pfE1saVcFWrbQ+k
         SAXw==
X-Forwarded-Encrypted: i=1; AL+hErEgvXwc5gSyvHcXYdPXstNLXP958huVGle+3r5AED4iCsNFocv//YbrZ+ZWWO2O/bJ06ZF0kjfl@vger.kernel.org
X-Gm-Message-State: AB4q+uEQRiYxYs4njKfhrqQfnZ1MC+VhtcY9TlO4fu6BTm+vH6Pj5ty1
	yBMm/vLdbm4kQU4t8JQnljTHOHYwRKwCJY7IFRTBAvqdghYUORdBN/3eLNaj/vfFVBnkuHrgzZE
	k2pqzXh35enZWPF3XykW9OCL1DzdcmPkmOoKAGtQyClUHU1WECVJtEFCotBQ=
X-Gm-Gg: AZFdTZd+Q4dMWqePv4m6RYUkU8E7Ybc67jGbr++2hvaW2YCmgcWTPzu3ngd9M0r0DCT
	JTk/5ak4sY+MMM4V5VXsndV6uX0ige4Y13mICgtGUrInb6Qe/0HRQPpKAFl3NAf0fA/ABP/NuKg
	Fri7emKvNv95Rglm1MGuL5E5S5BFzoOe41rciOMnzZElAELHEGGuesSG6dSFGQoTERzUPPH7r2P
	bMh0gcI6PNh9fZz4H4ZjkgNyXjfJ6QwuuFqk7Xb12WXWoO6EGHIU/5nNpmgiiFqkZqGlBDDBTyx
	b8nX/q3AnyM5aJHE2Hl1Wg2XmjwFfOpRNijCmQmqPeMHdNBq+RSwvX20AvPP6AGq9rsh9y6SylC
	M/5TulAPa8g57pcLN+8WVELcNeODRiAB04pQ2DcGwHinvKo65DPl73F6NqfI/uDdvSRco7piQIq
	54BpIDUR9edR24yA==
X-Received: by 2002:a05:6000:22c1:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e5594a510bmr17186526f8f.12.1797353243824;
        Tue, 15 Dec 2026 08:47:23 -0800 (PST)
X-Received: by 2002:a05:6000:22c1:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e5594a510bmr17186466f8f.12.1797353243409;
        Tue, 15 Dec 2026 08:47:23 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm4607706f8f.44.2026.12.15.08.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:47:22 -0800 (PST)
Date: Tue, 15 Dec 2026 17:47:19 +0100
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
Subject: Re: [PATCH v16 03/58] sched/deadline: Replenish a throttled task
 boosted while asleep
Message-ID: <ayFvF3WjBrPnx2mo@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <c6ffd05c6ca4b6bff30d147de25b0b923be7efa5.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> @@ -1346,6 +1346,14 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
>  	p = dl_task_of(dl_se);
>  	rq = task_rq_lock(p, &rf);
>  
> +	/*
> +	 * The timer was armed again while this handler waited for the rq
> +	 * lock: the task ran and was throttled again. A refill now would come
> +	 * before its next period. Leave the task to the new expiry.
> +	 */
> +	if (hrtimer_is_queued(timer))
> +		goto unlock;
> +

This looks right, but the race seems possible on tip already: a
boosted wakeup lifts the throttle while the handler waits for the rq
lock, then a deboost and a new throttle re-arm the timer, and the
handler refills the task early. Maybe a separate patch with its own
Fixes?

...

> @@ -1363,10 +1371,12 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
>  	}
>  
>  	/*
> -	 * The task might have been boosted by someone else and might be in the
> -	 * boosting/deboosting path, its not throttled.
> +	 * A boost overrides the throttle. enqueue_task_dl() lifts it when a
> +	 * boosted task is enqueued, so a queued task needs nothing here. A
> +	 * sleeping task can be boosted and deboosted before it wakes up.
> +	 * Nothing would lift its throttle then, so replenish it below.
>  	 */
> -	if (is_dl_boosted(dl_se))
> +	if (is_dl_boosted(dl_se) && task_on_rq_queued(p))
>  		goto unlock;

I wonder if we need a refill here. For a queued task, enqueue_task_dl()
handles the boost by lifting the throttle, nothing else. Could we do the
same for a sleeping one?

	if (is_dl_boosted(dl_se)) {
		if (!task_on_rq_queued(p))
			dl_se->dl_throttled = 0;
		goto unlock;
	}

The timer fires at the start of the next period, so the deadline has
passed by then. Whenever the task wakes up, boosted or not,
update_dl_entity() starts a new period with the right parameters, as
for any late wakeup. No refill from the donor's parameters while
asleep, so it would also take care of the overrun point already raised
on this patch?

Thanks,
Juri
