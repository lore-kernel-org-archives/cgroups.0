Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057234;
	b=0luIMd2FyxVKppr+LW2da9Frhdijn9An+zXL8ZSfcl0Y+/r9SV7WtT/qwy7xG3BZ5Fd2
	 xA3x0PBmuPGcS4I7K33eQEs/LhumdwinsmSK+ljnAb9+rpQulmrW3yJOfUlMVxEwiEUL5
	 dnlLWMx5sYZtr4YhjODgkHsBnHHlsAk0rGrAz5TYs64OGIndh0i0ExI3aSMElhiiGKsW3
	 85o1l6nFP1+NW1sqjkUPzE35BLDRfpf6xhRTqUW1XJi9oWvVoHrALV6ET/jcBEHC1LOPw
	 tst/X//MgxF1zu3Sw8RdyLkdyyex8aVHhHGdQoeGD/duWFhBtuM0EYY/Tl+hBRQ8K1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057234;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
	b=IS0NxBurJGUrwPBuJF0aRn2hZDxuJdfce+lL50o+2AgNCPpY7tBsZ7F4NcIq10CfWgIx
	 of8u9cNmDzR9FqgJIaouvKo/vxKLu0GTEayRgvJI00wRIUOjQqWDroR6yJvmmanjIsv6Q
	 gZrrHxFN2Mei2A5hPjXn598g2n30WRVZgP0h7nwz2WyX6kZrYSMSs9KRsOcpGIfyMmHs7
	 KVtWzHmeOuiYRMeut/Uf6oG6b7AwQBahRr0w5/m8LZgc6P6v+3iLNYyjXxLlCwqcTl8Xu
	 jXKB6Z5YRqtIDF+tup5ObjCYjoEM32n1tLHlEBd+xB+P5cFrTF0COU+bk+3hs2zLv4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BMnwP8dJ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oo4syQQj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDA3606A32C
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 16:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDA3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BMnwP8dJ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Oo4syQQj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796057233;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
	b=BMnwP8dJUd9xDcxJlouLagbQqBbhQ/q7Xs/FOOqH6tLEUf95E9sDngvwFwYhcPJkaMRcUw
	p31Nb36tp9Hb06kO8/ccVyePIlVlQ//QxfX+ajaocCle2ubVeON1fyJIZn7kk7b0DvKY38
	G2zQrCLDc/pVlrebohTqJvnKCZjqN0o=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-158-Li10u9E2MPuLF5exHTWfZA-1; Mon, 30 Nov 2026 16:47:10 +0000
X-MC-Unique: Li10u9E2MPuLF5exHTWfZA-1
X-Mimecast-MFC-AGG-ID: Li10u9E2MPuLF5exHTWfZA_1796057229
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb68d624baso70705045e9.2
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 08:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796057229; x=1796662029; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
        b=Oo4syQQjpXz0qYSgsiA3RljGPCZiTjjJTtGYkqzSssr3d/M3hsXrxL9SsghBY7wkS3
         M8xX/VoS2nJtWTfWpFE65A21SLYAEMMEno/FJjmoH5aNjpsnorfZdZ5a/zTJlQEf8VcA
         397JSzfMxCRmdfVCW97wPQB6s2f8mnYm03iJyUrqb5eUnFmnI4Yt4SsIRWPQ1wmvx1ma
         vR9Sh3zb7McauXDaZdlshAE15z0QbM3AtF9rNp5C1tzFOso5XkAkSlGxdS4p0ufj33ji
         QUXIvT2tjN7RzskG5zj3RAFBwDTRn0FyUgmc3YkjUSOa9BuEy2col6HIVLI37oz4v0f/
         9kCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057229; x=1796662029;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R9N9YnOZFX984/dyxCOxd80P6hbJbsbMPxRdBzLvUdk=;
        b=Y/FjyCVZCKITo6SD6nWv2vaH9/ayl6Y1KD4BPRUlnK/nuJNsNeIPvLTBRLgOzIwTDP
         UMl/MRYYwqfQd40yqradv6JBjrLqGUxr9iWnV3Nas1JBACViT/+vOmHyF1eOhubFJUR+
         FXp0+1eIeJKUuxOHRp0qFvFhyFkapG7IAL4g/IqhfA+yIQj24EC3GnsQHIjRdhVP/Xu9
         /yS+5Quyn7R/UQcQWAFluBxzdusNSHfexsDMv+HGe2ZVp4CmidNTPi55LBdQckR5qAR0
         qKdciFdNpz+sX7ULHKlXeB9ZWMBek1n0+or9Q9M2Wb8nNqAa68tRrnNZjrwGcjyMCPlR
         kknA==
X-Forwarded-Encrypted: i=1; AL+hErGdb191CVlZOBc6sUOOC032mgR3zJ1U9cxGz++KwfdeSkGBuYWUfLUICGVRyKc0/lA18dnjYW0+@vger.kernel.org
X-Gm-Message-State: APuU4Z+JRtf0bTzng/3NGBXD5KiGyEv5JX3VW+TNO+UwvPPGkgBPAlqN
	iSjlZ0JQbxxC2/p5/T5XIu8OzVbRyHHAlyjuvGVJf0Y6VYI6muGNWw0QKJk5OqCSKgDAiXr28EN
	H/F8eVlugX1/1KFaHmbeie1xgnaoMvhJVkKZ+n4zBQdZRh/qWZIrcZIA0sHo=
X-Gm-Gg: AZFdTZflj2Ffi+/EnlHurusa4+89zkSNLDX1ojGjQxCmDv2ovVwuz2sVtfIe3U/8S73
	mFPJdQhgOF06ftmDf2jAg0nso6Ukz6XCSfBmeMIkVrlYypn/5SXLVhuv2U6OKCSQF/rd4E9Cm7N
	Gt3R2H4znpTF/4DbMK11Gk0azGokhIEOBIRPlznllRF8+7cvpHYy5hsl615PpAv3ucBM8FuPVr8
	ngulKXnzbXo74lfASiOovXC1NTsjf2zTe2Uxx9+WOCTzEas+H6io+aDVYU9TBgpF2Yi8S1X78fZ
	p5zEXnKTct0xs2bk9+4k9sMxwDkeTnk3amYAJncitvqwvBdxJHjkZ2T/y1DvDm0LNTpSBATTwNL
	khuj+7Mvhf0LawvB5mW5YBFGR8DvempO7zj6WZW0mAUUojEoHhu4N9HNBy4++xVj7+IfgOt89HR
	c37UiX
X-Received: by 2002:a05:600c:870b:b0:4bb:c3b3:13c3 with SMTP id 5b1f17b1804b1-4bbc3b31449mr84436545e9.32.1796057228849;
        Mon, 30 Nov 2026 08:47:08 -0800 (PST)
X-Received: by 2002:a05:600c:870b:b0:4bb:c3b3:13c3 with SMTP id 5b1f17b1804b1-4bbc3b31449mr84435985e9.32.1796057228439;
        Mon, 30 Nov 2026 08:47:08 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.146.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm802328665e9.2.2026.11.30.08.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:47:07 -0800 (PST)
Date: Mon, 30 Nov 2026 17:47:05 +0100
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
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v12 25/43] sched/deadline: Count the 0-lag time from the
 next period
Message-ID: <aw2oiW0VDlbUiq7N@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1795771147.git.mathieu.desnoyers@efficios.com>
 <6d4923bb2cc2d45c2b06e81a9246a77bb9c60cab.1795771148.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <6d4923bb2cc2d45c2b06e81a9246a77bb9c60cab.1795771148.git.mathieu.desnoyers@efficios.com>

Hello,

On 27/11/26 09:35, Mathieu Desnoyers wrote:

...

> Fix this by counting the 0-lag time from the next period, with
> dl_next_period(). Update the formula in
> Documentation/scheduler/sched-deadline.rst too.

...

> @@ -1756,7 +1764,7 @@ static inline void dl_check_constrained_dl(struct sched_dl_entity *dl_se)
>  {
>  	struct rq *rq = rq_of_dl_se(dl_se);
>  
> -	if (dl_time_before(dl_se->deadline, rq_clock(rq)) &&
> +	if (dl_se->deadline && dl_time_before(dl_se->deadline, rq_clock(rq)) &&
>  	    dl_time_before(rq_clock(rq), dl_next_period(dl_se))) {
>  		if (unlikely(is_dl_boosted(dl_se) || !start_dl_timer(dl_se)))
>  			return;

Nit: the patch also makes dl_check_constrained_dl() skip a task with no
period yet (deadline of 0), which could otherwise be taken for one in
its constrained gap right after boot. That isn't obvious from the code,
so maybe a comment before the check, something like

	/*
	 * A deadline of 0 means the task has no period yet: this enqueue
	 * starts one. Skip it, or the check below would see a deadline in
	 * the past and, while rq_clock is still below dl_period (right
	 * after boot), throttle the task until a next period computed
	 * from that 0.
	 */

and a sentence in the changelog?

Apart from that, this fix maybe should go at the top of the series so
that it can be picked up more easily?

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
