Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419009;
	b=iyQ5HKS2WmROgIQlPUUxu2c/ZNELp1prX5NhHpEbyxEo1ZGE/ElqEeAR8HicJxaCZ5fU
	 j8jruLcJMuXVhmMSaMgNk9S+69s8981SrJxlRSChfZHGsHcjsICmS2gXONyZ4+JMmEdLw
	 BijsIJ5gRdywG6E5Y9zRq4twZvJFbxImkKd03+hfcVnKgEQ243NY8TD/iIxVGM0N/zXjA
	 KJDeIHNORQLvrSYQxncTDGw4TzZPCZyF/xO6WWO6sDanrzIeFVOPkMBz1bO7JCS5GIK2V
	 0ejfHMIeZgINfXilr190cTdJj6/mkJ32fTu4MtckwZOep+BI9H3/+aYMCfO0VXo4JTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419009;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
	b=KnxcJR9JrgpSPResoNDc3gs5M6dUJYdjVWX6llUZCbPtcdpdRRMVFJ92ZxdLM8RuDQQa
	 FmdKwKQ4oCwMFAmJZz6QWgPMkQ1gibZNJY1L32qxZaRi4M0VkoVfyt56RIF28hHV0foIa
	 ofyRAW9L4RFGAR3VMNQ4W2w+ZT5RLN0PxWXvTLsp88IjzqQtYCEMd2F4v4k82MtzlGRRJ
	 vVIVrR+25GnQ5EcwjvNdFNYteywPJIiORCai4DadWSNuX3kAM2rjYk2Twvnp0KM8ep353
	 4nblPiFTWzXZQs33p1L87mOkzlFyQHH+4gKS7CZGDnptkER6YPOlkEKDz+TSrlVnb9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QZJB+NtT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MbUYWl5x;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6C8606A329
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 11:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6C8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QZJB+NtT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MbUYWl5x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419008;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
	b=QZJB+NtTdo0vaDq68QfhSOoAc0R0caOQ+wNwiPaead2k7AMXIsevs5BtYlV9geetngKF5W
	FflSxzLF1sqeReYgjEwFoZRI0B2C3al5MBIEBA5w0dGToNwcwCXrosTk+ThvG/EG8bXR6w
	DgxOVjWlgjjp/fuMlyQRaOkJiO1Mu5c=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-203-tTGgBZ_yNOizPLXc3gAKlQ-1; Wed, 16 Dec 2026 11:03:26 +0000
X-MC-Unique: tTGgBZ_yNOizPLXc3gAKlQ-1
X-Mimecast-MFC-AGG-ID: tTGgBZ_yNOizPLXc3gAKlQ_1797419005
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so17828215e9.0
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 03:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797419005; x=1798023805; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
        b=MbUYWl5xYIF90jroJxdwY9ywFkiEY3SdLCmFZFeBF1ISCfg/A2VH3u1h3rANGhGyjA
         0cXJJ//GnT5+JNB6fFFkhhA6if9NROpo4guAgz96lIYXe9EDZmADGJOh5QKYGvFJoikN
         dco0ZKc/7ojar949IaCj8FEwqXXcqJRDYkH8uN55CfsYCarJyIW+8B2efB8Ky6uCfANS
         YBnuB6TOAoT/YgvESmTw7QjwSKaBbxhwz0SERX5KMDwEOtYugXfYo/zhoiUAap8bi2Go
         7GhcDItqMsL5UPX9IVRqbIqlbgmQrmU8OTrn/wQv5mwhWN7n+GHiMLpUuqs9o+2qyWVU
         qmYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419005; x=1798023805;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4Zg8WvOwTFh3Wvn26JIAob08J7FYhIyjE6UKCYRP1o=;
        b=Ee2SwlTeB9u/urCdjhi+Q8NGYL+ZunnnMcbZIE6Sdv2Wb0qVZrinVvzuqwez/EYu5J
         QlDRO33d01rM7ZZL7/EKhgPwQYjbl4YOV6ELxmfF2c1awLBBQJ2yUycSGuWv8IXHpoSk
         +IzjoTbUSTj251dNzT5I7av3X1ABh1QhXPkS6iRs29wtsbFo/Xo8AzWfuHk4HJ9TaFP2
         cQmtf5rWahHe2XtA1TtqzX5YxvgUE2CuvugE7Lh91hGNvag8I1jDRTmrbHjucn6Ta52B
         BMgB4SSG/OY9kNk+3q/m/j05arydbXHKomiKOFxTCD1jsnFMNCuzqyc+eMgIKxi5tjHQ
         eyQg==
X-Forwarded-Encrypted: i=1; AL+hErHpK2vbPvqiUxWm3oIM/GO7tI55tpKNe+tKyaMHkPyBY+DgWo4D1rK95Ltefje8+UCqD+FLi5Ok@vger.kernel.org
X-Gm-Message-State: AB4q+uGwm6qrG/TP5ddj178T56SelpMFqCZ30UkIVjlRgSJptP97+Trb
	shKtQXsJBGlaQ8SA+FO7aB6+nqUEdGPZNYXu4e61Fz3sdWF4eHBWPIjrICMLFo9MYc06t3ZmDRS
	Xhcjw057K2v/AneaA3XUEVmyhWSrA+uSvszDb5ew5YhkkzQL1YYBKeQN0Qxo=
X-Gm-Gg: AZFdTZd6IiHzkqbkN86XXb1UwIJE9wzPv+xk3yE8UPADTa511gLN2eZWP0wwdtRIxU/
	bvYlBXCtrJyIQRvJtchh2XAi4Kl90Qcq+QF3M0Wj93Gd9AHIMY0FhYM7E19dImqX2GJeB3yLdlz
	0m2/9eaxmWAod6mekboqOVmg+Nk9TM9y6mEEXW2OuCdns1Ij5QmDmq7atryMi/rknAPHDsB27su
	niFeiQOfnaNMn/pmLVNuBG5JTHuOkA6xmfxF1ktrS/twfsVNX0CbwdrYRo59Ij5lC2o0SRew5Me
	Nh9kDsjFu4iK4IhfgcQ2CxbPrp9h/aahJAud9o0gLeM7VijIvbhvdB3cytEIy/pku3ZMkf9XDOK
	5nts+bF1nqdpiYvon+KwE29SdjQtbI41sxfvBqh9q743+AKqJHX4iqjxg/jOI5bhB6ceJ9Qd9i0
	phpnBsWN06h7diLg==
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr36509975e9.19.1797419004990;
        Wed, 16 Dec 2026 03:03:24 -0800 (PST)
X-Received: by 2002:a05:600c:1d07:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bd936bdbeamr36509185e9.19.1797419004455;
        Wed, 16 Dec 2026 03:03:24 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm151969655e9.7.2026.12.16.03.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:03:23 -0800 (PST)
Date: Wed, 16 Dec 2026 12:03:20 +0100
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
Subject: Re: [PATCH v16 07/58] sched/deadline: Admit a returning task without
 the bandwidth it holds
Message-ID: <ayJv-DH807B4uIqU@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <3cb41dd95aaf0ff738c39689e3182dd94132c400.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <3cb41dd95aaf0ff738c39689e3182dd94132c400.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * A task that comes back before its 0-lag time still holds the
> +	 * bandwidth it left with. The new bandwidth replaces it, so leave
> +	 * the old one out of the check, as for a task that stays in the
> +	 * class.
> +	 */
> +	old_bw = hrtimer_active(&p->dl.inactive_timer) ? p->dl.dl_bw : 0;
> +
>  	if (dl_policy(policy) && !task_has_dl_policy(p) &&
> -	    !__dl_overflow(dl_b, cap, 0, new_bw)) {
> -		if (hrtimer_active(&p->dl.inactive_timer))
> -			__dl_sub(dl_b, p->dl.dl_bw, cpus);
> +	    !__dl_overflow(dl_b, cap, old_bw, new_bw)) {
> +		if (old_bw)
> +			__dl_sub(dl_b, old_bw, cpus);

Thanks, this is what I had in mind. The check and the removal now use
the same condition, so they can't disagree.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
