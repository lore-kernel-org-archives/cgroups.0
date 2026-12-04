Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381357;
	b=l3DLgboe6ua5D/gp8BrO6/kekWxAWomOByg4pIrWlJfMC66T4p+UF94p+uKJuH8Rc+yK
	 Cbsu5nPkkgmOMLpyzwBUy2dmeSRHKn3oqWwr0FHYvZAtJ2Re9AOv3Ui5PlMzHg3ctjrxO
	 eGle1gf5/tsoXAtMXIU4sSaCdLeFbiZatMLHQoqKv81J9h0t7XFu4+kr4IMfWgiRQjsau
	 1UKyuM/YSM5845v0PZqIhxnb2dZsNQAu3EoIyxqrFfDs2XCJ9pN4GDFtDgSH+QZHYV45z
	 WHVydWmDmAjroCKe4iG73XHzWX+mM1MEmKH5tWWogXUi0Krf71CNnhiLpv2G2PyxrIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381357;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LL/n/JNhZDdL3E0N75btzUc+n5h4fGn3DPtuQRtLUrw=;
	b=f9FjvO0QdgRuhsJTjOSRP6fHZ1P+BkrXdgHw2z4EINUcozr7Gex82TObalm6ZezvTjxp
	 8ya24LlG1kZtfA8rn547G5oLlISBVXZZw4auGZbr3i2MyokuRZLAVKPY9BO1DiK4c+6SN
	 U49AzQi5EmIo1Qk+JPYeiZAXDz9GydPASTzSM025xjQYIx45k/VNhouLCyA/g5G0Kaj2B
	 w0EHnr8L1r+6vXE9Urgt4f8eRb6BAz5qLNR3uLuf/B/QcWUrml0UqmTja1mnEkHfzGKWy
	 vD76//tPfyLDjt6pxmOY0Ishc57Tcv4ikQnw5YzraivOf37Bz2TFEenX6XPZ+WOsemA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=giExhzGR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lfY6SJzF;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93517606A332;
	Fri,  4 Dec 2026 10:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93517606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=giExhzGR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lfY6SJzF
Date: Fri, 4 Dec 2026 11:26:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796380002;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LL/n/JNhZDdL3E0N75btzUc+n5h4fGn3DPtuQRtLUrw=;
	b=giExhzGR5pyfr48VCUBzsdAhjtm9o6LwPAQ4lcDm5MxOnvmCvzm942sS8Z9yWaJWfgY+5d
	lMqqY/AZaUnHCW1NKev38TMjSnaobm1vaKqLG3lkQ+lXM7HpATvGtYmKtcWXBnGcWoNtOn
	dX6zZ0KIYNH6NcLUMxR3lP6FPg7DLDg850+6FiD8pLUVT9TL7xjdLyZdyYLw7JgrE9s5v5
	n5pF/fkr/U3YQdVPhWbyOklz68Pm4wRhHAbmyIDe9ZbioGx5w/F8J4HgbLivdo5afKtUN3
	u5dRq9oV5Etm/UBCDT34rJbvfpoHtpJSm7gyeMwIByOMDkEFglibvfywWsLvCg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796380002;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LL/n/JNhZDdL3E0N75btzUc+n5h4fGn3DPtuQRtLUrw=;
	b=lfY6SJzFLvmRkRShMKxpdtX9Ra7Ny2BkAq2Qf0Fj69FZwHTp/DtBkLEye4pvz5rvzBRRYU
	q7aOHLEIiUcfdUBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Yuri Andriaccio <yurand2000@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Luca Abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>
Subject: Re: [RFC PATCH v7 06/29] sched/rt: Disable RT_GROUP_SCHED
Message-ID: <20261204102641.fTr_vKKg@linutronix.de>
References: <20261109163616.195264-1-yurand2000@gmail.com>
 <20261109163616.195264-7-yurand2000@gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261109163616.195264-7-yurand2000@gmail.com>

On 2026-11-09 17:35:52 [+0100], Yuri Andriaccio wrote:
> Disable the old RT_GROUP_SCHED scheduler. Note that this does not
> completely remove all the RT_GROUP_SCHED functionality, just unhooks it
> and removes most of the relevant functions. Some of the RT_GROUP_SCHED
> functions are kept because they will be adapted for the HCBS scheduling.

What is not obvious to me, will RT_GROUP_SCHED remain after this series?

Sebastian
