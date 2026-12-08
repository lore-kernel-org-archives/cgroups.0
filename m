Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766213;
	b=0Vs0tixOdvD3qQ5MWox3QONfSNwI/PkWc5FvYheQAsCrtVEux9EZwmmc0BJJn24vcuAb
	 2rJVuqBNqM5aSJfN30g/o7jHn1toLdm5QyHXe5MejreXApnlme74Ny90WFmmWeqDzjjaV
	 8M10z1ZDh/toyO5UsZMBiKbKdAKh2ZPikdo0USTaAr29Uto8XBEKj4ypKIOjcKlGp+RDc
	 aD/ULefHsI7dvpK8r1FECWQ7yqcRE4NrdutsNuhZv2JgjlEWZrdxisFh90GOLqpEkXpoa
	 RPOylogxJ7EESCmTUq10duLvlv62346u0ul+qJ1BMoFKDEiSjwRlMB0iIvcba+54nag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766213;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=30ee55VJLSNMfs1cZ8X6PRTFBHIdbPXsofAuOiycLOM=;
	b=HtKnlP3IYbNEEijWeoB3SSCNqby0dHZMTLPtSw7HcEZxWzcKhYQ9rVkKz1ZNIs5U4/IS
	 Ds/ma8KAmSsfY5JGscusn7zShAIfidkhfwIvehQAHULAWzrpwivVxmjOr0ra/+d1aUSfV
	 svaWMiU4t8/jKbGcu1tZ4AB+X/L+yfm/jfIPC6gfi1uJoUDVI9ScoBeIgDLHRfQgETnqM
	 lNqkgyKDoEs5rkkicZ5n92ljKWA7qS54KSXnRipf+ntUbOEXSuERTey2K5/H1orsXNu50
	 KQBr8NmEJUrACmxGLG/E8wfRrxLTlKU03EL7yslIVrH7boFnAvUPbj6R4T5f4jn09IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DbHlQUPr;
	arc=none smtp.remote-ip=91.218.175.242
Received: from mta0.migadu.com (out-242.mta0.migadu.com [91.218.175.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382AD606A31D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 21:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DbHlQUPr
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EWwZ/YrEg6DooP8R1za+SSYhv4xzzihiqWRNF574S14=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796766211; v=1; x=1797371011;
 b=DbHlQUPr2p+WesPqeunA4yV0/tf01PhGoaBSXpMn/+q54xpDiKfUpMT9h0j2uzT4QRCfbw6h
 WcqCdPfnmOvHBDZb0FZQ/sFOfbtWtGP4zD053U9AJs7UPaVE3o6PefDHEVYVpXmf0RKQe6QtUM2
 fJsFT1wN7TjWweuVm4SnAdG4=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 39c9c5e70c31326f;
	Tue, 08 Dec 2026 21:43:31 +0000
X-Mizu-Trace-ID: 39c9c5e70c31326f
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 13:43:29 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for cgroup.kill
Message-ID: <axh5roIsqZNBvXkO@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-12-shakeel.butt@linux.dev>
 <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>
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
In-Reply-To: <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>


Thanks a lot Tejun for really awesome suggestions. One point below:

On Tue, Dec 08, 2026 at 08:14:03AM -1000, Tejun Heo wrote:
> Hello,
> 
> On Fri, Dec 04, 2026 at 10:40:40AM -0800, Shakeel Butt wrote:
> > cgroup_mutex kept the cgroup and its subtree stable, and blocked
> > migrations, CLONE_INTO_CGROUP forks and switches to threaded during the
> > kill. Replace it:
> 
> I don't think we need to replace most of these. They were extra semantics
> that we got out of holding cgroup_mutex. The only guarantee we need is that
> every task which is in the subtree at the time of the kill gets killed.
> When a task moving into or out of the subtree, whether through migration
> or CLONE_INTO_CGROUP, races a kill, the order between the two can't be
> strictly defined and either outcome is fine.
> 
> The same goes for a switch to threaded during a kill. A thread which joins
> the cgroup afterwards is a task moving into the subtree, and it's fine if
> its process gets killed. Refusing cgroup.kill on a cgroup which is already
> threaded or below one is enough.
> 
> So, the races that need covering are forks and migrations within the
> subtree. For migrations, can't we do something similar to what we do for
> forks: detect any migration within the subtree and walk again if there was
> one? Migration is a cold path after all. Something like:
> 
> 	/*
> 	 * In struct cgroup. Changes whenever a task moves between two
> 	 * css_sets which are both in the subtree.
> 	 */
> 	seqcount_spinlock_t subtree_migrate_seq;
> 
> 	/*
> 	 * In cgroup_migrate_execute() and, for CLONE_INTO_CGROUP,
> 	 * cgroup_post_fork(), under css_set_lock.
> 	 */
> 	for (i = 1; i <= min(src->level, dst->level); i++) {
> 		if (src->ancestors[i] != dst->ancestors[i])
> 			break;
> 		write_seqcount_invalidate(&src->ancestors[i]->subtree_migrate_seq);
> 	}
> 
> 	/* cgroup_kill() */
> 	do {
> 		seq = read_seqcount_begin(&cgrp->subtree_migrate_seq);
> 		/* walk the subtree */
> 	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq));
> 
> All the signals then come from the writer, so cgroup_kills, the writer pid
> and the forced SIGKILL decisions wouldn't be needed, and neither would the
> EBUSY on the switch to threaded and CGRP_THREADED.
> 
> For forks, kill_seq had a single writer because of cgroup_mutex. Maybe add
> a per-cgroup mutex which __cgroup_kill() holds while walking the cgroup's
> tasks? Then, kill_seq can be the seqcount from the 02/12 thread and
> nr_killing isn't needed.

I want to avoid any mutex in this code path as I plan to expose this to BPF
based oom-killer. I will see what I can do here.

> 
> AFAICS, cgroup_post_fork() then only needs to test the kill_seq of the
> parent's cgroup, for CLONE_INTO_CGROUP too. If the parent's cgroup was
> walked before the fork sampled kill_seq, the fork fails on the pending
> SIGKILL. If it's walked between the sample and the child being linked,
> kill_seq changes. If it's walked after that, the kill is still running and
> sees the link in subtree_migrate_seq. That would take out subtree_kill_seq
> and nr_subtree_kills too.
> 
> Thanks.
> 
> --
> tejun
