Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599173;
	b=L4bEI1iaH2awPlZYukVLRU1V+f1av4HjlPj43ZeURYSWPtvne71yhrKvwmf0V+zQ0l/O
	 OmWn6lC0pS4OSW6m4AvkSs87K0gt3fOpklKPfGUwcneIsFKGA+y4zzXnek140OQnOoDq4
	 AAMBp6cksPO2yrqqDQryKIRehz0DxsZ+KECELF6mCm153ZTjbtQsPzRH3oYmK4/I6nrD4
	 pG/lC/54X570wEvDHwiM/ISnNwCx3owFTwDc02fY2lxp/ss210vUUYybmd9cgwQvKN5wf
	 ezkwlfWMuwj9I0IVbLvFkgx51VwKqUoXck+hBzxFe/OLcQAy/BeatsrsOQiPxJnSsEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599173;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZhRfwJEkIzY2k2qdlJbo9iSA6CTD7UrXEKgETo7RZTE=;
	b=HAzbzQuyaxK67oFUWeLMHEAaok0bwrF2VtDqCtBuB+X8zQ1IcxgLKcnlu2GrqkKk3gEn
	 zxJVe19OjH/4Sd+RAIitbs0UqnW+TVlrbVyOt9lhPen/GwrILPCWhHP7sSyoMlvOu1B1A
	 uXJuWMfssw6DTgfwgwTV3SywkzQUQCF+B+GgnXT6Q6oJTSkmpRu0g83P6L4axZN6g4PmI
	 TgaEuUGcMfLT2hsXhdaxNuW0AYaSzX24lc9MUNcDbR46SHux95/XQk7jb7+SdNP3ObbB0
	 7/tpWJB5FYF3oXeluyOmx3MWBupnnB56dUC4TJRq+UGoHouUX7elaWDEpP5FF8V/c2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfAfe1jm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DA8606A6A6;
	Fri, 18 Dec 2026 13:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfAfe1jm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF2581F000D9;
	Fri, 18 Dec 2026 13:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599173;
	bh=ZhRfwJEkIzY2k2qdlJbo9iSA6CTD7UrXEKgETo7RZTE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RfAfe1jmTU0kt12za+NwodfzM+PVSLerV1mgICd6KOsvbNTjdtUlZN1hTxcybkO3G
	 wCQ5ZHPv0BQ8dod6nR04ra662Zc3iJmmB146uZHwN+BZvmzNWW8l/9XNOOkQCU5dc7
	 +xcOUwM0orjmFRGnnWLiSvuo3xKirsy+aKfnO9SmYPN1mfo6T9S4d3LRLgo9982lW6
	 bRtiPOKY4VYztroBFQy/rU5oO3N30qoLr2HfSdnCjm5mug93DMwunSefDVyxxiisS9
	 7iSCERsDHaErOrhOIuycS4H9ZMQLiKOJN525FjdQaQtr5m07wqKwBxVh4f+z8/DxGA
	 uQB7FxWV6u6lw==
Date: Fri, 18 Dec 2026 14:06:08 +0100
From: Christian Brauner <brauner@kernel.org>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCHSET v2 cgroup/for-7.5] cgroup: Give processes their own
 cgroup membership
Message-ID: <20261218-lebewesen-knabbern-erfreuen-6d2c4eb51b8f@brauner>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261216-jungunternehmen-begeben-rupfen-5c7263dfe959@brauner>
 <20261216-gewollt-dividende-hergab-6e16e2019632@brauner>
 <f5d178cd601bcb1bc1de4ec735a2c67a@kernel.org>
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
In-Reply-To: <f5d178cd601bcb1bc1de4ec735a2c67a@kernel.org>

On Tue, Dec 15, 2026 at 07:03:26PM -1000, Tejun Heo wrote:
> Hello, Christian.
> 
> On Wed, Dec 16, 2026 at 12:35:04AM +0100, Christian Brauner wrote:
> > In general it would be nice to see perf numbers with this type of
> > change. I suspect it's fine but it would've been more reassuring. :)
> 
> Fork and exit are the only hot paths that the patchset adds work to, so I
> measured those. The test is N processes each looping over fork(), _exit()
> in the child and waitpid(), in a cgroup with cpu, memory and pids enabled.
> It was run on cgroup/for-7.5 with and without the patchset on a 24 CPU and
> a 192 CPU machine, with each kernel booted twice and five 10 second runs
> per boot. Forks per second, median:
> 
>   24 CPUs
>      N      base   patched
>      1     10104     10140   +0.4%
>      6     47307     47228   -0.2%
>     12     78110     77486   -0.8%
>     24    103842    103122   -0.7%
>     48    105477    104782   -0.7%
> 
>   192 CPUs
>      N      base   patched
>      1      3145      3184   +1.3%
>     48     55858     55625   -0.4%
>     96     44898     44396   -1.1%
>    192     38828     38660   -0.4%
>    384     34642     35324   +2.0%
> 
> Other than the last row, where the patched kernel was a bit faster on both
> boots for a reason I didn't look into, the differences are about what two
> boots of the same kernel show. The same loop with pthread_create() and
> pthread_join() isn't slower with the patchset either.

Thanks!
Christian
