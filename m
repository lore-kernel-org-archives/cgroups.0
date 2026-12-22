Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965312;
	b=5oJPrZc3WEpQJcEsAiUOQT09fYF+7DRVPTiiRSWKwAnTLjcb9RDHzTVqVvDuI6arrlrA
	 xaOHkX+0L7+Ii7AOo8+O/9BeRrMz7SVp9HhzavECa85IFsf7SNzAgONFcVhYUnUUU+6b/
	 BEjKzYtBXDYGEyYfJOgYH8VKIKY3RARK985dCm1i1K1BqFE0c4Zr1Xn1P5eGCvT0anyZi
	 ioJh6Fc+HWgN2cEno5tr0ZvPTORTn7/WGrqN25c31nA9Qv70xq2xNmxKbclN47NCbxA6Z
	 JeR9Jh0x5/iChAMjCHaeqN6sp6daDBcHMV9PvEyfucrqIQE7KOuVdLOsfeM13Vn2LKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965312;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4GLcbeXbFmiQnU6U7aUuJ7s8aQzlqm5ei66A2laBAHc=;
	b=aty2rYM+YxfY1gom9EMjzvw8yneFoZ5iD+DLS10jCRcm8DtThUGrzXluRsMkA3MwrVuN
	 zMWSFgbpPfKXtxrVzH+W+vZJdvOFJAs9V8XGObL3/uDDODlYLTYrNi/IndITLzIBe42Un
	 IOJkCWjMYhC2/ImgkCjM3eveN/j0wZTxwPG77VyGylAGZflkqbk1CMnmeglr7njidNGxL
	 clakcRfNLSJTcoGrYEGE+ez2Mja1fiw92OrNUcLKDPYUqMVTT5sKF9eojlnidg8niatuh
	 0GO0P+I4pagM0RfoCKfb4aL0M7z3CopG9mGUPT9+pPSUYdUVcdvhs07bsAwKWc9YnEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zf36WpWl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91AA606A31A;
	Tue, 22 Dec 2026 18:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zf36WpWl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3FF1F000D9;
	Tue, 22 Dec 2026 18:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965312;
	bh=4GLcbeXbFmiQnU6U7aUuJ7s8aQzlqm5ei66A2laBAHc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Zf36WpWlz8oqNGgkABY3XPgNb/jrGtW7seUHwi7zDX6M4Miu9WAAbR4Hq6yGh5Bml
	 +dwQ+1DSKjFfQsgE6I1BPpTMscXIm+4l+jJqgeOhbehvTOPOuA2c8tYmMVldpad3RG
	 W9gDBKz5ZuV/ymVzincupWSvr3e807I0R9HnRDVuaDovgGORb2mOgsG0gkAGI/Tuxr
	 d6lN3Wg+PGnWHrVzPkxuh5P81nnJoqAuEZkGggbaWV8QPZz5j0yJb+anxcltEchMu9
	 bzVk1tWziergMIuYFJ0cH3Osr9ePFF+PqisirTjVP0BJG7nS8Boibf39Eq6QdHrX/7
	 j6vA+lzSVaUeA==
Date: Tue, 22 Dec 2026 08:48:31 -1000
Message-ID: <50e92efa2fbec41802a865ceec2c0a61@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill and cgroup.freeze
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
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

Hello, Shakeel.

On Sat, Dec 19, 2026 at 06:02:32PM -0800, Shakeel Butt wrote:
> cgroup.freeze (patch 7) doesn't serialize its writers. New cgroups
> inherit the freeze state under css_set_lock. For each cgroup, the walk
> sets the freeze state from the cgroup's own cgroup.freeze and its
> parent's current state, and updates the frozen state, in one css_set_lock
> section, then sets each of its tasks to the state of the cgroup the task
> is in at that moment, and wakes the task up after dropping css_set_lock.

Two problems show up without cgroup_freeze_mutex. Both reproduce with a
sleep added before the walk:

- 7/8: A second write of the same value returns while the first writer is
  still walking. A second "echo 0 > A/cgroup.freeze" comes back right away
  with A/B still frozen and its tasks stopped.

- 8/8: P has no tasks of its own and its child C has cgroup.freeze set
  with a frozen task. On "echo 1 > P/cgroup.freeze", P reports frozen 1 at
  once. If "echo 0 > C/cgroup.freeze" comes in before P's walk reaches C,
  C's CGRP_FREEZING_PARENT isn't set yet, so C thaws, P goes back to
  frozen 0 and the task runs until P's walk gets to C. This doesn't happen
  at 7/8, which reads the parent's state under css_set_lock.

So, the mutex is needed after all. Can you bring it back with a comment
which explains why it's needed? The above should make that more obvious.

>  - Moves inside the tree: a migration, or a CLONE_INTO_CGROUP fork, bumps
>    a counter in every cgroup whose subtree holds both its source and its
>    destination. The kill walks again if its cgroup's counter changed
>    during a walk, until the writer has a fatal signal pending.

A writer inside the tree gets SIGKILL from its own first walk and doesn't
walk again, so a task which moves inside the tree during that walk
survives. With a sleep added after each cgroup's task walk, a task moved
from a cgroup which hasn't been walked yet to one which has is killed when
the writer is outside the tree and survives when the writer is inside.

Patching this up in the loop becomes nasty. Kill and freeze are doing the
same thing here: push a state down the subtree, apply it to the tasks and
catch the tasks which get in while it's in effect. How about unifying the
two instead of having kill piggyback on the freezer? ie. the cgroups get
marked as being killed the same way they get marked as freezing, a task
which gets into a cgroup which is being killed is killed on the spot, and
both go through the same walk under the same mutex. Then,
subtree_migrate_seq, the re-walk and the fatal signal test can go away.

Thanks.

--
tejun
