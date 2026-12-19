Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699794;
	b=OnT33kJ0ZOzrrZbW09t6u+cWnxcCIFYXo909pIUapbTH1JvgJte6YUeNOJQC+supvHxj
	 mYByiK6JtsPcLzfYZyF+Sft6wjKN/O/VSFa9Zu7VdxS+G2lkrbcRTqboP5Ut/z7w5uVYH
	 wWF77OqMWqkccub4ejNaWTxx7lDMKSHxnqxhxJ5xapEFnv58jzy5JZXQ8Ll0yxXpxccyy
	 oyj7bNkFSDhO8kl55N1Q5OLCyAULrLBc7ne06aWVt2HVSAnwM+V2zJP2AfmyF46aJ830u
	 fmd3MuRupmFk5yARAdnn8c+fQ0kp7VGjZw8uPY5AFY8Rry2shFAy51705EGLb6yi7Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699794;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4gvD7GuRBV/YV19bj+OL87rCAAyQ8TWSD8ymvbVHnKI=;
	b=u0Y/OWKAzKvk2cevHHJxmhrsIZ7e+00zGz+1OzQ4AI9ds0XKT5jcw2YLn4VbISKmG6TS
	 zrxtoUP2z27ic/Ylmn70GLN2VRHfZLTMcaHFk9t7LMaCoz7ibuMbU7mjv/YyjcQDl3tV8
	 aJqBRl7xaWkloDJ1Stdhp2Ka2uwErWWcp+s22A4HEt4z+Jl8DaGPCcv7WU9yXRxREFxEA
	 ggFr4mus1PMtYWowdhlqQMWY6I81pPvuhPyp+9CBup8VaofXuatReWM/FUwuh0qjBMTkc
	 uK6j2gDjEGTcFXJ0C4Uf9XaVJX1ASGD6ep8fekpTdXZPdwGsYHoaUUP/G0IpAQZWmJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECyv2Jrz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D3E606A32F;
	Sat, 19 Dec 2026 17:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECyv2Jrz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 853261F000D9;
	Sat, 19 Dec 2026 17:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699794;
	bh=4gvD7GuRBV/YV19bj+OL87rCAAyQ8TWSD8ymvbVHnKI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ECyv2JrzUiF0u3ak1TJILOpyCBvsEF6o8OwNWCMW8V6qLhOBcWaxuuLk/pMfAqvUp
	 qEh5zFVV+mpJCQwTVe5Uv2Hnce4H+Mrbzh4po5VjNUm1syjVhWAMu3VPKjZxL539vM
	 IXi+Fmy8vjDKutgwVKL+yU66wnjdES8aAvgybSjB6T0JY9HZ1JKvLx4BYMiO7ytfjZ
	 TYx0ksdvC/W1mWTARJL/MjDHNqoOcoVB/OdB54tMLVO37Mm+nRvVTRiKxqJnvVLSg0
	 0Vbf46TPFBA7cttFCR6E34NqCPWMVOeFYYMlBqS6oqYu99tgpu+lfw/7fVrU+NtPLw
	 mpaukJbVnqxUA==
Date: Sat, 19 Dec 2026 07:03:13 -1000
Message-ID: <81ed67f14fffab8813e2755019232079@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill and cgroup.freeze
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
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

On Wed, Dec 09, 2026 at 08:55:17AM -0800, Shakeel Butt wrote:
> Patch 4 tests cgroup.kill in threaded cgroups, which must keep working,
> and in invalid domains (bug 2). Patch 5 splits the kernfs active
> reference handling out of cgroup_kn_lock_live(). Patch 6 moves
> cgroup.kill off cgroup_mutex, patch 7 does the same for cgroup.freeze,
> and patch 8 keeps the freezer state in one field under css_set_lock.

The kill part generally looks good to me. Some comments:

- 1/8: kill_seq_changed is a bit of a misnomer as it's also set when a
  walk was already in progress at the time of the sample. Maybe
  kill_raced?

- 6/8: Can you use guard(mutex) for kill_mutex in __cgroup_kill() and
  scoped_guard(spinlock_irq) for the two short css_set_lock sections in
  cgroup_kill()?

- 6/8: cgroup_subtree_migrated() sits between cgroup_migrate_execute()
  and its kernel-doc comment. Can you move it above the comment?

- 6/8: Can you add a fatal_signal_pending() test to the re-walk loop?
  Keeping the loop going by moving new tasks in is user error, so I don't
  think it needs more than that.

- 6/8: The walk doesn't reschedule while it goes over unpopulated
  cgroups. Maybe do what the freeze walk in 7/8 does?

- Let's use a single space between sentences in the comments.

I haven't read the freeze part closely yet. The following on 7/8 is from
a Claude-generated review. It's fully AI-generated and I haven't vetted
the points.

- cgroup_freeze() decides whether to walk a cgroup's tasks with
  cgroup_is_populated(), which is also true when only descendants have
  tasks. cgroup_has_tasks() would skip the cgroups which have no tasks
  of their own.

- cgroup_freeze_mutex may not be needed for the freeze state. Every step
  of the walk sets a cgroup or a task from the current state under
  css_set_lock, so two interleaved walks end in the same state. A model
  check of two concurrent writers without the mutex found no violation.
  It didn't cover freeze_seq, the cgroup.events notifications or the
  order of the writes as seen from userspace. Is the mutex there for one
  of those?

Thanks.

--
tejun
