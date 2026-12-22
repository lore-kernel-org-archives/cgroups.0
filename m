Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979735;
	b=JMly7ugYuIk8Ho2dCs2KUvPInH22Bj1/90r3MGuXWKfE9gJv+mzEbFS0W/MFeJkE74D3
	 WmS/VE3hK128Y3pKWOFsJKmJgVFvCJ6iDn9ic7UA2bAZAzmLphcAPWGa8v1bb9l5F2Cck
	 MkVJ+zwmTE6Rgm1IqQSQlId2tEXnyjPeQTXR2SVWHmTibxQVAG1IpiwVG2aWesFkHzJQM
	 /BQOZ03szrhz0T0ywOR95KwVYi1l3srorKF+YfOKX7cnNxc3KIQ0FgSWwQfTzurCDGXLi
	 aN810GWyTA9yBz0eRCFtknog36U2AVEDS8KL+Q8bcX0FFd55oo8hty3C9WyeyRw7zyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979735;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sNheWVQB8k+91ZCP6gyr8ne1pXSKyLR1colDcOfqJPI=;
	b=zfZBPbjdyqz7RswGPvaNx2cmBzn3WB+SYZjFuaCfXlWYYuRe2b0u2/A8RQ+DA0cJbQCx
	 ouhEKwE+7xuMENQg4M+X7PbXJTGDtc9mUblhI8vrjmRMDs9T/mP8NlhELZzdborlr0Xxa
	 wifQ+VNlcr3p87U6sm500sIOSaW6iYdI0PYGWMtFA99b8tGBCdyXGPoi71hUmMaaPglS1
	 cif6Wj5yKrjHK6pLH0rYJ1hy5P4vYdnZYExX9/CYm0Go6s11qnLvlzdFjxyQxUF6jPSMh
	 ggNzibX8Aqzjl30q3EsI9zODAmLbM4DXUTMJ1g5eXgcqNDBXFrNrqTqlNk2ht0qyNHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wgPJ8Anp;
	arc=none smtp.remote-ip=91.218.175.33
Received: from mta0.migadu.com (out-33.mta0.migadu.com [91.218.175.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EB1606A334
	for <cgroups@vger.kernel.org>; Tue, 22 Dec 2026 22:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32EB1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wgPJ8Anp
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mVT7HHUTOqr7jAA+mPuIO2diRnTmD/OeIAkbPKZV2x8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797979732; v=1; x=1798584532;
 b=wgPJ8AnpibycQFzUA20rd+Zn+lMt9VGtgM2qsWbZhufQvPOr4XpD1n5NX+vxiSWVHVfkckdF
 QNllN/DWNRoHKWelqvH+I/lzmyUjh7Ukdh4zwnj/zKFaTaXcuwv6wQwjC0wx8TGdtynI3RsWtN/
 N6JHq1oIpchonsDAeUfZmKTQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d33e4b7ce526fca2;
	Tue, 22 Dec 2026 22:48:51 +0000
X-Mizu-Trace-ID: d33e4b7ce526fca2
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 14:48:47 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter
 in OOM scans
Message-ID: <ayr91X8RtKhnmYcW@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-12-tj@kernel.org>
 <ayWr04dDn-If5FWL@linux.dev>
 <fe1a839c7f05f52a9112cf6a85d3376f@kernel.org>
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
In-Reply-To: <fe1a839c7f05f52a9112cf6a85d3376f@kernel.org>

On Tue, Dec 22, 2026 at 10:50:43AM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> On Fri, Dec 18, 2026 at 01:59:31PM -0800, Shakeel Butt wrote:
> > > -	memcg = mem_cgroup_from_task(victim);
> > > +	/* @victim's own cgroup is not its process's if it's an exited leader */
> > > +	memcg = mem_cgroup_from_css(signal_css_set(victim->signal)->subsys[memory_cgrp_id]);
> >
> > Any reason we are not changing mem_cgroup_from_task() to do this?
> 
> The charge paths use mem_cgroup_from_task() too. On cgroup1, the threads of a
> process can be in different memcgs and each is charged to its own, which
> going through the process's css_set would change.

Oh yeah, I keep forgetting about v1. (one more reason to push for v1
deprecation).
