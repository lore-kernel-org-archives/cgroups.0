Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866011;
	b=V1Gfqnwa9FJfrNzynYbs7xipoaH2zpF4mkpDWUAwYveukzkt6dnIPFDrYbr6MjiLWGSy
	 BeIEwRqqSmlVSUmL7hRl/73wSuUL3N0bCFpHih+PmtV8iTWJD16C+pKiuqvhDjvNj8BOt
	 4lhUdTVz3i2e8wAXFMnYubZJ3c41M07GBTaZNKUqV6QQ0m8mNMtfihU68VBhjKwL9+urN
	 7S3IHY+Nq02f7zW4Kf/5WLYJlgx3WA900vGa+ECNnOyKk1Qo6UfMcJzyEbM1xM0fBVDVJ
	 di3NSI6GdkcNAASp3YqZlWd1kjoaGvxh/IsQCu8EvwZSXTtcQFYyBEB9V4CYfugueBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866011;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=4UGmLBmeU/s8OrzDP6ER+IRLeRLRvhZg6mT6FZfjoJKWYUZ3YZTNidWYzG88zko/odIp
	 3aWRb1SNfbIhe3I//HhATwUZZX69ad0czfXhsRPc8TeRjpKqF9MEN4Twlb3jsaypxicH3
	 UJ64s1O64pR7LKE0QjYPIe1adtSbp2guYgdBszkpS/NHKsC8qRJtw3ogdcrOFjVA9fxHm
	 c9h6MxBpB0Jq+NVk4guxFdDFFVaGMd1HeuhAkRg6/3Nmfn8BZiYMoUrOQCXGOtcugvG+U
	 v2NDS4pvJAj7kwTkhSl1e9dmwXmFkiE8cmTmo1b01DA9ExaakUBXP5z8KsXiPbICLig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uWJcMNAb;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=p5oXClhl;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rn9AT66l;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EUnO6HQM;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E26606A31A;
	Mon, 21 Dec 2026 15:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uWJcMNAb;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=p5oXClhl;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rn9AT66l;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EUnO6HQM
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4852A226C9;
	Mon, 21 Dec 2026 15:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797866007; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=uWJcMNAbZJKiMmSSBlrh2ursHTWyROGZ9JFmSkNKM7Jxz0/lafDgci2IwCLpwo3zENWvoh
	Ok8/Kd9w2PwS2NSPEbbh8WReR68nwwYxin5j4LcTqlUsqdhCFdhIjlqEj0cyngvoC4KcSP
	4FEkaqPZqJLOPdo8iAboUGAPb/7kVPI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797866007;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=p5oXClhluiu+8TEYoiNEMtDSMiJa8RZUBi5v8o32wyFn+eFAHM3pnibCdhs3JE2UEHDhN7
	NVGuO+ildX4fh2Dg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=rn9AT66l;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=EUnO6HQM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797866006; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=rn9AT66lmQNGg3z52N9AgZ7XSuaq5d3wbywJcaHEzFgqerLn6JDboAeTUKmfGqqvjjTSzE
	/yYd9vTrY1S5aL6RnAzV7HbkNz1dFi5e/GeEZuaYdNjru0kAEGyd309l6KiOTbURu9fyCT
	daf/m+l+i1O0jyrKJA3+wN+0oUnY0hw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797866006;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=EUnO6HQMFGhLBnHcsF0DvgztNuzyyTcZcTOzvu0qI4SGTkgVtBH7HSsfwanYbJVZDHlEdc
	nDGRLWwUDL4PrzBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E9242134B1;
	Mon, 21 Dec 2026 15:13:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lW2INxVCKWuIPAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 15:13:25 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 839D3192644; Mon, 21 Dec 2026 16:13:25 +0100 (CET)
Date: Mon, 21 Dec 2026 16:13:25 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>, Jan Kara <jack@suse.cz>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
Message-ID: <crn57th4wt47bfd6njnehjcbbbdgrfywor3vthjsxlaek37juf@lubmu4v7gaoe>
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
Content-Disposition: inline
In-Reply-To: <20261220114842.3175722-1-sunjunchao@bytedance.com>
X-Spamd-Result: default: False [-9.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	MX_GOOD(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[16];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim,suse.cz:email,bytedance.com:email,suse.com:email]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -9.21
X-Spam-Level: 
X-Rspamd-Queue-Id: 4852A226C9
X-Spam-Flag: NO

On Sun 20-12-26 19:48:42, Julian Sun wrote:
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
> 
> Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
> the read lock in cgwb_release_workfn() and the write lock in
> cgwb_bdi_unregister().
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks like a nice improvement. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Changes in v2:
> - Fix bogus From: header left over from a temporary git repo.
> 
>  include/linux/backing-dev-defs.h |  2 +-
>  mm/backing-dev.c                 | 10 +++++-----
>  2 files changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
> index 4f1084937315..0fc4f15a3e14 100644
> --- a/include/linux/backing-dev-defs.h
> +++ b/include/linux/backing-dev-defs.h
> @@ -197,7 +197,7 @@ struct backing_dev_info {
>  	struct list_head wb_list; /* list of all wbs */
>  #ifdef CONFIG_CGROUP_WRITEBACK
>  	struct radix_tree_root cgwb_tree; /* radix tree of active cgroup wbs */
> -	struct mutex cgwb_release_mutex;  /* protect shutdown of wb structs */
> +	struct rw_semaphore cgwb_release_rwsem; /* protect shutdown of wb structs */
>  	struct rw_semaphore wb_switch_rwsem; /* no cgwb switch while syncing */
>  #endif
>  	wait_queue_head_t wb_waitq;
> diff --git a/mm/backing-dev.c b/mm/backing-dev.c
> index fad1495d3b20..7e413483ff7c 100644
> --- a/mm/backing-dev.c
> +++ b/mm/backing-dev.c
> @@ -614,7 +614,7 @@ static void cgwb_release_workfn(struct work_struct *work)
>  						release_work);
>  	struct backing_dev_info *bdi = wb->bdi;
>  
> -	mutex_lock(&wb->bdi->cgwb_release_mutex);
> +	down_read(&wb->bdi->cgwb_release_rwsem);
>  	wb_shutdown(wb);
>  
>  	css_put(wb->memcg_css);
> @@ -623,7 +623,7 @@ static void cgwb_release_workfn(struct work_struct *work)
>  	blkcg_unpin_online(wb->blkcg_css);
>  
>  	css_put(wb->blkcg_css);
> -	mutex_unlock(&wb->bdi->cgwb_release_mutex);
> +	up_read(&wb->bdi->cgwb_release_rwsem);
>  
>  	fprop_local_destroy_percpu(&wb->memcg_completions);
>  
> @@ -836,7 +836,7 @@ static int cgwb_bdi_init(struct backing_dev_info *bdi)
>  	int ret;
>  
>  	INIT_RADIX_TREE(&bdi->cgwb_tree, GFP_ATOMIC);
> -	mutex_init(&bdi->cgwb_release_mutex);
> +	init_rwsem(&bdi->cgwb_release_rwsem);
>  	init_rwsem(&bdi->wb_switch_rwsem);
>  
>  	ret = wb_init(&bdi->wb, bdi, GFP_KERNEL);
> @@ -862,7 +862,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
>  		cgwb_kill(*slot);
>  	spin_unlock_irq(&cgwb_lock);
>  
> -	mutex_lock(&bdi->cgwb_release_mutex);
> +	down_write(&bdi->cgwb_release_rwsem);
>  	spin_lock_irq(&cgwb_lock);
>  	while (!list_empty(&bdi->wb_list)) {
>  		wb = list_first_entry(&bdi->wb_list, struct bdi_writeback,
> @@ -872,7 +872,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
>  		spin_lock_irq(&cgwb_lock);
>  	}
>  	spin_unlock_irq(&cgwb_lock);
> -	mutex_unlock(&bdi->cgwb_release_mutex);
> +	up_write(&bdi->cgwb_release_rwsem);
>  }
>  
>  /*
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
