Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432864;
	b=1P5c46oSM8iKZpudXAIH0xYrcDwY8VewFQs5oEUiZtmuily1ntmLt4MY2VH4tq3EmwtO
	 Jj3zeRNeN7TbZ/7dmJDxQ7pANxTmBt/Gry0fX0BROpXB/rV34kviiKYWK0ogGjiaZlVFI
	 pKTyFTn6Qd2HaITSj9Vez9mGGU+OBFHysuTB6xrIAlRNzzd4lNPmMaAUvMcmazl/VlzXO
	 Z7P4uIyqjP5/1iRheSZuYKO5fdQiSfYU077rE80KqFX/R9t/ZArGlPP4j6gg56Iy9IWCl
	 fjpMcEzhJDdwGMLZFaAFtj9x0grfMRO8bv64Y4wBIih49ScuvJxnWz7caQCqLGMfV3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432864;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
	b=x/SHwd/yCAGxSY+ACpnv/+kAKUIQ9TGD3LmAL+1t2L8VyXIpabbikpkAq4iKq1dxdhUJ
	 rzFOl6pF5+VGECfNczn1SR6iO65IprJrVBIHghBuM3zmMV95dfr3Mkv6NrsEj03Bfd5RY
	 w4F6WuQwyQn5X8V8i0ZgWt7d0H4fIeJdJHxolr3tJWyg9Yamd2hyLl88m56ez/eZ7/Xn9
	 Lfa8Uj+rGZyY8k6GiDZoZ95dHe2u54IAQX1byun31Hqtu5VY1bzTP6ZTN8rSid4D2f6bi
	 OUOJoqhlwpvwJdRIULFyBHT/UBcGv//4Q+kYD3trXEpj85DuWu94coG3hGWW5UsFo5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y+f27v5h;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b9MaIY93;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C35D606A320
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 14:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C35D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y+f27v5h;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b9MaIY93
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797432862;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
	b=Y+f27v5hfPen7DFkrs/6mCH8oioMOOalyRKWRFZXQiR2itJGvxPlQmVrK/Horq/O24jgzK
	FJnj8K6OCU0filBGS9cyRNXr0oY3czHXRTDSfXgfkLvFHVtzReXAcaVzo7jY0Vz3CmUY6W
	QPyr5/68BbjlFC/Q8SVFU5GOroXwyxY=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-658-AULGwhsONwaJe8TdbG09iQ-1; Wed, 16 Dec 2026 14:54:20 +0000
X-MC-Unique: AULGwhsONwaJe8TdbG09iQ-1
X-Mimecast-MFC-AGG-ID: AULGwhsONwaJe8TdbG09iQ_1797432859
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso13872375e9.1
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 06:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797432859; x=1798037659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
        b=b9MaIY93hUMDwUORz4ujO+fGLkuSoZTkII4aILOdRo7O0PL+k3fERJ6I6cbCvq6xSF
         ePtkDSjcHmP1BDHSYG6Cj/T80dBHGT56WjYLdKj78bx+yEV0ibq5WoD6jIJxsPsNtd6l
         ACmOnIev/bTAKYmhraB1gOUaRFutiqviXFhMAXr8HAqpcmVm73lpdCohtqRgn0CqWqoD
         a7btCySwfLyQ9jpKvq2BVJ5TWU7pOj6TT+pQ2/ru76uTGSDnMi+gCJvQchxzC+EDxS/a
         IVVPfs8ttTVclzZSL/8h9OY3EEiIN3/rEyS09SMsBhsqKoq9RF2seqF0BzPjCPu8Qdc8
         bWug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432859; x=1798037659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EsZdnLuphLoZizd88f1yZbHaghrpHoQMbEFKaUxo96s=;
        b=n3lI799WwJSE/LDBFroj2EIH2WKnSFSdKVJG3fZkAbnBSF6jzTH/s5/uZnldXGCdy7
         5EBx676Vn41684FZGtJrp79F4kdC0L/fdR3Jjo+K8vrhHEhkkrzlJAZfKuCZz0CCoaR/
         1yzv0a5lfDP7PMmM/BfR/Ua2a8ll0lxwme0n/KuP6rQHfeppLGtcBFJdOaG2v4a+Xsfp
         qc5kTnOpqTW2CYDPjB44XSpHQSEMrg9chU7YAD53bWOuNV39O+lGmH5tSHTnvbkvQwfY
         kDde3WJ6ZoKP11SjtvLGRkeDD3UJ3n2Yn+hTT7Lh+8eUPxwUCKLEdJBnVG7Ted/2WESJ
         Pb7w==
X-Forwarded-Encrypted: i=1; AL+hErFoAGeWcin0Qd+x/RQM9NQkTht+eWwN91Lw2b5XNLQawnNF64Ow3QyzDdZlxoWD1uhcT6vZ8rS/@vger.kernel.org
X-Gm-Message-State: AB4q+uHJmZQXIjUZYxvY2p1e+PI294R4cZ39bKrHDJcJZ4qOcOlh85Z0
	GUzajU9IItjHU3AK7yxjaU4m/X0/X5FnLU8Ru2T+ORwQA8UVrBQqM5PDK0vHERGmONMPs36JbfE
	1xBYfKmXnkMOHYEP67GACXCX3d7mZ95/gNhrjqt9Tof1EG8ZkdQ1hySsg+lTxMrReRVyn7A==
X-Gm-Gg: AZFdTZeYYQn2TDVaXYIFRUqJFKva0ZckX6qgZdQ54qqZJ7+ui5ft51OEO1mN1/PaJYq
	nl+m4jnIVedHLxknETQ4Zf27+01hhrhpHqOAZKMoc1ky5w+GvikiavzketlMlddy5RgkmQILRuE
	vdzKJOa916l3xHmQBwOW4U2iUlb0EjANhT6PYiv6Us1+W7x6kB0bCV8T+BCLPevljpvR5kCXJqp
	/v93SW9ycrsXCr1cZBAyxnYYD3aEpdWO7Vy9ptZdCClrww/I3Z3a8QLa5Sjk20ADNk6QDqK6d4I
	PNHrSSzIPS1GgtwCgvtwvF3fAoDc7qZ13aMBidsEOehEUr4g1kXTo27eLB3tEIGc7oAZtwj5koc
	JLF4f0JqXP1Gde7x1nPqFNJdzk1ZAAweJpk82HqD70obgKTuQQECa/ZI6ozcC/y7tAutAJS99vX
	3CnYyeFAM0TA0lFA==
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr51793015e9.19.1797432859482;
        Wed, 16 Dec 2026 06:54:19 -0800 (PST)
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr51792575e9.19.1797432859122;
        Wed, 16 Dec 2026 06:54:19 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm46855155e9.4.2026.12.16.06.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:54:18 -0800 (PST)
Date: Wed, 16 Dec 2026 15:54:15 +0100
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
Subject: Re: [PATCH v16 42/58] sched/deadline: Cap the runtime left of a
 constrained task at dl_runtime
Message-ID: <ayKmF53pbRGu0KB5@jlelli-thinkpadt14gen4.remote.csb>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <0ed7eadc19909700a43dc1a823bd902cfb195532.1797258820.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <0ed7eadc19909700a43dc1a823bd902cfb195532.1797258820.git.mathieu.desnoyers@efficios.com>

Hello,

On 14/12/26 09:44, Mathieu Desnoyers wrote:

...

> +	/*
> +	 * The checks below let a constrained task keep up to its density
> +	 * times the time left to its deadline. After a change to a shorter
> +	 * dl_deadline, the deadline can be more than dl_deadline ahead, and
> +	 * that allows more than dl_runtime. So cap the runtime at dl_runtime
> +	 * first. An implicit task is checked against its bandwidth, which
> +	 * keeps it within its reservation for any deadline. A boosted task
> +	 * runs on the parameters of its donor.
> +	 */
> +	if (!dl_is_implicit(dl_se) && !is_dl_boosted(dl_se) &&
> +	    dl_se->runtime > (s64)dl_se->dl_runtime)
> +		dl_se->runtime = dl_se->dl_runtime;
> +

Looks good. Outside a change of parameters the runtime never exceeds
dl_runtime, so this is a no-op there.

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
