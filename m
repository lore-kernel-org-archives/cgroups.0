Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831877;
	b=fyZRMJqs8bYfN1EmuhKcRCtwTgIH9xmnxVfA0t2r5DGpmMWuBssQgoXNfuVmOlgQ8UuM
	 Ux0pEvfwTeOdi2XZQvmOhQ6Q2+4XAOVG/wPix0WGgtjCcA7DfmI/Qew8tAqVuNjoZHko7
	 iFjApyX7iVWt/7ni9SNZ4TI3/ww+Hm1a02DD11d0lYHdljjDwwz0TYYwd+NKozi0zzo+S
	 cTTmzzIel6+LBj+9GwCsAY7QbfIaiQ6VAZTVs90G0An3lQ40bwoJPJR0wSrHlwolsTkxk
	 zQrJLBLaNomoX85PkbhN/I/aA1P3FW3D1Qm5iQ+J+gQVTLBsF5GWTx8NvFyoZQM1xmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831877;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m3gglHjXbUyvajRLY3EOlVWA6nEAtAjNXfb6bTZPCiQ=;
	b=txQq7afrf5OjkTG2DOYlcgQ7ivIPr/WjRbOlyJ+2lMWp2fbq4qozlL3pM6NNmpWNasUz
	 4yRGDeJrixtEVHbTzhGlwtWe3Xjne9FUa/GYZmApVrWGU+cQXEbWz3aAb/gUHO/xoGi4g
	 opKXNNn+COsB8RDgXelethgiO4SS3K6pZ7owVR0Y31wfCrEI32vMjcYy4AZ/FyTnKmzcj
	 gz3yaoxKJcLLicH0r1aat00F0HmR3Kx269LEs2cN5KCjo0StYTLJezyOJiAYHaiVFpSOh
	 D+9ZeIAcgUtBRy9SXgi759Mag5lbmtv2k2XLb/oLYcJhseEa4zj0/e9CKpGHNzwCnKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gY0aukrZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512C1606A333;
	Mon, 21 Dec 2026 05:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gY0aukrZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66ABF1F000D9;
	Mon, 21 Dec 2026 05:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797831876;
	bh=m3gglHjXbUyvajRLY3EOlVWA6nEAtAjNXfb6bTZPCiQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gY0aukrZhkMGJzzQnJY5Z5ijindjY+BcWHaZpjYYPqa/4SZlTXwZhQxRrnyqtLeMy
	 QlHo12KSOvQ8g8Qg2D6sYAfvaUlFXa5ZbqC6kVm9J8XGyr3w8G8fE3+h68xpULVQje
	 5IidBeK6RQbraXu/cGR7Iq732Ete3VG4F5G3HvCo=
Date: Sun, 20 Dec 2026 21:44:35 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>, Jan
 Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>, Johannes Weiner
 <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
Message-Id: <20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
In-Reply-To: <20261220114842.3175722-1-sunjunchao@bytedance.com>
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 20 Dec 2026 19:48:42 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:

> Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
> bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
> concurrent cgwb_release_workfn() executions.
> 
> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
> writeback structures on the same bdi can execute concurrently across
> CPUs.  Using a mutex serializes all of them: if one worker stalls in
> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
> cgwb_release_workfn() workers on that bdi block behind it, delaying
> memcg/blkcg teardown across the host.  We have observed this in
> production, with multiple cgwb_release_workfn() workers blocked in
> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().
> 
> All operations performed by cgwb_release_workfn() under the lock act on
> per-wb state or are already synchronized internally (wb->work_lock is
> per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
> and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
> exclusive synchronization against in-flight cgwb_release_workfn()
> workers.

Looks like a decent change just for more-concurrency reasons, but what
is causing workers to get stuck like this?

> Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
> the read lock in cgwb_release_workfn() and the write lock in
> cgwb_bdi_unregister().

Oh.  If a worker is stuck while holding the read_lock, doesn't everyone else
continue to get stuck in cgwb_bdi_unregister()'s write_lock?

