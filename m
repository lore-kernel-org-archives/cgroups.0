Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657603;
	b=xRfA9mXrZRUEIp+Bj8KJ21i2Q+DmuGg+EhQmVgcm7+1we9unSk35TBBM1F/fxiwhXO5O
	 BWHLt3VnwoqgSsmOR4DcynUIiXfSADJxrXvMgGN8cFL5UUNxbKL6vvjAYB+mr6KeMnhlq
	 0OPsyAkbZkYXCkEY/K3Jwh4ylPCK9jQ94LhwlwHpu/qLelT/Ts97tS2kvw2V1B87KyKK2
	 SuYfaYw4L8QExkgoL0eDgCYcB2y0cfdRi4aW4ogTxwiHkNZm5F4e4CMC6QL3FFO4kyb5h
	 t5QEQ7vPCx8XzPo3dmscEgvDPSb5jHtkWHorlg0s2HWZhq09X9VtTRr/Z2/ofbdHC9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=pdPNMlHDVC0sUgPVG9Foxt9j9kxuzm4G2F4XD964FXk=;
	b=ltxWNr/4vx5qXs8h4v9K47/uxQkL8FMIWnAJSI+BWXZm+iIPuDs3eaZqCBtIXXNc/vfI
	 8L9PWHWZht2QyzvNN5V2uH8BLrgsSffKivcooH/3th+9HDobsicSdiBlQkdtmveh2AMZi
	 cwV50Hjrl71wZcvLHHDSiGjCiJzDZHtW4QDORi2mavD4o9Qc5i1RephBUc7QWB4J+jX/G
	 oHtJqCwuVVsAIz19NxRzi6HtSRpVlarkIYqVuN7SR3Ward5pjq6G91qJ61YoqGsJQqGkN
	 NMemQ0lWG2Fqg5nD14syDYxbEIsShf6AIiYvKiEmgexDFuzP5YMjP+tuxxyJTbLx6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieF8Wh4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37B6606A684;
	Wed, 30 Dec 2026 19:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ieF8Wh4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 891A01F000DE;
	Wed, 30 Dec 2026 19:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657602;
	bh=pdPNMlHDVC0sUgPVG9Foxt9j9kxuzm4G2F4XD964FXk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ieF8Wh4HDvskaTkroyctZXNVY3EEtcU1PWJgfdegisVXOUyaIG6TPNMZ3gh19e9Zb
	 z5aLAJ3k8vYBHByABAPhh8EM6amA6f8fto8Ay/cHmQqsfD0yg6hlObHIMchcxfASy7
	 6wSJgGIv/qFa9WteURCEsO9eL9GOsHvA4AvM87c8XiUYNBNZJsE/J1i+KgeIpoF0oH
	 aNj3pYtqEYL8q/aIcZcX915YIK6NpkCGBAz0PYbz+zRImEy/v58Fh3cXvViMsXa7Id
	 xOTd3DoN1QGktzsHgMH60ArB0Cc/jyweEnNLc7OMWGajeGZc5YpLvsmHeNvq8Iaafp
	 tawCVLeThuHRA==
From: Roman Gushchin <roman@kernel.org>
To: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Cc: Tejun Heo <tj@kernel.org>,  Johannes Weiner <hannes@cmpxchg.org>,
  Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>,  Roman Gushchin
 <roman.gushchin@linux.dev>,  Michal Hocko <mhocko@kernel.org>,  Shakeel
 Butt <shakeel.butt@linux.dev>,  Andrew Morton <akpm@linux-foundation.org>,
  Muchun Song <muchun.song@linux.dev>,  Vlastimil Babka
 <vbabka@kernel.org>,  Harry Yoo <harry@kernel.org>,  Hao Li
 <hao.li@linux.dev>,  Alexei Starovoitov <ast@kernel.org>,
  cgroups@vger.kernel.org,  linux-mm@kvack.org,  bpf@vger.kernel.org,
  sched-ext@lists.linux.dev,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] cgroup: queue css release work from irq_work
In-Reply-To: <20261230135934.77825-1-moha.bekh.pro@gmail.com> (Mohamed
	Bekheira's message of "Wed, 30 Dec 2026 14:59:34 +0100")
References: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
	<20261230135934.77825-1-moha.bekh.pro@gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Wed, 30 Dec 2026 19:06:42 +0000
Message-ID: <7ia48q1637wd.fsf@castle.c.googlers.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mohamed Bekheira <moha.bekh.pro@gmail.com> writes:

> kmalloc_nolock() can be called with a raw spinlock held. BPF local
> storage uses it, so it runs from sched_ext callbacks and tracepoints
> with a runqueue lock held, and charges the map's memcg there.
>
> That charge can drop the last reference of an offline memcg: when the
> per-CPU memcg stock is full, refill_stock() evicts another memcg with
> drain_stock(), which calls css_put(). An offline memcg can be pinned
> only by that stock, for example after a container exits with live
> sockets. css_release() then queues css->destroy_work, and waking the
> worker takes another CPU's runqueue lock while this CPU holds its own.
>
> This deadlocked a 24-CPU host running a sched_ext scheduler that creates
> task local storage in ops.running(), while Docker containers were
> started and stopped. CPU 16 holds its rq lock:
>
>   raw_spin_rq_lock_nested+0x27/0xb0
>   try_to_wake_up+0x261/0x860
>   __queue_work+0x191/0x5c0
>   queue_work_on+0x91/0xb0
>   drain_stock+0xaa/0xb0
>   refill_stock+0xb3/0x1d0
>   obj_cgroup_uncharge_pages+0x47/0xe0
>   __memcg_slab_post_alloc_hook+0x405/0x540
>   __kmalloc_nolock_noprof+0x473/0x4c0
>   [...]
>   bpf_task_storage_get+0xb8/0xd0
>   bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
>   [...]
>   __schedule+0x155/0x17c0
>
> and CPU 15, holding its own rq lock, waits for CPU 16's in
> ops.dispatch().
>
> sched_ext is not needed: a tp_btf/sched_switch program that creates
> task storage gives, in a 4-CPU lockdep VM, on the first trigger:
>
>   WARNING: possible circular locking dependency detected
>   memcg_nolock/114 is trying to acquire lock:
>    (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x110/0x780
>   but task is already holding lock:
>    (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
>
> followed by an RCU stall in try_to_wake_up().
>
> Any css_put() from such a context can hit this, not only the memcg
> stocks. Do what obj_cgroup_release() does: css_release() adds the css to
> a lockless list and queues an irq_work, which queues css->destroy_work
> on cgroup_release_wq as before. llist_add() and irq_work_queue() are
> safe in any context. release_node shares storage with destroy_work,
> which is only set up after the css has been taken off the list.
>
> Suggested-by: Roman Gushchin <roman.gushchin@linux.dev>
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Acked-by: Harry Yoo (Meta) <harry@kernel.org>
> Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>

Acked-by: Roman Gushchin <roman@kernel.org>

Thanks!
