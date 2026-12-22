Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974966;
	b=DBlswOq6axtUWEdtI3iRCRFLtm4vxio8BENL+tnUmXnQhByGnGKpn4UbCmOl0nnu+dW6
	 H9XjJtl+ZyJ6Hi1SWFQWitOiXwy0tYVWPGUDaH1wFZJ8fYz5D3+kYmDYH6TMhOUkewNmy
	 cinq86e3miq0ABHBGIXLcj56vpcgamXGc6IDn1ayHYg2muSlP9wEEj8SNq8Bn3meah7lr
	 ewLiPp3+/J4giDh1UewvwgQz8zo7aXRzEsRxz86Y2hpE1JEvYuUXV92A8bleVQmkZ2lSI
	 dELOfkAAmi3+n3RPpoNFXh/yWLjJfjiSKvYg6fGhP5XFDQZuIu1nu4QX4hSkuamrVEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974966;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=utZAznVHN/Kd96AcdbrntYn6Au684gHaNDgSZcVfY7Q=;
	b=gnuQl9KFzTUO//q9wUCu1DYajO5K73g9Fqxv6vxIqXUwCnLKOUGH9m6KmYsWSuSrv7qe
	 +m8YT7Yd5GWK2BiqfPf8hfLAfoqQ985JMrEDPIeBWZ9i+ACUWK+R4oLuYP9ZEE/XVQ+Wi
	 BK5WPcyE5Y4yL7iXBLVXweC/wyne4h+6Bm2w3VYvInUMqIFxYuXfs+8lN3TcZQptGAbyf
	 Mbj+mN5FWU40H5hlVJcz85fVihM4lZiHwD9hLKHXhz8tVrWOh2XGIyiv6DmlQSxJHmJNi
	 8XDqQkEeN/jOGqVR5stXvhuruRJ8Kr9U1PgH6Ee30KDquumILXV0hVopFeAOhS4Dxiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EAGGORLa;
	arc=none smtp.remote-ip=91.218.175.66
Received: from mta0.migadu.com (out-66.mta0.migadu.com [91.218.175.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209B7606A333
	for <cgroups@vger.kernel.org>; Tue, 22 Dec 2026 21:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209B7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EAGGORLa
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=y41PJnCh6avkLtcL8ISIKIxIV1s9TOYQNS1fvPngFWk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797974963; v=1; x=1798579763;
 b=EAGGORLa4YqSi4KNjiwo13M9DwDqMHj82OP4JZuL1FA/pXov7ZjUTlycp/2cVYz4R+PF5sZH
 EZOEHGdupfEpV11dSc0rq64ZY1G0ls8KrjLb59ZMsrB7GqEvqEOfbVtnANmgkBihJKwP0SxqbFb
 0huf5w3umSLPfXORSh689EOY=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 46a4fbd00eedf3ea;
	Tue, 22 Dec 2026 21:29:23 +0000
X-Mizu-Trace-ID: 46a4fbd00eedf3ea
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 13:29:21 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
Message-ID: <ayrrKHpU4Ujs0zcN@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
 <50e92efa2fbec41802a865ceec2c0a61@kernel.org>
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
In-Reply-To: <50e92efa2fbec41802a865ceec2c0a61@kernel.org>

On Tue, Dec 22, 2026 at 08:48:31AM -1000, Tejun Heo wrote:
> Hello, Shakeel.
> 
> On Sat, Dec 19, 2026 at 06:02:32PM -0800, Shakeel Butt wrote:
> > cgroup.freeze (patch 7) doesn't serialize its writers. New cgroups
> > inherit the freeze state under css_set_lock. For each cgroup, the walk
> > sets the freeze state from the cgroup's own cgroup.freeze and its
> > parent's current state, and updates the frozen state, in one css_set_lock
> > section, then sets each of its tasks to the state of the cgroup the task
> > is in at that moment, and wakes the task up after dropping css_set_lock.
> 
> Two problems show up without cgroup_freeze_mutex. Both reproduce with a
> sleep added before the walk:
> 
> - 7/8: A second write of the same value returns while the first writer is
>   still walking. A second "echo 0 > A/cgroup.freeze" comes back right away
>   with A/B still frozen and its tasks stopped.
> 
> - 8/8: P has no tasks of its own and its child C has cgroup.freeze set
>   with a frozen task. On "echo 1 > P/cgroup.freeze", P reports frozen 1 at
>   once. If "echo 0 > C/cgroup.freeze" comes in before P's walk reaches C,
>   C's CGRP_FREEZING_PARENT isn't set yet, so C thaws, P goes back to
>   frozen 0 and the task runs until P's walk gets to C. This doesn't happen
>   at 7/8, which reads the parent's state under css_set_lock.

Yeah, I missed these. I will fix in next version.

> 
> So, the mutex is needed after all. Can you bring it back with a comment
> which explains why it's needed? The above should make that more obvious.
> 
> >  - Moves inside the tree: a migration, or a CLONE_INTO_CGROUP fork, bumps
> >    a counter in every cgroup whose subtree holds both its source and its
> >    destination. The kill walks again if its cgroup's counter changed
> >    during a walk, until the writer has a fatal signal pending.
> 
> A writer inside the tree gets SIGKILL from its own first walk and doesn't
> walk again, so a task which moves inside the tree during that walk
> survives. With a sleep added after each cgroup's task walk, a task moved
> from a cgroup which hasn't been walked yet to one which has is killed when
> the writer is outside the tree and survives when the writer is inside.
> 
> Patching this up in the loop becomes nasty. Kill and freeze are doing the
> same thing here: push a state down the subtree, apply it to the tasks and
> catch the tasks which get in while it's in effect. How about unifying the
> two instead of having kill piggyback on the freezer? ie. the cgroups get
> marked as being killed the same way they get marked as freezing, a task
> which gets into a cgroup which is being killed is killed on the spot, and
> both go through the same walk under the same mutex. Then,
> subtree_migrate_seq, the re-walk and the fatal signal test can go away.
> 

Makes sense. Will follow this in next version.
