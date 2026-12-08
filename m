Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754993;
	b=g7fZHdSkn/8jcSzwuJxDCMTgB4ZvIQqR4VMat7HCLFsNKyfvhE8bIPC9P1qamMzdY5tl
	 CiLn7dSC1Z/tcMfApdhK79ohPAstHpE2LMt0k92SDqOotvilF8teXYaanz4Ysy+ypECT3
	 W5p3Sr/kCIYcJ3M9mrwKpBSrYJt6hAM2ikDoeXlx4Z29bfWqeCoeHyxKJHrA+NYL1fzLt
	 x91NlLL99LoOOkb8N++asrsn6yoUF+6HyTOEym3LGYS6EqKcYgBJg/8ix3aACo9xRhokR
	 OX9+lBV0+qIbF0pE5t13lmLzuyqMtqCHeokJD1BxHEx+Gb5+6Xd1gRfC7UNRMqbxfeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754993;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mPg9gVClBRHoINYLX1K33W0345UQPPkrZ2a7tu2NGiA=;
	b=d/y1j4Bl1nzHDTdFESbvu3sAKOBHDHCkFXbOXZdtKchDuvd7ooYoFIFIJf3GlBblDI6H
	 aBIiDlaUkg3lsNA0mo8cETsON+VtkL6dyqqp0dfq1YeC3UcyYSjkVREBBS5ffheL2SBGW
	 oZ7RvMzMFYtY6hgl5cklFssa25tQM+SESmHl4OJKlZvj84UaHpKMYHjhcI5qTeMuUW+wU
	 5X2cWfIcSUxtzS3nYSnrPo58kZw0djhytATOuR8SVcye1gattSBqOkIKgxFUmdVYetHaB
	 5dEPs/TvF9ekSLzGvGQbwSsaBo/AFeBa0bMLlwQt1ZZQpPmmL9yT49Z0hm2Tw2C1dhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRn5sPsh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14416606A31D;
	Tue,  8 Dec 2026 18:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRn5sPsh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CAC51F0092B;
	Tue,  8 Dec 2026 18:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754992;
	bh=mPg9gVClBRHoINYLX1K33W0345UQPPkrZ2a7tu2NGiA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CRn5sPsh/ji9lYNqmfkUy7I6voYmNfQTuxD0B8m9L8ckU28FB0c1jo7+1Ko03av2x
	 ynGqT7rpDe6xF4ceJvbUMQopDBajD5xBXDU20857LVzZmXjg6jjGC4icLDeN6Y9ESl
	 Z7BQxuSveOTIGTrkotOFHB6w0qdtvzaaSu+8UVbyyOCrHW4Li3wMjJtAXgnpxWuC6d
	 p2H4dQGERTI6Fo0VhhcimYkIc9hv+UztRykdbnpXYbndh1I0DAN/ws0oBjZC6layul
	 jp4IvrvyctfBUppdwCvbQFCoiumlCHsrdvUhCgOTky/eYPmVK6jWBQlrP7/A5A8kEo
	 yMAxnVhy4WvqQ==
Date: Tue, 08 Dec 2026 08:36:31 -1000
Message-ID: <2b4d6edf050b4cef91a689baf9a6e0e2@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze
In-Reply-To: <20261204184041.1489976-13-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-13-shakeel.butt@linux.dev>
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
Content-Transfer-Encoding: 7bit

Hello,

On Fri, Dec 04, 2026 at 10:40:41AM -0800, Shakeel Butt wrote:
...
>  - Set the new state of every cgroup in the subtree first, and walk the
>    tasks after that. Otherwise a task that this write already froze could
>    move to a cgroup that the walk hasn't reached and run again until the
>    walk gets there. A task frozen by an earlier freeze of a nested cgroup
>    can still run again if it moves while the states are being set, until
>    the task walk reaches it.

I don't think the two passes are needed. css_sets are what tasks migrate
from and into, and that happens under css_set_lock. With the freeze state
under css_set_lock too, a migration always sees a definite state on the
destination and cgroup_freezer_migrate_task() applies it, and the walk
applies the state of the css_set that the task is on at that moment. A task
can't be missed either way.

A task which moves ahead of the walk can run again until the walk reaches
its new cgroup, but that's a migration racing a freeze and, like with
cgroup.kill, either order is fine. So, can this stay a single pass which
sets the state and walks the tasks one cgroup at a time? That would take
out walk_seq, cgroup_freeze_seq and the skipping of empty subtrees along
with the frozen state races between the two passes.

Also, as everything in cgrp->freezer is under css_set_lock now, can you
move CGRP_FREEZE and CGRP_FROZEN there from cgrp->flags? I'd rather not mix
flags with different locking rules in one field. Something like the
following, which follows the names in legacy_freezer.c and replaces
->freeze and ->e_freeze too:

	/* cgroup->freezer.flags, protected by css_set_lock */
	enum cgroup_freezer_flags {
		/* cgroup.freeze of this cgroup is 1 */
		CGRP_FREEZING_SELF	= (1 << 0),
		/* the parent is freezing */
		CGRP_FREEZING_PARENT	= (1 << 1),
		/* all own tasks and all descendants are frozen */
		CGRP_FROZEN		= (1 << 2),

		/* the cgroup's tasks have to freeze */
		CGRP_FREEZING		= CGRP_FREEZING_SELF | CGRP_FREEZING_PARENT,
	};

Thanks.

--
tejun
