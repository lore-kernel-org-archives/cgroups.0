Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382659;
	b=K+vUmEcyaA7PXBFQN46eWAs9UPZLUPVdBc+OIcgF22XbxHXM9Tn3NuptEJrLmNb0ltX+
	 dz9siwtC/1HQKfYhPQnOrH4PcHMdwie7Kg6xWfAIFJG5OwyrD+09ZLYMnNmLLh9Yih98u
	 MVPeX4oEtbWtH+XkemOWHxf/4/gqcj4Xc7o2t6eC75GdYwvsUOV6XQte8xl1SPrKgUmnQ
	 Dp6plHD0vtymXU+2+UhmTzxwdxTiumQ7ijol8EMJjrmgRRHfJ1sl5DSFqtwqRidd5Ku1E
	 AH3DPmEuXA2sY0m6yI9SHMVU4+ermm57Mc3BuBNjKQSzMCTPuuE8yIQFEQu250W5R6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382659;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=FYnPGdo7L7meh0u+QPBrIayk4Hq8xmJHYK7xIwvNFW4=;
	b=VoI/IqjPV+odLP9Akt+tazBSeRgcougT9cZe+SPA9Yt1sbjuP0zFslFqRQciwSJB7HWN
	 e6Qr4Ja0kGLJQBmkpwM+JAkOAaEhdsx8JvvlcUYHlfFnmzcNqT+2WsXqgD5gBlAOilGcg
	 xOuLrWpG7GoIPIFolOTtRASMIanMZb4+hAi71E9iUq93cSQAJ7rnIir2q0kxXGAu1VrHY
	 WKBXnwyLdDPGvpWJjoh3SgRVkiqj66b1nkpg254Lggg3jWvgJS4FA9p++PhlYSsbM3lWH
	 /8mAcLVWWbLyJfI5ANLE/HYQozuD1TzTARhlY9SxVymJ+bl+7kPNGx/rB0+dON3zn/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HpTRCqTc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kjeuD36Z;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B70606A322;
	Fri,  4 Dec 2026 11:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B70606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HpTRCqTc;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kjeuD36Z
Date: Fri, 4 Dec 2026 12:10:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796382656;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FYnPGdo7L7meh0u+QPBrIayk4Hq8xmJHYK7xIwvNFW4=;
	b=HpTRCqTcs114P5g8HLMtvvgNM23lLKMfrS8bnDL1iGxH/HX820mbTAtwtSO4s81OcxcjPO
	yqnYQ59R2DNWRFjr0lZC26Rd8LfYl97cj6y4bnysEEk1uYJmtCrNmdwhYI9sQgLjAaD8qz
	UByurKHhxQn4Y204n+E6OWiDfFPpQqpq/pTzb0DD14fJoERVbGDT4PHWJXhyyYrlj857dk
	5yxN1NPX37+ic9iXW++DAIo9z7ybJ3xnffHC8xJtfM743Lp07F6+FE8ieM9y34zhgaaAxP
	BpMroujm7+Juwq0+lEAtSd8gZMNJz9q27NKzYmp3+vzcGta1UAH9nVOihoynsQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796382656;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FYnPGdo7L7meh0u+QPBrIayk4Hq8xmJHYK7xIwvNFW4=;
	b=kjeuD36ZEUJS1VJqQOiU34MBEHvjvCZyKwiSwNo1UFXBDftFfar/UtrTvZP4cXSMkyEiQQ
	/yaDhjshUfSkG/Bg==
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
Subject: Re: [RFC PATCH v7 15/29] sched/rt: Remove support for cgroups-v1
Message-ID: <20261204111054.KSCmkOFO@linutronix.de>
References: <20261109163616.195264-1-yurand2000@gmail.com>
 <20261109163616.195264-16-yurand2000@gmail.com>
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
In-Reply-To: <20261109163616.195264-16-yurand2000@gmail.com>

On 2026-11-09 17:36:01 [+0100], Yuri Andriaccio wrote:
> Disable control files for cgroups-v1.
> 
> Remove cpu_rt_group_init function and functions related to the
> cgroup-v1 control files 'rt_runtime_us' and 'rt_period_us'.

I tried to remove the who thing and it was said that there might be
users of this which is essentially cgroup-v1. Now you remove the config
files.
I fully support the removal, I am just confused.

> Signed-off-by: Yuri Andriaccio <yurand2000@gmail.com>

Sebastian
