Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420143;
	b=wdSrx3WgdmitNNSb91BBMgY8OSRkG5DqxvGtlu1EZDujl8Ov6IXhSaie5RlXfideq6+O
	 bXB6VE0oCxTEmGsPOOg18Gd33Pzp3D6ZBHuKc2kTf2XsNXbFHQNcPRhW2ZSueikRRx8zN
	 tCx9woQlX8y6rH5Hbdu8QtxQD7UbqNGb4H7IBUe3nbl/bFzfoDztwVpTCjK4EbE/ilvIR
	 KTPDbIwuRLs69SsaAj9lsSWohNQ+v61qytcpf7idX0gXmXMdTkOfVJSt4ZFca8Dk6BFKa
	 vm36sbVzKhJjh57A9cGEwS2CXqQKVWseb9bZrvdqiMlPsdbu+hSvOR6FOp9ItyjA5Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420143;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
	b=3I5MKULv8muNi6jXsrLfXGNcgynQeg0eofmouYwUX8Uh0qUBoeq/V74+YEtK3cE0rwvv
	 OYp7XNDWQjKwe9DRv6JQbMng8RsP9CRqvsGQo4SuE35JwFGvKX7Y7j+0Pjzz6xDJ3xNXV
	 Zqpn31Asad4+VWYdj3g0vEElCQLuQQCgLarHvvCYQNaXFb5TVXsb18bPJJelc9/k8womY
	 Q/CMA7e3ZHTYs0na4oXboI89qtwc9G2B0yU4c4D7EhBw/xZ2BAu7I4Z5w/GTXWY1vSjlc
	 daQoh8qRNYQFY8PIMdN+PzcLoUhPZjNCnZtXm41dpxRl1RrArsSh6UHA2rpIooSYVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z03XrjwO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="PRY/BI+C";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B132B606A331
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 11:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B132B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z03XrjwO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PRY/BI+C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797420141;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
	b=Z03XrjwOiualaj0v9Vm+JiWnu9E5/MNhhJ/H9m3XmOFE+ceHNPUB6Ol/Ym67w7c9cFLRg/
	m+h+bG5cWIzHAqVxneWaxGdjygGSJEyfRxPiA8z103vCHM873liq+VusVc85pN1kHPRVQe
	wrIpwZfyDQjAm/hEW7zrEqcJvcWswWA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-27-qS4iLEczN1WrvGeNHYvNxA-1; Wed, 16 Dec 2026 11:22:20 +0000
X-MC-Unique: qS4iLEczN1WrvGeNHYvNxA-1
X-Mimecast-MFC-AGG-ID: qS4iLEczN1WrvGeNHYvNxA_1797420139
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4915ba023d4so1358918f8f.0
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 03:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797420139; x=1798024939; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
        b=PRY/BI+CY5bkV9Ht4eZ12jSliIuDq8vT4WLm7BWh91yoMMRfz0qQd7Hj04yBpQVpJD
         w/taK60BK+V0hGrWICxuEqbsNBlVUTzCJlkoeEDxYO9qAWlyJP4XNQl/Dyg7xdADkpTI
         XlUqqJmVNlj/Lk9Ve6K5Q6e682aVcLBCKNmub+XQZhgaiOSp6JTgxhqnhP6r4App6tuT
         AlBI1SKfiSxd5caELrZWr6Z4Uf2Kjqx0uPLbU4VreKA15Q+kSeoXI3HmTS/dGNbuByBv
         ZNYUSLT+tnWZjmamLbOmQA8RMur19KqEHeFwEB3tEi3Gq8IY7WXYCndy/VfmtA94YIea
         HczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420139; x=1798024939;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFfqPv2RWqRw/e2lwkL+Q+lwcELYeJ74EXUERQhersc=;
        b=PhSoZIQxzL1ZInVnCh16LNb45QvXn3zSQzawjqxtPSkznRzGmgBzQ9CecBmWQAal8P
         7kLCTmwMle1LQMwZgySGfvQO0yf7A9G5Mf41ARUPYLzEPPY7fV/Iu+oEWtkM+NRqVJ50
         P9H9yCqe61HeK3DNM9W4fnCryG2hZguvu61y+hFjmNB6Q8CVSHMyN8kQwbnG2xP8TpME
         DoK3Dp4r8bQsR3GDn4B7m57j1KaGHfKFMyZWYWLvkmbM7Z1mR+BVlT+UnPGWvsRsKg9b
         Ki8iXX5wHydcLL5u6Zz0FeHDipsWloFANIxxQ5Xcn3BViaPsf9oCw7McBLcATycyb8Zr
         mP/w==
X-Forwarded-Encrypted: i=1; AL+hErHOZ9yEOK0pI76uROS1QyPfw3W9LAQ1BSr2V6I9EqshB9vgE7lmf/5dZQzS1eyEIoIey+24MzqI@vger.kernel.org
X-Gm-Message-State: AB4q+uEuRZD5nRf8d6bA6GKhFXwz9Sh2iHj1xQ+0iaeJSwo7GHPpb6Bp
	vFlGUI2A9iPgxuT8TQNYdKyOVLxtcu7xocoX2/VVCPyBFT6fjrIWKm/U9EEF6LfVORRsb8NTd4L
	Xl1ndKHeyRY85o7brgDS34s4BXhFoSLdQiWi8LfqFnG6nGODquQqxd07diEw=
X-Gm-Gg: AZFdTZcoaU8cUDpNMZ8hMvVUrupOtdK9tA2EaIBQDWQXyKS3JWc567BsfH5KcqzJ++1
	rtaPF81LGosE4DYU8yYzuA5C8+NsYKXp0SANB2Sh8RWeq/7sdgEYqCFWb0z5IpKcLI15au4v5Q6
	n0Y/Bzj1fO2iKTmwRanUkqBfn30nRCDeP32H5hhxu5EQ9yn+Z9zwmQgEtedPDSXEAU0vkmlTRFz
	3I+8lGy1O5DqMZHPU6EU8yCZS+Kd75dtHwLEn0mRtSbJlt0mwYL7OFRYXwXAwzq4bslSK5IC3o4
	bypvba0C0U7BWRja61GyygciCheP66rri/rRI+4/i2jG/el+lgEXsnC764gwnE8lqwmayxtmYRX
	BvbZPPT63CQaCONe/OGo/Rno2fOvdF5nvtHF4GaCAPzkYTTrUOo8MXT2fuo3O/x0HHmf/NmBEq0
	+G/XTziha928v6BQ==
X-Received: by 2002:a05:6000:45c1:b0:4e9:c152:4234 with SMTP id ffacd0b85a97d-4ea5cad33d0mr3332511f8f.50.1797420138564;
        Wed, 16 Dec 2026 03:22:18 -0800 (PST)
X-Received: by 2002:a05:6000:45c1:b0:4e9:c152:4234 with SMTP id ffacd0b85a97d-4ea5cad33d0mr3332465f8f.50.1797420138232;
        Wed, 16 Dec 2026 03:22:18 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm4932364f8f.58.2026.12.16.03.22.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:22:17 -0800 (PST)
Date: Wed, 16 Dec 2026 12:22:14 +0100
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
Subject: Re: [PATCH v16 08/58] sched/deadline: Leave an active task alone in
 the inactive timer
Message-ID: <ayJ0Zr04tSOTpa4J@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <bd04d1f3cd84ae3cf40d49944e1edfbdeac1eb87.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <bd04d1f3cd84ae3cf40d49944e1edfbdeac1eb87.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The task woke up, or came back into the class, while this handler
> +	 * waited for the rq lock. Leave it alone, even if it is dying: its
> +	 * last dequeue needs its parameters to remove its bandwidth.
> +	 */
> +	if (dl_task(p) && !dl_se->dl_non_contending)
> +		goto unlock;
> +

Thanks for splitting this out.

Minor nit, probably not worth acting on: after this, a task only gets
to no_task with dl_non_contending set, so the check there is only
needed for the server. Fine to leave it as is.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
