Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714048;
	b=ri5ndFnzWjAisq765SRZV2fCxCardfCyX085UUMWaRpLv5m6iCbvENf/9lpsjTBPdb1/
	 Dj3qaa0G9QNOFIEwufsg/B54FCq/jQWwLSC3ggIxJ5m+xQIOGeZYTW6FhtSLHrpLNM660
	 k4jhxYBKYmsLPACDoARA9ZxxXZftiD7G8twhGoLWyT5dQSzvg5nwnhetQB+F6Z7rb5Uh/
	 sp1jr/qOzNzid92b1evQQ9w9WFBnUBib5bZRpWeQSLdVj9+RkJo3nP6nXc3lE47d05jJN
	 rgIzStNrBAUX2+Z2QoSzounMQ3BwvhrOJelcMs/Z30t7BETB2SNHdN9LPCG0aLQ1Wiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714048;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EvMy1ujALnfPNOsZwnL2P/uvPaC1gMPik/nCzmn7njM=;
	b=sTIZ7H/ZO7fb/YT6DwAk+F8rReeDd9RTMmS3TDxgNXNnFVbeA9yqePXOZYPaysxNFP7A
	 WvOub0Pl56Z6DoZrp1YPXtrzEJ+cOm7SjMycO+HsXXHtMykSRF93erBmkcliCxprjQ5KI
	 cmB+R4O3JME/bYGpKDVZewJ60VcWUErwU+D786TuRj4sq9rGdy0FJqdcIdKhnm1opOxiY
	 +9oKnseqYWvBVe0LFcSfUxljiQEgAjvuoOGTKaqtQMCVWH+FBlw2vjHeF2AUvEm2R5hgp
	 ckTz2G5AmJJoN4/6prAprGYud0SfuILtwm7J0vLYjVF2DqNKYCuDex4rFW2e27tmfPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DJksjXG2;
	arc=none smtp.remote-ip=95.215.58.242
Received: from mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801AB606A32F
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 21:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DJksjXG2
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZTEm9/H167YGAdVj6KhB0PyFkqHTcaHpD9xOai4QE9A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797714045; v=1; x=1798318845;
 b=DJksjXG2d+MYywOsZdeH5UnZGK0f4WLaOWmHas77ADYc4V1Q4SX4FX6W0yr/40+NcsiE1Kq5
 ibDMfJrkuOPYZnsSk+TPV2F8LcTjSebWopSWnViOfIOe8KLsfyrAJBzpRSPvdPlthMiJ5Q27rUF
 cZeeiDxqYcrxLnInam/KjPow=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4fe751be77d8a371;
	Sat, 19 Dec 2026 21:00:44 +0000
X-Mizu-Trace-ID: 4fe751be77d8a371
X-Migadu-Flow: FLOW_OUT
Date: Sat, 19 Dec 2026 13:00:41 -0800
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
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
Message-ID: <aybdM3gtfFoAthe8@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
 <81ed67f14fffab8813e2755019232079@kernel.org>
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
In-Reply-To: <81ed67f14fffab8813e2755019232079@kernel.org>

On Sat, Dec 19, 2026 at 07:03:13AM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> On Wed, Dec 09, 2026 at 08:55:17AM -0800, Shakeel Butt wrote:
> > Patch 4 tests cgroup.kill in threaded cgroups, which must keep working,
> > and in invalid domains (bug 2). Patch 5 splits the kernfs active
> > reference handling out of cgroup_kn_lock_live(). Patch 6 moves
> > cgroup.kill off cgroup_mutex, patch 7 does the same for cgroup.freeze,
> > and patch 8 keeps the freezer state in one field under css_set_lock.
> 
> The kill part generally looks good to me. Some comments:
> 
> - 1/8: kill_seq_changed is a bit of a misnomer as it's also set when a
>   walk was already in progress at the time of the sample. Maybe
>   kill_raced?

Ack.

> 
> - 6/8: Can you use guard(mutex) for kill_mutex in __cgroup_kill() and
>   scoped_guard(spinlock_irq) for the two short css_set_lock sections in
>   cgroup_kill()?
> 

Ack.

> - 6/8: cgroup_subtree_migrated() sits between cgroup_migrate_execute()
>   and its kernel-doc comment. Can you move it above the comment?

Ack, kernel test bot reporeted the same.

> 
> - 6/8: Can you add a fatal_signal_pending() test to the re-walk loop?
>   Keeping the loop going by moving new tasks in is user error, so I don't
>   think it needs more than that.

Ack.

> 
> - 6/8: The walk doesn't reschedule while it goes over unpopulated
>   cgroups. Maybe do what the freeze walk in 7/8 does?

Ack.

> 
> - Let's use a single space between sentences in the comments.

Ack.

> 
> I haven't read the freeze part closely yet. The following on 7/8 is from
> a Claude-generated review. It's fully AI-generated and I haven't vetted
> the points.
> 
> - cgroup_freeze() decides whether to walk a cgroup's tasks with
>   cgroup_is_populated(), which is also true when only descendants have
>   tasks. cgroup_has_tasks() would skip the cgroups which have no tasks
>   of their own.

Yeah, cgroup_do_freeze() walks only the cgroup's own tasks. The check
runs after the cgroup's state changed under css_set_lock, so a task that
joins later gets the new state from the fork or the migration path. I'll
switch to cgroup_has_tasks().

> 
> - cgroup_freeze_mutex may not be needed for the freeze state. Every step
>   of the walk sets a cgroup or a task from the current state under
>   css_set_lock, so two interleaved walks end in the same state. A model
>   check of two concurrent writers without the mutex found no violation.
>   It didn't cover freeze_seq, the cgroup.events notifications or the
>   order of the writes as seen from userspace. Is the mutex there for one
>   of those?

Yeah, I think cgroup_freeze_mutex is not needed. I will rethink more about this
and resolve before sending out v5.

Thanks a lot for taking a look.
Shakeel
