Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753645;
	b=o418l6e8vralTZm/eUz3+9S7tbBSl6stLobkpRt8xSwuNeqzZ+pgGvLsdZ20sg0oXAnL
	 x1aUCemO+4GFuU/1vXHCxQkadHzorN7Ctog07MQtVYJ6HbfpAowUH+w96h9X21XN4wP0d
	 D6aU/bF09xjmTlB5CH3OlAOX4fWmdqBrddXMMUYuLIn8CYPlga5hI77c3QqA0qwt+eSbB
	 5IzWBAW71k6fwBTvOxFDkM62M+W5HCkjVTLwgDSB7hkOx0onUvmF102BqG1Iu/seD5r5W
	 6jkNO7fojicCh/fqcXf5VwUSY6YIhQpuYK6sK5e09t2JuuJxVGDbf1goUtUTizLjhxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753645;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uDDPoSwWpTaZqNn24gH2ckJNjdb+BjWF6hzjQVry7iY=;
	b=g5fad32nKqU/erfzCwceafEag01DAZZS33ykO+LGl2OjhnRvQTe4QfhfDThATcAE+pYd
	 A+XCy0FQv71R5tJRMEfeQ/+/58csKHs28jmmgkIAK6FYIwVlROulW5OmFbN9o87MjABIC
	 fjoT4IHyTTDPfvaZDB6cjkf107VK2yq518oK1YVOF9j6UqbNR7DvBHEa4Uny6LliC8c9I
	 MgoNhSfb19ptAxiFO+mzsTnE7AkyYbLVNReivQNMv/vYh2Aqr9bAFQiwH4kVpZ1sG2y+u
	 4tEDYMliu8ISc2PeJ5cRTV/H/bwWkW6T2EdslhN3slJjZ+VlzVrldxzeDIwyuu6gomw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9UNvg46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF07F606A31D;
	Tue,  8 Dec 2026 18:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9UNvg46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66E181F0092B;
	Tue,  8 Dec 2026 18:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753644;
	bh=uDDPoSwWpTaZqNn24gH2ckJNjdb+BjWF6hzjQVry7iY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J9UNvg46gKFHEDxPL+874j8ufSnlQv00pepeqHQs5w6fSMiQSFxiHd5zyI8D8p2tn
	 Liw1JXL5skZnnhhnSRBFGXZmsiC3DN0W0aY6hUWGLJKvn+ppgCv6M9rV0ijGa1vFeI
	 vTmV+zVzeXA4mH+mw52mDC/l4UjexZlgTcTIo/JghtSNMMmIYKeJ5IVyuooUB1DEhN
	 MbfJlUGloXnPHdpi2zHTOJoGjMb7cGVv51yK5t8jVQi0wPJ/lJpezBHM4dO4trEgxA
	 g9xYecj2lVxnDabAHlAaua5BB6PfypHRsaKfoaSeCjiNYxDP98wWzTB6EdMRj+woc0
	 KVk8xQV8UsmGg==
Date: Tue, 08 Dec 2026 08:14:03 -1000
Message-ID: <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for cgroup.kill
In-Reply-To: <20261204184041.1489976-12-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-12-shakeel.butt@linux.dev>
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

On Fri, Dec 04, 2026 at 10:40:40AM -0800, Shakeel Butt wrote:
> cgroup_mutex kept the cgroup and its subtree stable, and blocked
> migrations, CLONE_INTO_CGROUP forks and switches to threaded during the
> kill. Replace it:

I don't think we need to replace most of these. They were extra semantics
that we got out of holding cgroup_mutex. The only guarantee we need is that
every task which is in the subtree at the time of the kill gets killed.
When a task moving into or out of the subtree, whether through migration
or CLONE_INTO_CGROUP, races a kill, the order between the two can't be
strictly defined and either outcome is fine.

The same goes for a switch to threaded during a kill. A thread which joins
the cgroup afterwards is a task moving into the subtree, and it's fine if
its process gets killed. Refusing cgroup.kill on a cgroup which is already
threaded or below one is enough.

So, the races that need covering are forks and migrations within the
subtree. For migrations, can't we do something similar to what we do for
forks: detect any migration within the subtree and walk again if there was
one? Migration is a cold path after all. Something like:

	/*
	 * In struct cgroup. Changes whenever a task moves between two
	 * css_sets which are both in the subtree.
	 */
	seqcount_spinlock_t subtree_migrate_seq;

	/*
	 * In cgroup_migrate_execute() and, for CLONE_INTO_CGROUP,
	 * cgroup_post_fork(), under css_set_lock.
	 */
	for (i = 1; i <= min(src->level, dst->level); i++) {
		if (src->ancestors[i] != dst->ancestors[i])
			break;
		write_seqcount_invalidate(&src->ancestors[i]->subtree_migrate_seq);
	}

	/* cgroup_kill() */
	do {
		seq = read_seqcount_begin(&cgrp->subtree_migrate_seq);
		/* walk the subtree */
	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq));

All the signals then come from the writer, so cgroup_kills, the writer pid
and the forced SIGKILL decisions wouldn't be needed, and neither would the
EBUSY on the switch to threaded and CGRP_THREADED.

For forks, kill_seq had a single writer because of cgroup_mutex. Maybe add
a per-cgroup mutex which __cgroup_kill() holds while walking the cgroup's
tasks? Then, kill_seq can be the seqcount from the 02/12 thread and
nr_killing isn't needed.

AFAICS, cgroup_post_fork() then only needs to test the kill_seq of the
parent's cgroup, for CLONE_INTO_CGROUP too. If the parent's cgroup was
walked before the fork sampled kill_seq, the fork fails on the pending
SIGKILL. If it's walked between the sample and the child being linked,
kill_seq changes. If it's walked after that, the kill is still running and
sees the link in subtree_migrate_seq. That would take out subtree_kill_seq
and nr_subtree_kills too.

Thanks.

--
tejun
