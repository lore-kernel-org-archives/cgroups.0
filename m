Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346711;
	b=ZSvfbiL+fOxGgLbUNSxBait9R/UseTsK0H1N8ghC7BAFEr81UHaTcTe8oU+TODmD6vSA
	 HH8lI3uY/yr0j9iXo1Mbw5rwanGSCTYdHxckzfx+7hPzKGUGlGJJnS8l93A8/5I1SCkRM
	 93BlclhV0slZxakxCIVHUsoTl9+mrCifOn0AekhJZeOf4pnAtNq4S3HLTrtHuuvubo7Nr
	 z6OrCxiBEfkqoRexJYnptkpz+UPV82xWIZUsPlHpavAzjT8tXH7+KjGzFY56wgPpjZcU2
	 r1fyh7VMLXwf2aYADRekJhpUO1XnlaU8lQ321l1h5C2NqIyhjuwi2/2Q7aKdMx0TFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346711;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=huVWHzTjBMQyL249bnR2ZJNDFGici83gSgLalLbVpRA=;
	b=aNbsSrdSrqrG8T+cfLQw+eyE25zGc9yvzZmq15kNcUpVV3eOXStr0H/3RzZ1C2RVRyb+
	 P1DcDgE2uQ/FiB92GarVU1Z9NZW1R0KPQbYSR14zvfjvHKyWb/SqbjTEgiEX0w3HaE/gE
	 w8QpXxMdjRVCaeqQGzB9jh8PJJhgUokbcpooHBFztN8ysC7OSC4bJhbC8EDI7gEnsyo+7
	 b3LKvuZqK/EhxxizazjuPuVl+ZEFAqBTqQDMX4hZDBLrsvNHkhSoDy9lqhwwy0noo//ql
	 zI5Em1NEoHMjvFnHYDQcC5sFOOQMKjK+bmH2k84dCZclQqhrjPKdPqZD1tA4otnDnmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dJGc07kr;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1T9pSbdE;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aQM6tT+z;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=y6aO3qJq;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27B8606A322;
	Tue, 15 Dec 2026 14:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dJGc07kr;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1T9pSbdE;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aQM6tT+z;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=y6aO3qJq
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DEC5A22764;
	Tue, 15 Dec 2026 14:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797346707; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=huVWHzTjBMQyL249bnR2ZJNDFGici83gSgLalLbVpRA=;
	b=dJGc07krHvRWjYh0Cwfa41z/2z133uNmI5EmQCz4VCgaFihtGUqkCZKtUphnidHTOJDNkf
	QXsFNXgYcKCMo69cz6TrlaefdDkyim76arKqHJyJqiMUM2t7pPAJ3xDJVYIueIoR+KNS79
	kW6aomWN3ZOhZkpc7JOKeFAwIfpoEUA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797346707;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=huVWHzTjBMQyL249bnR2ZJNDFGici83gSgLalLbVpRA=;
	b=1T9pSbdE8nivV1wqxkkucFahTLfxCwqJ4sMJpwbI3WSUXYwXu6BiAsbzsmkQtwX8l1DR1m
	0UvGcdazi5ItZvCw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=aQM6tT+z;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=y6aO3qJq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797346706; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=huVWHzTjBMQyL249bnR2ZJNDFGici83gSgLalLbVpRA=;
	b=aQM6tT+zEzCZ7rlpGUtFQRXKZ89Lpt8fR6tpCtzEFvGXJiVeufB943v67K6q0YQPmDOi4x
	nnV0dY45kgZhw83+poVhsFE994BTCUdlZsLEXQVIMB8CzAz0LqTaMp3YXX2odFrKyF17Dl
	Dkoq3j0BZQOXi22z2yURrV6D0gQqoNQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797346706;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=huVWHzTjBMQyL249bnR2ZJNDFGici83gSgLalLbVpRA=;
	b=y6aO3qJqoYqwn8Uj2G2O0YNNyXLNDBa1m2pZNjAUjSsZHz8iXos61WzZzQ+xjOqM4unzB0
	LY7EgJnOGM1jayAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A3F9013408;
	Tue, 15 Dec 2026 14:58:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Iw0gJJJVIWtvfAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 14:58:26 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 3E8BC11EA37; Tue, 15 Dec 2026 15:58:26 +0100 (CET)
Date: Tue, 15 Dec 2026 15:58:26 +0100
From: Jan Kara <jack@suse.cz>
To: pavee.zheng@gmail.com
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	Baokun Li <libaokun@linux.alibaba.com>, Liz Fong-Jones <lizf@honeycomb.io>, 
	linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] writeback: pin bdi in inode_switch_wbs_work_fn() for
 root wb
Message-ID: <vvijyq5e45g5bpljsxq3bpgx7mlcwmgyohrqurcw3b57ucjd76@f3mwcnxd2fj3>
References: <20261212-writeback-pin-bdi-root-wb-v1-1-7d677ac2f421@gmail.com>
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
In-Reply-To: <20261212-writeback-pin-bdi-root-wb-v1-1-7d677ac2f421@gmail.com>
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_TRACE(0.00)[suse.cz:+];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -11.51
X-Spam-Level: 
X-Rspamd-Queue-Id: DEC5A22764
X-Spam-Flag: NO

On Sat 12-12-26 23:08:06, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> Commit 31c1d19ead2c ("writeback: use a per-sb counter to drain inode wb
> switches at umount") replaced flush_workqueue(isw_wq) in
> cgroup_writeback_umount() with a per-sb counter drained via
> cgroup_writeback_unpin(sb).  However, process_inode_switch_wbs() calls
> cgroup_writeback_unpin(sb) before calling wb_put(new_wb), and
> inode_switch_wbs_work_fn() subsequently calls wb_put(new_wb).
> 
> For non-root cgwbs, inode_switch_wbs_work_fn() grabs a percpu_ref on
> new_wb via wb_get(new_wb), which pins new_wb->bdi until
> cgwb_release_workfn() drops it.  For the root writeback (&bdi->wb),
> wb->refcnt is unused, so wb_get() and wb_put() do not keep bdi alive
> (while wb_put() still dereferences wb->bdi).  Once
> cgroup_writeback_unpin(sb) wakes umount, generic_shutdown_super() can
> unregister and free bdi via bdi_put(sb->s_bdi) -> release_bdi() ->
> kfree(bdi) before process_inode_switch_wbs() and
> inode_switch_wbs_work_fn() finish accessing &bdi->wb:
> 
>   BUG: KASAN: slab-use-after-free in inode_switch_wbs_work_fn+0xf9c/0x1330
>   Read of size 8 at addr ffff00000c632068 by task kworker/0:2/67
>   Workqueue: inode_switch_wbs inode_switch_wbs_work_fn
>   Call trace:
>    __asan_load8
>    inode_switch_wbs_work_fn
>    process_one_work
>   Freed by task 93:
>    kfree
>    release_bdi
>    bdi_put
>    generic_shutdown_super
>    kill_anon_super
>    btrfs_kill_super
> 
> In inode_switch_wbs_work_fn(), when new_wb is &bdi->wb and list is
> non-empty (at which point every queued isw still holds
> cgroup_writeback_pin(sb) and pinned inodes referencing a non-root
> old_wb, keeping bdi alive), pin bdi directly with bdi_get() instead of
> wb_get(), and drop it with bdi_put() after processing all items.
> 
> Fixes: 31c1d19ead2c ("writeback: use a per-sb counter to drain inode wb switches at umount")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>

Ho, hum, ok. I was thinking about it and yes, I think grabbing the bdi ref
is the cleanest way out of this. But I just wouldn't bother with the
conditional and do bdi_get() / bdi_put() unconditionally with a comment
that this keeps root wb alive as well.

								Honza

> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 15260cf2a29b..af2e2bf3e0d3 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -593,7 +593,9 @@ void inode_switch_wbs_work_fn(struct work_struct *work)
>  	struct bdi_writeback *new_wb = container_of(work, struct bdi_writeback,
>  						    switch_work);
>  	struct inode_switch_wbs_context *isw, *next_isw;
> +	struct backing_dev_info *bdi;
>  	struct llist_node *list;
> +	bool is_root;
>  
>  	list = llist_del_all(&new_wb->switch_wbs_ctxs);
>  	/*
> @@ -603,11 +605,18 @@ void inode_switch_wbs_work_fn(struct work_struct *work)
>  	if (WARN_ON_ONCE(!list))
>  		return;
>  
> +	bdi = new_wb->bdi;
> +	is_root = (new_wb == &bdi->wb);
> +
>  	/*
>  	 * Grab our reference to wb so that it cannot get freed under us
> -	 * after we process all the isw items.
> +	 * after we process all the isw items.  For the root wb, wb_get()
> +	 * is a no-op, so pin its parent bdi directly instead.
>  	 */
> -	wb_get(new_wb);
> +	if (is_root)
> +		bdi_get(bdi);
> +	else
> +		wb_get(new_wb);
>  	/*
>  	 * In addition to synchronizing among switchers, I_WB_SWITCH
>  	 * tells the RCU protected stat update paths to grab the i_page
> @@ -619,7 +628,11 @@ void inode_switch_wbs_work_fn(struct work_struct *work)
>  
>  	llist_for_each_entry_safe(isw, next_isw, list, list)
>  		process_inode_switch_wbs(new_wb, isw);
> -	wb_put(new_wb);
> +
> +	if (is_root)
> +		bdi_put(bdi);
> +	else
> +		wb_put(new_wb);
>  }
>  
>  static bool inode_prepare_wbs_switch(struct inode *inode,
> 
> ---
> base-commit: 0ca54c94c5b1c4280fe344ac848faec1e425f095
> change-id: 20261212-writeback-pin-bdi-root-wb-14e1e7fe5f30
> 
> Best regards,
> --  
> Pavee Zheng <pavee.zheng@gmail.com>
> 
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
