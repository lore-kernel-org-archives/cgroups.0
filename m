Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874436;
	b=DKa2df/O4piMfdSXFEHeOhwhq9Zyh0IPKnrqisietARIswwQ6nYEwNm8riWQNF48eszc
	 PvTr0ZvWm9EmEOmmV4ns/ygGbM9u41MZjfHk+vsetUkGQSYKbJha7+/72xWydUrQyhNPY
	 7wDIiouLSnQNXW7A4CDvdD+apPABmCLnkdNe4EGgyJBszHRTdFy/192F+pWN6pzEb9CjO
	 FUuQqxpCFXSXC9OP4DYPsoxkBDzwRT5/XopQ/yCyYCL8dOVOskL3aXPu7Rr5RUSQqx/kO
	 skXGXaUwghBUoy1yNtCkevq/qnCAfBTguoMsqLWvKcxBopMbII+sNb7DlSl1Do9DVMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874436;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6c9cRpHsy98I+v3zQpk+LVMPO54OE3aX2AXApCDQgek=;
	b=W130rwGw+Kbo1NAp1qsBB+Ga8yaPrrxLX8Q50o3P8kVo9/nwkQtn6g9940M9sT1yzdYZ
	 02ePXwGzmwQ+bUuy17YP/FYToiOMbnRLUp1earU5+R+6/A+n0Dvqr8CN+hqNpR/1WO3ES
	 y9KsZV/vfKEwkDNaP7gVnmZ3AY2z4HQcj2m3qVy+/doEEPlrOw/m1S7hFCfa1I1gOpNiB
	 g+3yLtCGrSULX4iVAi+30nLroO014QL0tRKM/NHz8ymTOT5JtFgr8+IIioZjpSWtKU++L
	 6Myxbt/yBqzh21bkZEYKv53drvxSYlyQmu3AkksfH9m+XlvFhLMb2HV3bEdNyOk1bAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmT7fldv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0D760A2BF5;
	Mon, 21 Dec 2026 17:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmT7fldv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FB531F00AE9;
	Mon, 21 Dec 2026 17:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874436;
	bh=6c9cRpHsy98I+v3zQpk+LVMPO54OE3aX2AXApCDQgek=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BmT7fldvI2EjIuKuwPNiecj8l9TMUgIZXSCqk1/MQRN1JgfZWqh3yhvz706Dxmd6c
	 dmdfz+lwvn/aV2Y6dIjxXkMZrcX1oB5jzHRTlY8YwiDXeMXk+J9mPVDbxg+sD+FIz8
	 gfcbtgmUnasWRCxjtjKHu+7GKlNLRGGjPPD7h6Pj4GnE+yFHWxMrpfRMWW7ISr5PgA
	 CIrPsv3I3GLy9vE143TjigTumtkmqgrS8qmdisfjT0FovTaJHSdwEr5vqxVbfLymX5
	 kxBK9TjOMH6ANe13c7xg5VPuv1+o52FnL2NiXEKQd2QOepKV2PerJt3sR5R+krTS0l
	 fMS68OeqIucrw==
Date: Mon, 21 Dec 2026 07:33:55 -1000
Message-ID: <6673e611312750ae38723d9136fae891@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to rw_semaphore
In-Reply-To: <20261220114842.3175722-1-sunjunchao@bytedance.com>
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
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

Hello, Julian.

On Sun, Dec 20, 2026 at 07:48:42PM +0800, Julian Sun wrote:
> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
> writeback structures on the same bdi can execute concurrently across
> CPUs.  Using a mutex serializes all of them: if one worker stalls in
> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
> cgwb_release_workfn() workers on that bdi block behind it, delaying
> memcg/blkcg teardown across the host.  We have observed this in
> production, with multiple cgwb_release_workfn() workers blocked in
> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().

Do you have a reproducer for the stall? If so, can you confirm that the
patch resolves it?

I'm skeptical because, AFAICS, a wb is released only after its refcnt
reaches zero and every attached inode and in-flight writeback holds a ref.
By the time cgwb_release_workfn() runs, there shouldn't be anything left
for wb_workfn() to write back, so the flush in wb_shutdown() shouldn't
take long. Also, as max_active is 1, a worker stalled there would still
block every release work item queued on the same CPU.

Thanks.

--
tejun
