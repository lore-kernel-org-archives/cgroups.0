Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522110;
	b=OatSVeLMfWY2uWKPbEF/l7Rwl/bi6WrDB6P9m9VKrB/D3I3S0Slnyggd14ABGKWfOnV3
	 8a5uOam+FJWwA3GiIZGmSW4z0Nr9sSiDY4HIfwyI3dxYoXZOdK17KNDbLqpjHuYDtW+3q
	 ZnSm4ZIHKSifWmCh89xyPyVJbIB9W72fGcfvl0VrnekSAPy62hEymmvH7VDOPGz9Dijcs
	 b21NOApLuqFWdF1am5SfKQ0A38ZYH4ldF0ZiZXkO6lKFocQHdka8odZOPQKpMi1dr7Neg
	 NDIzhAv532Bq/dqL2jCBFVkdzpLHnbpLCmmTVSargMcnqXOuwEsb1ch7/y8q4iiffTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522110;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZeF2Srndpy8MG5JqtkeGkwgcNhs838WfUN/P3VuTn9o=;
	b=IeaJMb9I4BWj6Mk8P3gbGD9CP5EvQjc4js8WzE1PAqrxW8loAKdNca3WlR7NSDosgkj3
	 taooXLPpp2IJvZxh57nGLLtcDjhnworoXv8JxduDJ9t77viisu/WgfSrsBO48e9RQX46q
	 FzLXTED7PGU9O4qBnB0tzBiBNIazuYXbVePPAadfWhGZujQrouDXS/4ETZy0yYc82WmVT
	 J8eR4EpSXU9sPesnEInZiA8LJR/X+MHFHNpsacbv2hw3S7+a1TDHs+W1YUW1+kvEeqSi9
	 o3TAg4uydvSmyWEegAe6kyPtOypnwPVSOXjGXtbJUwcxKOHZwR3oqDXfekA1hbAm16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b="ed62nLN/";
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1464E606A32C;
	Thu, 17 Dec 2026 15:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1464E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ed62nLN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ZeF2Srndpy8MG5JqtkeGkwgcNhs838WfUN/P3VuTn9o=; b=ed62nLN/s1ONSivXrhPYOi/7iM
	xENRkf0fhzdczKuEr4cN7Mvj+1xmZ/Mi7aQ/RCUZrpqVq1rk70KckJoSc5OE34eU7N9Rxoc7g66og
	b958Z4zDOb38v/LRogj27a4g/FMzlBNQKCL1usLNyDI0QQTf9NdieobYgvnBwLXf4LZCW4U7eihb4
	eNBvAMxVJKevyhGeGSw3OQPCznSrXukWPRrBz3Jq+XdGlfma17VjB3lsQs+xFjmPC3sHPPh4a5Nlz
	dd3PXJGX5IvdtW+HefVxM4y6MGtI9oGWGWz2wi6RicxLfOoVV6tOE0jharJy0ivgURcQqr6sYjKTq
	BRYEBo7A==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDbp-00000006edn-25eE;
	Thu, 17 Dec 2026 15:41:33 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 87C4E300454; Thu, 17 Dec 2026 16:41:29 +0100 (CET)
Date: Thu, 17 Dec 2026 16:41:29 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Juri Lelli <juri.lelli@redhat.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, mingo@redhat.com,
	vincent.guittot@linaro.org, tglx@kernel.org,
	anna-maria@linutronix.de, frederic@kernel.org, will@kernel.org,
	boqun@kernel.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
	kprateek.nayak@amd.com, luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com, mathieu.poirier@linaro.org,
	longman@redhat.com, ridong.chen@linux.dev, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, shuah@kernel.org,
	bigeasy@linutronix.de, clrkwllms@kernel.org, parri.andrea@gmail.com,
	m.szyprowski@samsung.com, kayracizmeci@gmail.com,
	weihengqiuu@gmail.com, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, oleg@redhat.com, brauner@kernel.org
Subject: Re: [PATCH v16 00/58] sched/deadline: bandwidth accounting fixes and
 selftests
Message-ID: <20261217154129.GX2668804@noisy.programming.kicks-ass.net>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
 <ayKq2iHgQ2WNoImr@jlelli-thinkpadt14gen4.remote.csb>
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
In-Reply-To: <ayKq2iHgQ2WNoImr@jlelli-thinkpadt14gen4.remote.csb>

On Wed, Dec 16, 2026 at 04:14:34PM +0100, Juri Lelli wrote:
> Hello,
> 
> Thanks a lot again for all this work!
> 
> On 14/12/26 09:44, Mathieu Desnoyers wrote:
> > This is v16. It fixes bugs of SCHED_DEADLINE in 42 patches.
> 
> ...
> 
> The first set of these fixes [1] went in by splitting it out of the
> bigger series, and it is now in tip sched/core. I'd like to try the same
> again: take out a part that is ready, or close, and get it merged
> sooner, 1-10 plus 42 and 43 (the Xmas edition :). They are all fixes,
> apply on tip sched/core as they are, and add about 330 lines.
> 
> From the reviews so far, for v17 of that part:
> - 01: the walk change I proposed, pending Peter's view on how far we
>   want to go with rtmutex changes before proxy execution.
> - 03: lift the throttle instead of the refill, and the
>   hrtimer_is_queued() check as a patch of its own.
> - 09: the new version, which I'll look at again.
> - 11: drop it here, it goes with your sysrq-n series.
> 
> It also needs its tests. Could you carve out of 29 and 49 a small test
> patch with only the cases these fixes make pass? In my runs these fail
> on tip and pass with the fixes: params_return_full,
> return_running_new_params, wake_constrained_new_params,
> server_write_vs_rebuild and the five reenter_*_in_gap cases.
> 
> The rest (12 onwards) has the design questions we are still discussing,
> and can follow as its own series.
> 
> Peter, Ingo: would that first part work for you?

Yes; A quick read through those patches mentioned and the changes
discussed for v17 seem reasonably.

