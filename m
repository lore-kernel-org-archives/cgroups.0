Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058246;
	b=HKm1tXFux/IrpIEHu5WHTAP5XU+lUtiIRjO2Q/u673BtOIFOO8tg9mf0Ca1CgPwrIc+w
	 2ad9DvQvZ/NTZUdoEcHc8aKK/0o659SXb9MPJ/lYJVv0lWMFk+61Sdoyk7r/vT33Gq8WW
	 l60SM2ybvJCoiz3LzDPuOz/lsuqvVSQZi39MhmOdaC4rbTRxyIqoEGyyzb3ztXnGhphWW
	 ClN39uiUXT62jXMFd+kcBz4Uicc72VLrCRG9S+OhEcrcwdfFXUWFvY3LdAYubuEG5hznG
	 buTayMxICRAAYruszoxDaAVdkHsud+3l7ws4yx4fg2QJFGUChVw0Co5ni3hlHSz2/kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058246;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E7iHHBLi0X4NtJquKgp6wHCC4DcyIs7JTT3jPkI0xO0=;
	b=adr65T9cfNE8nJ97n/M5ywoceb6OUDCq9OQNaGgcNfWdkiv1jAOwrgwXNDBAOpWpOtCW
	 FJ067brECQKQY+gKMYgrudITv54KAckKCgAwXcSi//2z7k8delQyTkfT82gGpxGpFea/n
	 jiIgzHSJfASxVmqYDBERVjndHK3KZlsEgTZU+T93ybjf5sia6AGR7qibYA/EaREybIcLy
	 +os6eyEnCVzcOZWHmOy3DnYwDyxJomILNjnLF8Hq0GLEcwKWtmmFPzCI3w5UYwEFt7Lrp
	 JX/P9F3O9jbBaEdrBZHRhewgOt6qc7uUXI+TtLLYPgqz8YBKa38eh9bvrsYd0p2oYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=En0+82LW;
	arc=none smtp.remote-ip=95.215.58.52
Received: from mta1.migadu.com (out-52.mta1.migadu.com [95.215.58.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED07606A338
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 17:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED07606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=En0+82LW
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aotvP3sJVyajPlHFcO/7iO4QcdEbpQQ+0Nqu0Ep+3AY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796058243; v=1; x=1796663043;
 b=En0+82LW667MJQkdjyRDSaoJoKzFCN54Mbi8GsXo40bkZs0wn76wkUDbN4MnUaBECwKJlFWz
 lhDbnYfJ6Q6x2DzJQJ4cLEznRzsTUTE+xlRU9790vm36tmHEO68gBkbAN/0pxi7PjX3hc7pne8+
 kvlZLVaFnsmkWbbxHC8Y0vdo=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8c2adcc0e1a51ddd;
	Mon, 30 Nov 2026 17:04:03 +0000
X-Mizu-Trace-ID: 8c2adcc0e1a51ddd
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 09:04:01 -0800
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
Subject: Re: [PATCH 0/9] cgroup: don't hold cgroup_mutex for cgroup.kill and
 cgroup.freeze
Message-ID: <aw2hPgwq5Dl-JBMQ@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
 <a6553d7921f3f47b7b890bfd232de644@kernel.org>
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
In-Reply-To: <a6553d7921f3f47b7b890bfd232de644@kernel.org>

On Sun, Nov 29, 2026 at 06:25:21PM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> The following is a Claude-generated review.
> 
> Two problems were found, in 8/9 and 9/9. Both were reproduced in a VM
> with delays added to widen the windows. The debug patch and the
> reproducer are attached.

Thanks a lot for taking a look.

> 
> 1. A migration that fails before it commits makes the task walk skip a
>    task (8/9 and 9/9).
> 
>    cgroup_migrate_add_task() calls css_set_skip_task_iters() and moves
>    the task to cset->mg_tasks. When ->can_attach() then fails,
>    out_release_tset in cgroup_migrate_execute() splices mg_tasks back
>    onto cset->tasks. An iterator whose next task was that one has
>    already moved past the end of cset->tasks and never returns it. The
>    task didn't change css_set, so neither the kill in
>    cgroup_migrate_execute() nor cgroup_freezer_migrate_task() runs for
>    it. cgroup_mutex used to keep migrations out of the walks.
> 
>    The task has to be the last one on its css_set that the iterator
>    hasn't returned, so a cgroup with one task is enough. With the failed
>    attach between css_task_iter_start() and the first
>    css_task_iter_next():
> 
>    - cgroup.kill returns success and the task survives.
>    - A freeze leaves cgroup.freeze at 1 with the task running, and the
>      cgroup never reports frozen.
>    - A thaw leaves cgroup.freeze at 0 and "frozen 0" in cgroup.events
>      with the task still frozen.

I think this failed migration issue is in css_task_iter and has been present
since the commit 5ee01f1a7343. Will fix as a separate patch in v2.

> 
> 2. The SIGKILL sent from cgroup_migrate_execute() isn't forced (8/9).
> 
>    send_sig(SIGKILL, task, 0) sends SEND_SIG_NOINFO, which
>    send_signal_locked() forces only when current is outside the target's
>    pid namespace. current is the migrator there, not the cgroup.kill
>    writer. A pid namespace init which writes its own pid to cgroup.procs
>    of a cgroup that the walk has already passed ignores the signal and
>    survives a kill written from the host. The same move made from the
>    host kills it.
> 
>    The other direction follows from the code and wasn't run: a host
>    migration during a kill written inside the container kills an init
>    which that kill would have left alone.

Here I think we need to remember the writer and for the migration path, if the
writer is outside the target's pid namespace, only then force the kill.

I will address the remaining points as well in v2.
