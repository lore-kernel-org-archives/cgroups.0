Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435476;
	b=vim6XPIMla835tS/OClFIqizyRKCvqSqkrFkoj2NREuwXQoaK9UEc0N0NU1XzEsc1B6g
	 s7TOFB8szSaJIBSw3jGq1maGD5cgUlZR1kLpAZ5qEScmU+HYciER53AVPWH+yXbXUn2uH
	 ZFzx33SYRFsEVWboqf3WRJocZ+xmF5Oj7AD0wwuMeLqKNKmNgNkzZlyFWU6W4U3i0H09O
	 NndsjISbdruMJqpGOuU1ApfCfcL28X5rHeNu6/Vn72EAZzxbzHRDOCPzDOccV57g+M25t
	 63rr9cvKeADZTBDvJ5J2c3To+piFHuDQgAaZ3RAV5IU4Y3LXGIQV+eaEVE7E//6/UKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435476;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=Rx44XP8725hps72o0Yjo6oH63K0CWjYJPpt5yGvu4lzzZEuXMohch407PkgFl7ZT/tKl
	 S2PY6LOxKZwxqvXez3SyAPH0jOyRrfb33CQ4aTAKp74x6gjhxlYT2ED8hoG+F1hG22alE
	 +G86aCna7D0WEqauRnDDn34xM421au882rGvN9ENhjixMrgOoED/2ViYqhr4xCrtUfgsS
	 2fJoFtvsOUtq1Sl8kHakV/hjsEgktGZ5IXS//FBWFoo/AxmiZHVCbfjO9L9XMxmpy7pph
	 L1E0gqu36LT6zJsixnBRjBmtUcqpxca0c29ERm+S6c1C+I0905fZB1UfzDecngshaJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=trnXLkvA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=08r1m7Ob;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="Ip8w/ke8";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nR9bUxAP;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC28606A31D;
	Wed, 16 Dec 2026 15:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=trnXLkvA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=08r1m7Ob;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Ip8w/ke8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nR9bUxAP
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 84A1C220CE;
	Wed, 16 Dec 2026 15:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435472; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=trnXLkvAruhHn2TM1QpY1+lSRENaP/kv7yT5Wpp2RO8MFSjOXnYpdTrtuD+rum7WGGfD5b
	BawtevMkfMbhA6PLuUvSsBCqOoYRF/zCSFjBxFrh1FVwpaFGzKTMbtKxfeje9YtrsPGsqn
	w99EAjmio77idBNgwYpHzEvcu39NgxI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435472;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=08r1m7ObsEP9gC3XJmc6LZ61EnCQRaZbzxgEdCtcf4TYpRfu+0eq2GFcM6fMAlUuK/xVn8
	Tp+gdGIzdurQ+WAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435471; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=Ip8w/ke822Re9wikWKZkq1w/7lqDozFTDd6yYfWHx2/J9P8P9e6xMqCTVzNbc9IWuY3ARx
	meESvkMZ26+mhxEBq5cJ6zcvfonTiMpYwCdA10IPrm74iSMs7d9m3SDmRr3SUQtq8QJ/5J
	AOxxWzYGTUXRXw5M4oIoKu8L2jiPkh8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435471;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=nR9bUxAPOh2oFoeriuhWq8W4GzmqpOmsXlloBT7HnSXbCqZovYkwFisDc9LFHcpf6TDuJW
	0GmyPDaPgH8G4+AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7D1A613408;
	Wed, 16 Dec 2026 15:37:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Ywp6HUewImtTawAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 15:37:43 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 1A61513D9D8; Wed, 16 Dec 2026 16:37:43 +0100 (CET)
Date: Wed, 16 Dec 2026 16:37:43 +0100
From: Jan Kara <jack@suse.cz>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Tejun Heo <tj@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] writeback: yield wb_switch_rwsem in
 process_inode_switch_wbs()
Message-ID: <y3onfzhqnnk6a35tcevapycl7la57cralb4aksi7j6jdlxt7xp@lsvtcyhhysa7>
References: <20261214124906.60735-1-zhujia.zj@bytedance.com>
 <20261215141252.22749-1-zhujia.zj@bytedance.com>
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
In-Reply-To: <20261215141252.22749-1-zhujia.zj@bytedance.com>
X-Spam-Flag: NO
X-Spam-Score: -9.30
X-Spamd-Result: default: False [-9.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[bytedance.com:email,imap1.dmz-prg2.suse.org:helo,suse.cz:email,suse.com:email]
X-Spam-Level: 

On Tue 15-12-26 22:12:52, Jia Zhu wrote:
> process_inode_switch_wbs() holds bdi->wb_switch_rwsem for read across an
> entire isw batch, keeping it held across mid-loop cond_resched() and any
> preemption between unlocking the wb list_locks and up_read().
> 
> On busy storage/container colocation and short-lived container hosts, a
> batch of up to 126 inodes with many dirty folios can be rescheduled or
> preempted repeatedly while scanning i_pages. The accumulated runqueue
> delays keep wb_switch_rwsem held for seconds, or even trigger hung-task
> warnings under heavy CPU contention, stalling sync_inodes_sb() writers,
> subsequent switch workers, and cgroup_writeback_umount().
> 
> When need_resched() is set with inodes remaining, break out of the loop,
> drop both list_locks and wb_switch_rwsem under preempt_disable(), and
> cond_resched() before reacquiring the locks for the remaining inodes.
> 
> 4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):
> 
>                                         Before           After
>   sched_switch holding read lock            51               0
>   wb_switch_rwsem hold p99/max   4.7 / 11.4 ms    0.5 / 0.8 ms
>   sync_inodes_sb() wait p99/max   3.5 / 8.7 ms     11 / 181 us
> 
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Changes in v2:
> - Defer wb_wakeup(), wb_put_many(), iput(), and cgroup_writeback_unpin()
>   until the full batch finishes instead of running them per chunk,
>   avoiding redundant flusher wakeups/refcnt updates and mid-batch iput()
>   blocking while I_WB_SWITCH remains set on unswitched inodes. (Sashiko)
> - Link to v1: https://lore.kernel.org/r/20261214124906.60735-1-zhujia.zj@bytedance.com
> 
>  fs/fs-writeback.c | 33 +++++++++++++++++++--------------
>  1 file changed, 19 insertions(+), 14 deletions(-)
> 
> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 15260cf2a29b0..de1ba8dbafd50 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -524,17 +524,13 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
>  {
>  	struct backing_dev_info *bdi = inode_to_bdi(isw->inodes[0]);
>  	struct bdi_writeback *old_wb = isw->inodes[0]->i_wb;
> +	struct inode **inodep = isw->inodes;
>  	unsigned long nr_switched = 0;
> -	struct inode **inodep;
>  
>  	/*
>  	 * If @inode switches cgwb membership while sync_inodes_sb() is
>  	 * being issued, sync_inodes_sb() might miss it.  Synchronize.
> -	 */
> -	down_read(&bdi->wb_switch_rwsem);
> -
> -	inodep = isw->inodes;
> -	/*
> +	 *
>  	 * By the time control reaches here, RCU grace period has passed
>  	 * since I_WB_SWITCH assertion and all wb stat update transactions
>  	 * between unlocked_inode_to_wb_begin/end() are guaranteed to be
> @@ -544,7 +540,9 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
>  	 * gives us exclusion against all wb related operations on @inode
>  	 * including IO list manipulations and stat updates.
>  	 */
> -relock:
> +again:
> +	down_read(&bdi->wb_switch_rwsem);
> +
>  	if (old_wb < new_wb) {
>  		spin_lock(&old_wb->list_lock);
>  		spin_lock_nested(&new_wb->list_lock, SINGLE_DEPTH_NESTING);
> @@ -558,19 +556,26 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
>  		if (inode_do_switch_wbs(*inodep, old_wb, new_wb))
>  			nr_switched++;
>  		inodep++;
> -		if (*inodep && need_resched()) {
> -			spin_unlock(&new_wb->list_lock);
> -			spin_unlock(&old_wb->list_lock);
> -			cond_resched();
> -			goto relock;
> -		}
> +		if (*inodep && need_resched())
> +			break;
>  	}
>  
>  	wb_io_lists_depopulated(old_wb);
> +	/*
> +	 * Release wb_switch_rwsem before enabling preemption so a pending
> +	 * reschedule on spin_unlock() does not preempt us with the read lock
> +	 * still held.
> +	 */
> +	preempt_disable();
>  	spin_unlock(&new_wb->list_lock);
>  	spin_unlock(&old_wb->list_lock);
> -
>  	up_read(&bdi->wb_switch_rwsem);
> +	preempt_enable();
> +
> +	if (*inodep) {
> +		cond_resched();
> +		goto again;
> +	}
>  
>  	if (nr_switched) {
>  		wb_wakeup(new_wb);
> -- 
> 2.39.5 (Apple Git-154)
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
