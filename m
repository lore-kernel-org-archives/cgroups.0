Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259834;
	b=wte+0kPZdaghTG8o1mfOskSKaWUxpZxZ66Ao2KNVpiEHYo+uYKwECdhxV9j/oweCVrdO
	 tvxzZ4tiHBQr6Cq4m6CJnd+OwVPYsBFXmR+IDRtOk5NH2kcb/Fp9WqGepZJl8GtJhBQW1
	 jj3cninAQQVrrZIZdA9Hgjm1ojrGh/ur1jFSBU3QwZdHXjPQd2wp/95HoRHmk6yLpuRiD
	 hiynz3VKartK9NqXNcb42LrUawcBT/qJjVTBBnRdQafVcnCVeuCUmSwOlWx7MLbmdB6Um
	 2BFGc9D1626kn7tsbdVqKTtEQRQ3Yh11duWK+eeMCD8n3KywVQeuXo4GP/ycFBFwr0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259834;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=k+1S3xVLC4W+0W1Z6ZqKMzS3jD0hWOBfxqVQEkVgXBWL+AbU6DKqX7rCg5dzUj+RaM4A
	 d5gqPVEdq+boo4aMbsY3kRSchRBbOL2fpXjUphz4GRDJ8WP8t3/0ukNxUrdBo1XZErS2M
	 hOk2fV5Wy7aL3oxSfItmuX8dKwH6uigmtddHV6vY3kldANuUwXuGXeVVifYg3XLYrkLcz
	 Rc3ErXV19inHvgouSCcJhWwGVmSIPTB103XekYEMiaDA+/h417H4W9L3XEvzyQb5BwbAR
	 ZedNqPDL4yETxgQ8CBWOJ56Yg1OZRlzdlTCAlAhyVhSMHW3mGhObxbuuCOszm3FAH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uIVAcD1G;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=51UasQhx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="y47ZI2/k";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nc+RFAzz;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F13C606A327;
	Mon, 14 Dec 2026 14:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F13C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uIVAcD1G;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=51UasQhx;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=y47ZI2/k;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nc+RFAzz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 24D3E1FCBB;
	Mon, 14 Dec 2026 14:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797259831; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=uIVAcD1GB3WE+cySXhdxemizuBluP3vnEtwS8Xl/qsLIwyaYQRuB2efNPHmpYbwHwurg4O
	G94ZYWJnV0qldrgpus8ekwp9+ae7Sm/yzWJ+Ge5Wt7IUreKXgQfMS0ds5ZJFbnZdDAi6XL
	xXbHL0hT/RM+pLsDhpIQP5aFBB5z7Go=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797259831;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=51UasQhxVPLiavUVN8k+Qim5CKHiU5FSaX0Ge3/CmPFBth1IH5pneQdiUTNiFrH7ZjOX5A
	usqg4h7lFo89rwDQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="y47ZI2/k";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=nc+RFAzz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797259830; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=y47ZI2/k8P5Wxp83+M+LqZ3PAnkqdywJ3QEX23ocAjJobt8tZngJnMlz7Velr5mZ5x2Smp
	2z3o23NAYMEnQL5qrbLEZIFZBLQv7xeAL4ReSdOlCbFq4i98Wfnl7r8F361BBzja+S/OYm
	7caFEYtfLoYX41kuZgQUd2BZ/BTxwVw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797259830;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eT26CDTphjtiVbpBqsgUhNR6F12P7xrQDpJo+5IHJNI=;
	b=nc+RFAzzzssQFhfpFx9Kq/gnI747ShqhgYGY0EuG8LqNtV5LMBbRQn52IRKyvpKXqm0TiU
	QzVd9nUU7cOYlBBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EA13413353;
	Mon, 14 Dec 2026 14:50:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gelXMTUCIGsYUQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 14 Dec 2026 14:50:29 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7E3FA11E718; Mon, 14 Dec 2026 15:50:29 +0100 (CET)
Date: Mon, 14 Dec 2026 15:50:29 +0100
From: Jan Kara <jack@suse.cz>
To: Ding Feng <dingf3ng@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, 
	"Eric W . Biederman" <ebiederm@xmission.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, Kees Cook <kees@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Matt Bobrowski <matt@bobrowski.net>, Andrew Morton <akpm@linux-foundation.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
	netdev@vger.kernel.org
Subject: Re: [PATCH] ucount: tell a failed allocation from a reached limit
Message-ID: <4k2sppvspqic6qsgvj6iz5vtccjy4mdkcj7i5h5zmdtoj3pccz@uigxok3rptl7>
References: <20261213141540.86693-1-dingf3ng@gmail.com>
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
In-Reply-To: <20261213141540.86693-1-dingf3ng@gmail.com>
X-Rspamd-Queue-Id: 24D3E1FCBB
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_TO(0.00)[gmail.com];
	RCPT_COUNT_TWELVE(0.00)[29];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	R_RATELIMIT(0.00)[to_ip_from(RLtfwqtwqh1i9dpjkjmfpuncx3)];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,xmission.com,zeniv.linux.org.uk,suse.cz,gmail.com,bobrowski.net,linux-foundation.org,colorfullife.com,stgolabs.net,cmpxchg.org,suse.com,virtuozzo.com,linutronix.de,davemloft.net,redhat.com,google.com,vger.kernel.org,kvack.org];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Spam-Level: 
X-Spam-Score: -13.01

On Sun 13-12-26 22:15:40, Ding Feng wrote:
> inc_ucount() returns NULL both when the ucounts cannot be allocated and
> when a limit is reached. Its callers take NULL for the limit. So when
> memory is short, unshare(), clone() and open_tree(OPEN_TREE_CLONE) can
> fail with ENOSPC, and inotify_init() and fanotify_init() with EMFILE,
> although no limit is reached. The man pages give ENOMEM for a lack of
> memory.
> 
> Return ERR_PTR(-ENOMEM) or ERR_PTR(-ENOSPC) instead, and pass the error
> on. inotify_init() and fanotify_init() still turn a reached limit into
> EMFILE. They also store the ucounts in the group only once it is valid,
> because freeing the group drops whatever is stored there.
> 
> Found with the help of our verification tool and the AI coding assistant
> Claude. Claude was also used to write the patch, the tests and this text.
> 
> Fixes: f6b2db1a3e8d ("userns: Make the count of user namespaces per user")
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Tested on v7.4-rc6 in QEMU, by failing each allocation of a call in turn:
> open_tree(OPEN_TREE_CLONE), unshare() of the eight namespace types,
> inotify_init1() and fanotify_init(). For unshare(CLONE_NEWNET) these were
> the first 399 allocations. Without the patch, one allocation of every call
> gives ENOSPC, or EMFILE for inotify_init1(). With it, that allocation
> gives ENOMEM. A limit of 0 still gives ENOSPC or EMFILE.
> 
> fanotify_init() was tested for this only with the patch.
> 
> With a limit of 1, inotify_init1(), fanotify_init(), inotify_add_watch(),
> fanotify_mark() and a binfmt_misc registration with the F flag behave the
> same with and without the patch: the first call passes, the second hits
> the limit, and once the first is undone the next one passes again.
> 
> The calls fail either way, only with a misleading error, so I did not add
> a stable tag. I can send the tests.
> 
>  fs/binfmt_misc.c                   |  4 ++--
>  fs/namespace.c                     |  4 ++--
>  fs/notify/fanotify/fanotify_user.c | 18 +++++++++++-------
>  fs/notify/inotify/inotify_user.c   | 19 +++++++++++--------
>  ipc/namespace.c                    |  4 ++--
>  kernel/cgroup/namespace.c          |  4 ++--
>  kernel/pid_namespace.c             |  4 +++-
>  kernel/time/namespace.c            |  5 +++--
>  kernel/ucount.c                    | 10 +++++++++-
>  kernel/user_namespace.c            |  4 +++-
>  kernel/utsname.c                   |  5 +++--
>  net/core/net_namespace.c           |  4 ++--
>  12 files changed, 53 insertions(+), 32 deletions(-)
> 
> diff --git a/fs/binfmt_misc.c b/fs/binfmt_misc.c
> index d945b4f..aa8afd2 100644
> --- a/fs/binfmt_misc.c
> +++ b/fs/binfmt_misc.c
> @@ -334,8 +334,8 @@ static int entry_attach_interpreter(struct binfmt_misc_entry *e,
>  	/* The binding keeps a file open, so charge it to whoever binds it. */
>  	ucounts = inc_ucount(current_user_ns(), current_euid(),
>  			     UCOUNT_BINFMT_MISC_INTERPRETERS);
> -	if (!ucounts)
> -		return -ENOSPC;
> +	if (IS_ERR(ucounts))
> +		return PTR_ERR(ucounts);
>  
>  	/* One allocation, both strings in it, like the entry's own buffer. */
>  	interp = kmalloc_flex(*interp, name, nlen + plen + 2,
> diff --git a/fs/namespace.c b/fs/namespace.c
> index 229b9be..6c99ec0 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -4412,8 +4412,8 @@ static struct mnt_namespace *alloc_mnt_ns(struct user_namespace *user_ns,
>  		ns_flags |= NS_COMMON_KERNEL;
>  
>  	ucounts = inc_mnt_namespaces(user_ns);
> -	if (!ucounts)
> -		return ERR_PTR(-ENOSPC);
> +	if (IS_ERR(ucounts))
> +		return ERR_CAST(ucounts);
>  
>  	new_ns = kzalloc_obj(struct mnt_namespace, GFP_KERNEL_ACCOUNT);
>  	if (!new_ns) {
> diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
> index 63c9759..5a1a870 100644
> --- a/fs/notify/fanotify/fanotify_user.c
> +++ b/fs/notify/fanotify/fanotify_user.c
> @@ -1414,9 +1414,12 @@ static struct fsnotify_mark *fanotify_add_new_mark(struct fsnotify_group *group,
>  	 * in the limited groups account.
>  	 */
>  	BUILD_BUG_ON(!(FANOTIFY_ADMIN_INIT_FLAGS & FAN_UNLIMITED_MARKS));
> -	if (!FAN_GROUP_FLAG(group, FAN_UNLIMITED_MARKS) &&
> -	    !inc_ucount(ucounts->ns, ucounts->uid, UCOUNT_FANOTIFY_MARKS))
> -		return ERR_PTR(-ENOSPC);
> +	if (!FAN_GROUP_FLAG(group, FAN_UNLIMITED_MARKS)) {
> +		ucounts = inc_ucount(ucounts->ns, ucounts->uid,
> +				     UCOUNT_FANOTIFY_MARKS);
> +		if (IS_ERR(ucounts))
> +			return ERR_CAST(ucounts);
> +	}
>  
>  	fan_mark = kmem_cache_alloc(fanotify_mark_cache, GFP_KERNEL);
>  	if (!fan_mark) {
> @@ -1589,6 +1592,7 @@ DEFINE_CLASS(fsnotify_group,
>  SYSCALL_DEFINE2(fanotify_init, unsigned int, flags, unsigned int, event_f_flags)
>  {
>  	struct user_namespace *user_ns = current_user_ns();
> +	struct ucounts *ucounts;
>  	int f_flags, fd;
>  	unsigned int fid_mode = flags & FANOTIFY_FID_BITS;
>  	unsigned int class = flags & FANOTIFY_CLASS_BITS;
> @@ -1676,11 +1680,11 @@ SYSCALL_DEFINE2(fanotify_init, unsigned int, flags, unsigned int, event_f_flags)
>  		return PTR_ERR(group);
>  
>  	/* Enforce groups limits per user in all containing user ns */
> -	group->fanotify_data.ucounts = inc_ucount(user_ns, current_euid(),
> -						  UCOUNT_FANOTIFY_GROUPS);
> -	if (!group->fanotify_data.ucounts)
> -		return -EMFILE;
> +	ucounts = inc_ucount(user_ns, current_euid(), UCOUNT_FANOTIFY_GROUPS);
> +	if (IS_ERR(ucounts))
> +		return PTR_ERR(ucounts) == -ENOSPC ? -EMFILE : PTR_ERR(ucounts);
>  
> +	group->fanotify_data.ucounts = ucounts;
>  	group->fanotify_data.flags = flags | internal_flags;
>  	group->memcg = get_mem_cgroup_from_mm(current->mm);
>  	group->user_ns = get_user_ns(user_ns);
> diff --git a/fs/notify/inotify/inotify_user.c b/fs/notify/inotify/inotify_user.c
> index 5f19c24..3fed786 100644
> --- a/fs/notify/inotify/inotify_user.c
> +++ b/fs/notify/inotify/inotify_user.c
> @@ -579,6 +579,7 @@ static int inotify_new_watch(struct fsnotify_group *group,
>  			     u32 arg)
>  {
>  	struct inotify_inode_mark *tmp_i_mark;
> +	struct ucounts *ucounts;
>  	int ret;
>  	struct idr *idr = &group->inotify_data.idr;
>  	spinlock_t *idr_lock = &group->inotify_data.idr_lock;
> @@ -597,9 +598,10 @@ static int inotify_new_watch(struct fsnotify_group *group,
>  		goto out_err;
>  
>  	/* increment the number of watches the user has */
> -	if (!inc_inotify_watches(group->inotify_data.ucounts)) {
> +	ucounts = inc_inotify_watches(group->inotify_data.ucounts);
> +	if (IS_ERR(ucounts)) {
>  		inotify_remove_from_idr(group, tmp_i_mark);
> -		ret = -ENOSPC;
> +		ret = PTR_ERR(ucounts);
>  		goto out_err;
>  	}
>  
> @@ -642,6 +644,7 @@ static struct fsnotify_group *inotify_new_group(unsigned int max_events)
>  {
>  	struct fsnotify_group *group;
>  	struct inotify_event_info *oevent;
> +	struct ucounts *ucounts;
>  
>  	group = fsnotify_alloc_group(&inotify_fsnotify_ops,
>  				     FSNOTIFY_GROUP_USER);
> @@ -665,14 +668,14 @@ static struct fsnotify_group *inotify_new_group(unsigned int max_events)
>  
>  	spin_lock_init(&group->inotify_data.idr_lock);
>  	idr_init(&group->inotify_data.idr);
> -	group->inotify_data.ucounts = inc_ucount(current_user_ns(),
> -						 current_euid(),
> -						 UCOUNT_INOTIFY_INSTANCES);
> -
> -	if (!group->inotify_data.ucounts) {
> +	ucounts = inc_ucount(current_user_ns(), current_euid(),
> +			     UCOUNT_INOTIFY_INSTANCES);
> +	if (IS_ERR(ucounts)) {
>  		fsnotify_destroy_group(group);
> -		return ERR_PTR(-EMFILE);
> +		return PTR_ERR(ucounts) == -ENOSPC ? ERR_PTR(-EMFILE) :
> +						     ERR_CAST(ucounts);
>  	}
> +	group->inotify_data.ucounts = ucounts;
>  
>  	return group;
>  }
> diff --git a/ipc/namespace.c b/ipc/namespace.c
> index 69a7c94..90b8576 100644
> --- a/ipc/namespace.c
> +++ b/ipc/namespace.c
> @@ -43,10 +43,9 @@ static struct ipc_namespace *create_ipc_ns(struct user_namespace *user_ns,
>  	struct ucounts *ucounts;
>  	int err;
>  
> -	err = -ENOSPC;
>   again:
>  	ucounts = inc_ipc_namespaces(user_ns);
> -	if (!ucounts) {
> +	if (IS_ERR(ucounts)) {
>  		/*
>  		 * IPC namespaces are freed asynchronously, by free_ipc_work.
>  		 * If frees were pending, flush_work will wait, and
> @@ -54,6 +53,7 @@ static struct ipc_namespace *create_ipc_ns(struct user_namespace *user_ns,
>  		 */
>  		if (flush_work(&free_ipc_work))
>  			goto again;
> +		err = PTR_ERR(ucounts);
>  		goto fail;
>  	}
>  
> diff --git a/kernel/cgroup/namespace.c b/kernel/cgroup/namespace.c
> index 7666033..b78bf7b 100644
> --- a/kernel/cgroup/namespace.c
> +++ b/kernel/cgroup/namespace.c
> @@ -63,8 +63,8 @@ struct cgroup_namespace *copy_cgroup_ns(u64 flags,
>  		return ERR_PTR(-EPERM);
>  
>  	ucounts = inc_cgroup_namespaces(user_ns);
> -	if (!ucounts)
> -		return ERR_PTR(-ENOSPC);
> +	if (IS_ERR(ucounts))
> +		return ERR_CAST(ucounts);
>  
>  	/* It is not safe to take cgroup_mutex here */
>  	spin_lock_irq(&css_set_lock);
> diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
> index 127a5fd..f2f16ab 100644
> --- a/kernel/pid_namespace.c
> +++ b/kernel/pid_namespace.c
> @@ -89,8 +89,10 @@ static struct pid_namespace *create_pid_namespace(struct user_namespace *user_ns
>  	if (level > MAX_PID_NS_LEVEL)
>  		goto out;
>  	ucounts = inc_pid_namespaces(user_ns);
> -	if (!ucounts)
> +	if (IS_ERR(ucounts)) {
> +		err = PTR_ERR(ucounts);
>  		goto out;
> +	}
>  
>  	err = -ENOMEM;
>  	ns = kmem_cache_zalloc(pid_ns_cachep, GFP_KERNEL);
> diff --git a/kernel/time/namespace.c b/kernel/time/namespace.c
> index 635f7e5..f452cc4 100644
> --- a/kernel/time/namespace.c
> +++ b/kernel/time/namespace.c
> @@ -85,10 +85,11 @@ static struct time_namespace *clone_time_ns(struct user_namespace *user_ns,
>  	struct ucounts *ucounts;
>  	int err;
>  
> -	err = -ENOSPC;
>  	ucounts = inc_time_namespaces(user_ns);
> -	if (!ucounts)
> +	if (IS_ERR(ucounts)) {
> +		err = PTR_ERR(ucounts);
>  		goto fail;
> +	}
>  
>  	err = -ENOMEM;
>  	ns = kzalloc_obj(*ns, GFP_KERNEL_ACCOUNT);
> diff --git a/kernel/ucount.c b/kernel/ucount.c
> index 94b7050..52e8fb4 100644
> --- a/kernel/ucount.c
> +++ b/kernel/ucount.c
> @@ -215,12 +215,20 @@ static inline bool atomic_long_inc_below(atomic_long_t *v, long u)
>  	return true;
>  }
>  
> +/*
> + * Return: the charged ucounts, ERR_PTR(-ENOMEM) if it cannot be allocated, or
> + * ERR_PTR(-ENOSPC) if a limit of @ns or of one of its ancestors is reached.
> + */
>  struct ucounts *inc_ucount(struct user_namespace *ns, kuid_t uid,
>  			   enum ucount_type type)
>  {
>  	struct ucounts *ucounts, *iter, *bad;
>  	struct user_namespace *tns;
> +
>  	ucounts = alloc_ucounts(ns, uid);
> +	if (!ucounts)
> +		return ERR_PTR(-ENOMEM);
> +
>  	for (iter = ucounts; iter; iter = tns->ucounts) {
>  		long max;
>  		tns = iter->ns;
> @@ -235,7 +243,7 @@ fail:
>  		atomic_long_dec(&iter->ucount[type]);
>  
>  	put_ucounts(ucounts);
> -	return NULL;
> +	return ERR_PTR(-ENOSPC);
>  }
>  EXPORT_SYMBOL_FOR_MODULES(inc_ucount, "binfmt_misc");
>  
> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index 5b04619..247e201 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c
> @@ -97,8 +97,10 @@ int create_user_ns(struct cred *new)
>  		goto fail;
>  
>  	ucounts = inc_user_namespaces(parent_ns, owner);
> -	if (!ucounts)
> +	if (IS_ERR(ucounts)) {
> +		ret = PTR_ERR(ucounts);
>  		goto fail;
> +	}
>  
>  	/*
>  	 * Verify that we can not violate the policy of which files
> diff --git a/kernel/utsname.c b/kernel/utsname.c
> index 1ebf87e..486e124 100644
> --- a/kernel/utsname.c
> +++ b/kernel/utsname.c
> @@ -40,10 +40,11 @@ static struct uts_namespace *clone_uts_ns(struct user_namespace *user_ns,
>  	struct ucounts *ucounts;
>  	int err;
>  
> -	err = -ENOSPC;
>  	ucounts = inc_uts_namespaces(user_ns);
> -	if (!ucounts)
> +	if (IS_ERR(ucounts)) {
> +		err = PTR_ERR(ucounts);
>  		goto fail;
> +	}
>  
>  	err = -ENOMEM;
>  	ns = kmem_cache_zalloc(uts_ns_cache, GFP_KERNEL);
> diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
> index 217021e..1fe3980 100644
> --- a/net/core/net_namespace.c
> +++ b/net/core/net_namespace.c
> @@ -565,8 +565,8 @@ struct net *copy_net_ns(u64 flags,
>  		return get_net(old_net);
>  
>  	ucounts = inc_net_namespaces(user_ns);
> -	if (!ucounts)
> -		return ERR_PTR(-ENOSPC);
> +	if (IS_ERR(ucounts))
> +		return ERR_CAST(ucounts);
>  
>  	net = net_alloc();
>  	if (!net) {
> -- 
> 2.56.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
