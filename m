Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861661;
	b=dQu0Bihs7qRANm0lNWAbguT8wBDCFZYNq8vcnXAWZyUaVnTe4g4R3ZWgBp8xHHTWOUgI
	 m9D2nHuTf2V/5s2h3Vv8kygfP5fcqRCznGu3IYcvtnfgY34De5BkZYHGsGl+1GltW3TD6
	 9+o5AMDbrmAa7wfKMXfaq2P9CYHWGIxIQZRc6L9rnvbvOjpyRb503aJcHSLsQ+2oIWjN0
	 fvXGiMcqABBs7UWrWICVeVC+cM6OkpHYhhDRQcnmZVoqVu1/wpNSuIRGXPaKq6iYIAmHe
	 enPXaQyd6uVJdwRHUIevPTUiqC3lvko/jLN3xrKWVfS3gN9Sx1LfvhHR+FmhrRA0X9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861661;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=UkW/zChVudZqll0xeZDkeRaPIj01A2MO+4yQn8ccCAb7VNm8DM/m9/BipHN2/FpdgvGn
	 oxy154kI6neLwKMwGZvw5HPDgiZcqBoXvjUbVz5cpv68zswqTcFlgZnCyrXd7QiZw0+jF
	 GW3KyoMb9lmhPra+Wqlt6sWxaYHB7jGFosJg/WqH7M+caKQF8Xc5VmVtzEjbZ5TPsISlD
	 qKPk309ePQ1n8rOQDBr6Qh9pZSrAw2NSDNGYccDncrZg8DJDPbKGfkF0eCs3JhMzNdfyM
	 tDrMWcwdGpkCaPwDgDXcN8r8LJkY/Dc1am8xDM4bXLnA9Lcc/6uOBLr6AgCg7bThYNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iLRH5fm1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iLRH5fm1;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422F6606A333;
	Mon, 21 Dec 2026 14:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iLRH5fm1;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iLRH5fm1
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5A9661F843;
	Mon, 21 Dec 2026 14:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797861659; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=J2rKfoM6uSGtfVODk1+qAPLU59FKBuwp2dM+eeEuPGCIaAdzg6I2h+cds/EGExfsL0T1Dq
	7gvIaofF1kdYtwNdN/GuFHshr/PlEdOh70iiaKUgUD7o/yXtgGT/L7yjEch5Gr4+VnE1xf
	1oJmPrk6BiYxB9wofqnkma/RhW84ORU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797861659;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=iLRH5fm1J3sdUyYadVR24OkpLQVj+SVuA+PEp7NM2M7u3SDWmRh0GVJHVgz/RHkwfQrKKS
	1YskmgeLVgNUNvAg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797861659; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=J2rKfoM6uSGtfVODk1+qAPLU59FKBuwp2dM+eeEuPGCIaAdzg6I2h+cds/EGExfsL0T1Dq
	7gvIaofF1kdYtwNdN/GuFHshr/PlEdOh70iiaKUgUD7o/yXtgGT/L7yjEch5Gr4+VnE1xf
	1oJmPrk6BiYxB9wofqnkma/RhW84ORU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797861659;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=iLRH5fm1J3sdUyYadVR24OkpLQVj+SVuA+PEp7NM2M7u3SDWmRh0GVJHVgz/RHkwfQrKKS
	1YskmgeLVgNUNvAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 453701339F;
	Mon, 21 Dec 2026 14:00:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fLTNDBsxKWsmeQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 14:00:59 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id BF88319260A; Mon, 21 Dec 2026 15:00:50 +0100 (CET)
Date: Mon, 21 Dec 2026 15:00:50 +0100
From: Jan Kara <jack@suse.cz>
To: Viacheslav Dubeyko <vdubeyko@coreweave.com>
Cc: cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, slava@dubeyko.com, 
	sdimitropoulos@coreweave.com, bly@coreweave.com, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Joanne Koong <joannelkoong@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling
 on them
Message-ID: <3w2uqbzr7dcepgo4zztqwtrsmssgsdbmq3lhz3o734njiqr3pp@ufzfgznanigu>
References: <20261218220842.97513-1-vdubeyko@coreweave.com>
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
In-Reply-To: <20261218220842.97513-1-vdubeyko@coreweave.com>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[18];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,linux.dev:email,infradead.org:email,coreweave.com:email,linux-foundation.org:email,kvack.org:email,cmpxchg.org:email,suse.cz:email];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,kvack.org,dubeyko.com,coreweave.com,cmpxchg.org,kernel.org,linux.dev,linux-foundation.org,infradead.org,suse.cz,gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[linux.dev:email,infradead.org:email,imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Flag: NO
X-Spam-Level: 

[Adding Joanne and Yosry to CC since they looked into this problem in the
past]

On Fri 18-12-26 14:08:42, Viacheslav Dubeyko wrote:
> Since commit d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from
> mem_cgroup_wb_stats"), balance_dirty_pages() sees a memcg's dirty and
> writeback counts as of the last periodic rstat flush:
> mem_cgroup_flush_stats_ratelimited() flushes only when the flusher,
> which runs every two seconds, is a full period late. That commit
> accepted that "the dirty throttling might be decided on stale memcg
> stats".

Yeah, this is a know problem, we were just struggling with acceptable
solution that would not induce too big overhead.

> The stale stats can stall a writer for up to two seconds. A task
> dirtying pages quickly in a memcg overshoots the memcg domain's limit,
> because it runs free on the old counts. If the periodic flush lands at
> that peak, the domain reads above its hard limit until the next flush,
> even after writeback has cleaned the pages. task_ratelimit is then zero,
> and the task sleeps max_pause at a time, making almost no progress.
> 
> Reproducer: an 8-CPU, 16 GiB VM, XFS on a brd RAM disk, and a 512 MiB
> memcg (cgroup writeback in effect):
> 
>   systemd-run --wait -p MemoryMax=512M -p MemorySwapMax=0 \
>     fio --name=w --filename=/mnt/xfs/f --size=2g --rw=write --bs=1m \
>         --ioengine=psync --end_fsync=1
> 
> 1 run in 20 drops from about 11 GB/s to 0.94 GB/s. During the stall the
> balance_dirty_pages tracepoint shows the memcg domain (cgroup_ino set,
> limit=25544 pages) with dirty frozen at 117956 pages for two seconds,
> while wb_dirty is 0 to 37 pages. The task pauses about 230 times, with
> task_ratelimit=0 and pause=4.
> 
> Before the first sleep on the memcg domain in a balance_dirty_pages()
> call, flush the memcg's stats and evaluate the limits again. The free
> run and the short-pause paths, which are what that commit made cheap,
> keep the ratelimited read. mem_cgroup_flush_stats() also skips the
> flush unless enough updates are pending, so a task that really is over
> its memcg's limit pays at most one cheap flush per call before sleeping.
> 
> Results with the reproducer above. In 20 single-writer runs, before
> the fix one run stalled for two seconds (0.94 GB/s); the others ran at
> 8.2-11.9 GB/s. After it, no run stalls. Three still pause once for
> 200 ms (5.1-5.5 GB/s), where the freshly flushed stats show the memcg
> really over its limit; the others ran at 9.5-13.5 GB/s.
> 
> Eight writers doing 4 KiB random writes to the same 2 GiB file for 15
> seconds (fio --rw=randwrite --bs=4k --numjobs=8 --end_fsync=1), 5 runs,
> median [min-max]:
> 
>   before  237K [214K-284K] IOPS
>   after   363K [350K-390K] IOPS
> 
> Flushing whenever the memcg domain was over its free run ceiling, before
> deciding whether to sleep, also removed the stalls. But it cost about 4%
> in the single-writer case, so the flush is limited to the sleeping path.

Yeah, this is a bit ad hoc solution but if it's making things significantly
better without big overhead then I guess we can live with it.

> Fixes: d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from mem_cgroup_wb_stats")
> Signed-off-by: Viacheslav Dubeyko <vdubeyko@coreweave.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
> Cc: Jan Kara <jack@suse.cz>
> Cc: cgroups@vger.kernel.org
> Cc: linux-mm@kvack.org
> Cc: linux-fsdevel@vger.kernel.org

The patch looks good to me. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  include/linux/memcontrol.h |  5 +++++
>  mm/memcontrol.c            | 13 +++++++++++++
>  mm/page-writeback.c        | 15 +++++++++++++++
>  3 files changed, 33 insertions(+)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 69e1bcc67c58..6dc5177bfeba 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1620,6 +1620,7 @@ struct wb_domain *mem_cgroup_wb_domain(struct bdi_writeback *wb);
>  void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
>  			 unsigned long *pheadroom, unsigned long *pdirty,
>  			 unsigned long *pwriteback);
> +void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb);
>  
>  void mem_cgroup_track_foreign_dirty_slowpath(struct folio *folio,
>  					     struct bdi_writeback *wb);
> @@ -1659,6 +1660,10 @@ static inline void mem_cgroup_wb_stats(struct bdi_writeback *wb,
>  {
>  }
>  
> +static inline void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
> +{
> +}
> +
>  static inline void mem_cgroup_track_foreign_dirty(struct folio *folio,
>  						  struct bdi_writeback *wb)
>  {
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..b91ac32fafc9 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -3917,6 +3917,19 @@ void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
>  	}
>  }
>  
> +/**
> + * mem_cgroup_wb_flush_stats - bring @wb's memcg stats up to date
> + * @wb: bdi_writeback in question
> + *
> + * mem_cgroup_wb_stats() reads stats that only the periodic flusher keeps
> + * fresh, so they may lag by up to two flush periods. Flush them before a
> + * decision that should not rest on stale numbers.
> + */
> +void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
> +{
> +	mem_cgroup_flush_stats(mem_cgroup_from_css(wb->memcg_css));
> +}
> +
>  /*
>   * Foreign dirty flushing
>   *
> diff --git a/mm/page-writeback.c b/mm/page-writeback.c
> index 0694ec4098f6..0b9fa2ed911c 100644
> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -1809,6 +1809,7 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
>  	unsigned long dirty_ratelimit;
>  	struct backing_dev_info *bdi = wb->bdi;
>  	bool strictlimit = bdi->capabilities & BDI_CAP_STRICTLIMIT;
> +	bool memcg_flushed = false;
>  	unsigned long start_time = jiffies;
>  	int ret = 0;
>  
> @@ -1948,6 +1949,20 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
>  		}
>  
>  pause:
> +		/*
> +		 * The memcg stats come from a ratelimited flush and can be
> +		 * two flush periods old. Pages that writeback cleaned long
> +		 * ago may still count as dirty and pause the task at a zero
> +		 * ratelimit until the next periodic flush. Before the first
> +		 * sleep on the memcg domain, flush and look again; the task is
> +		 * about to sleep anyway.
> +		 */
> +		if (sdtc == mdtc && !memcg_flushed) {
> +			mem_cgroup_wb_flush_stats(wb);
> +			memcg_flushed = true;
> +			continue;
> +		}
> +
>  		trace_balance_dirty_pages(wb,
>  					  sdtc,
>  					  dirty_ratelimit,
> -- 
> 2.55.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
