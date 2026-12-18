Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582837;
	b=q5VaQMBVfWZ99NACPOdPocamMljNUk49CeN74pTvTAJQAY4ykVhwSwHXSFc/h1Uhfvng
	 /4JuclIO8O5Q4fusIR8E8p7wjenjckKHQ9ZDlQqUEPwCcQcQsfTu41Lz+is8ulkyFMdbH
	 2dn+DKm+hdpEcFqNZ4zoe1tgb3eYy4hdJzGWSSFHn6yk32WokWCIdSKyd3eUCXb6koNrJ
	 QynRyXaNgGeOS7A2kgvFK6giMpYZ7XujoPUjw8EkDxLl289hadnFt+b6Gdzh684AF9WbY
	 MKzVSKOEDcRh4VsmAhvF7Eamwpj+bNItkW3Jd6wDz81qfl20W+LK7Ob8jysGegt3+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582837;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mzByG5F1nAAsUmsxOcNyRBYkJpZQPUIOKU6iszL+lvg=;
	b=Wk221AK8BJ/0XUoHlBDah/E5dviMFsvojlbNjcXavzfve+3nWjk5JnS7hSWUJOaZomLJ
	 h0FThtwp8iu3SQgWcJh9Y3CAOoC3Kh8kHE1c4ckeDL+2V2mrcqg9etspb2JYXDu+jjCaA
	 GMTdcSe53JScu14aOucInFXHBsOrED0r/asRx96nORbQVNbZahUR0pbGw8WhQ9vXv0QnR
	 kU5eJ8wp1SH7/V8iWpO57U+f4ePkrejSeiurOFOihK2XfdmorP0e9RmDYd/P9Ql0yrfXx
	 GNq8axFr/XtnlEtr4V4ozYlUSIO2EOYyhErC9sr3X6kqDkCL6J9iWWXLL5cvBci+IsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N6QHkDNR;
	arc=none smtp.remote-ip=91.218.175.134
Received: from mta0.migadu.com (out-134.mta0.migadu.com [91.218.175.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90BA606A334
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 08:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90BA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N6QHkDNR
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NhUfVbR51swnttzmq4uBEeOfpuo1jyUihia98FmWzIo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797582833; v=1; x=1798187633;
 b=N6QHkDNRDIUDvcJkoBNlr9dylTVo/3T8eAndIL/3D81zvBlqRRb8djsp79Ga9LrG3tj1OxfU
 jPx+tSjs3IJd7jJ9zT9fHyltc+nDzMk2mbtrSUBTNMGmauREZ6ivkf18YKj7TuQEOfya6022+Du
 30dcRac54RxbvxTFWsp2LJPQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a76f3d825728ad3d;
	Fri, 18 Dec 2026 08:33:53 +0000
X-Mizu-Trace-ID: a76f3d825728ad3d
X-Migadu-Flow: FLOW_OUT
Message-ID: <33b0492b-e53e-4ed5-a586-dc3ec525b1de@linux.dev>
Date: Fri, 18 Dec 2026 16:33:47 +0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/13] cgroup: Add css_proc_iter and list cgroup.procs
 through it
To: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Michal Hocko <mhocko@suse.com>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-9-tj@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261215205342.1042564-9-tj@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/2026 4:53 AM, Tejun Heo wrote:
> cgroup.procs is produced by walking tasks and picking the leaders, so it
> lists a process where its leader is. When a process is migrated while its
> leader is exiting, the leader stays in the old cgroup, and cgroup.procs
> lists the process there and not where its threads are.
> 
> Add css_proc_iter, which walks the processes that belong to a css, and
> switch cgroup.procs to it. The iterator yields the signal_struct of each
> process, pinned until the next step. A process is now listed in the cgroup
> its css_set is in, which is where its threads were migrated to.
> 
> A walk shows live processes by default, as before. CSS_PROC_ITER_WITH_DEAD
> also shows a process all of whose tasks are exiting, for as long as any of
> them is on a css_set task list.
> 
> css_proc_iter is built on css_set_iter like css_task_iter is. A process's
> entry can move or go away between two steps of a walk, and
> css_set_skip_iters() moves the iterators which are about to visit it to the
> next entry first. It is called from cgroup_signal_free(), which is inline in
> cgroup.h, so make it available there. A process which stays in the css
> throughout a walk is visited at least once.
> 
> There is one exception, which walks of tasks already have. A walk of a
> thread root can miss a process if one of its tasks is moved on a cgroup1
> hierarchy meanwhile, as the process can then move to a css_set which the
> walk has passed. See find_existing_css_set().
> 
> cgroup_file_ctx gets ->procs.proc_iter for cgroup.procs. The task iterator
> next to it is only used by cgroup.threads now and becomes ->procs.task_iter.
> cgroup_threads_start() is the only caller of __cgroup_threads_start() left
> and absorbs it.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Cc: Michal Hocko <mhocko@suse.com>

Walking the processes directly makes the logic much clearer than
picking the leaders out of a task walk. I don't see any functional
issue in this patch.

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

> ---
>   include/linux/cgroup.h          |  19 +++
>   kernel/cgroup/cgroup-internal.h |   3 +-
>   kernel/cgroup/cgroup.c          | 223 +++++++++++++++++++++++++++-----
>   3 files changed, 213 insertions(+), 32 deletions(-)
> 
> diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
> index 098f63ebe547..4592d78c21de 100644
> --- a/include/linux/cgroup.h
> +++ b/include/linux/cgroup.h
> @@ -95,6 +95,18 @@ struct css_task_iter {
>   	struct task_struct		*cur_task;
>   };
>   
> +enum css_proc_iter_flags {
> +	CSS_PROC_ITER_WITH_DEAD = (1U << 0), /* include processes with no live task */
> +};
> +
> +/* a css_proc_iter should be treated as an opaque object */
> +struct css_proc_iter {
> +	struct css_set_iter		csi;
> +	unsigned int			flags;
> +
> +	struct signal_struct		*cur_sig;
> +};
> +
>   enum cgroup_lifetime_events {
>   	CGROUP_LIFETIME_ONLINE,
>   	CGROUP_LIFETIME_OFFLINE,
> @@ -202,6 +214,7 @@ void cgroup_task_release(struct task_struct *p);
>   void cgroup_task_free(struct task_struct *p);
>   
>   void put_css_set_locked(struct css_set *cset);
> +void css_set_skip_iters(struct css_set *cset, struct list_head *node);
>   
>   int cgroup_init_early(void);
>   int cgroup_init(void);
> @@ -230,6 +243,11 @@ void css_task_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
>   struct task_struct *css_task_iter_next(struct css_task_iter *it);
>   void css_task_iter_end(struct css_task_iter *it);
>   
> +void css_proc_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
> +			 struct css_proc_iter *it);
> +struct signal_struct *css_proc_iter_next(struct css_proc_iter *it);
> +void css_proc_iter_end(struct css_proc_iter *it);
> +
>   /**
>    * css_for_each_child - iterate through children of a css
>    * @pos: the css * to use as the loop cursor
> @@ -677,6 +695,7 @@ static inline void cgroup_signal_free(struct signal_struct *sig)
>   	WARN_ON_ONCE(sig->cset_nr_tasks);
>   
>   	guard(spinlock_irqsave)(&css_set_lock);
> +	css_set_skip_iters(signal_css_set(sig), &sig->cset_node);
>   	list_del(&sig->cset_node);
>   	put_css_set_locked(signal_css_set(sig));
>   }

cgroup_signal_free() being inline makes put_css_set_locked() and
css_set_skip_iters() part of include/linux/cgroup.h. Its only caller is
free_signal_struct(), which is not a hot path. Would it be better to
move it to cgroup.c, so that both can stay internal to cgroup?

> diff --git a/kernel/cgroup/cgroup-internal.h b/kernel/cgroup/cgroup-internal.h
> index 1b86bba4e18a..c4d230482d84 100644
> --- a/kernel/cgroup/cgroup-internal.h
> +++ b/kernel/cgroup/cgroup-internal.h
> @@ -75,7 +75,8 @@ struct cgroup_file_ctx {
>   
>   	struct {
>   		bool			started;
> -		struct css_task_iter	iter;
> +		struct css_task_iter	task_iter;	/* cgroup.threads */
> +		struct css_proc_iter	proc_iter;	/* cgroup.procs */
>   	} procs;
>   

cgroup.procs only uses proc_iter and cgroup.threads only uses
task_iter, and each open file has its own cgroup_file_ctx. Can they
be put in a union?

struct {
	bool                    started;
	union {
		struct css_task_iter    task_iter;      /* cgroup.threads */
		struct css_proc_iter    proc_iter;      /* cgroup.procs */
		};
	} procs;

>   	struct {
> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index a6816c01550c..5e9bbde6c093 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -864,7 +864,7 @@ static void css_set_update_populated(struct css_set *cset, bool populated)
>    * The entry at @node is leaving a list of @cset. Advance the iterators which
>    * are pointing to it so that they can resume at the next position.
>    */
> -static void css_set_skip_iters(struct css_set *cset, struct list_head *node)
> +void css_set_skip_iters(struct css_set *cset, struct list_head *node)
>   {
>   	struct css_set_iter *csi;
>   
> @@ -979,6 +979,7 @@ static void css_set_move_proc(struct signal_struct *sig, struct css_set *to_cset
>   	if (from_cset == to_cset)
>   		return;
>   
> +	css_set_skip_iters(from_cset, &sig->cset_node);
>   	get_css_set(to_cset);
>   	rcu_assign_pointer(sig->css_set, to_cset);
>   	list_move_tail(&sig->cset_node, &to_cset->procs);
> @@ -5635,15 +5636,132 @@ void css_task_iter_end(struct css_task_iter *it)
>   		put_task_struct(it->cur_task);
>   }
>   
> -static void cgroup_threads_release(struct kernfs_open_file *of)
> +/**
> + * css_proc_iter_advance - Advance a process iterator by one process
> + * @it: the iterator to advance
> + *
> + * Return the next process which @it should visit and move @it past it, or %NULL
> + * if the walk is over. See css_task_iter_advance() for how ->csi.pos is used.
> + */
> +static struct signal_struct *css_proc_iter_advance(struct css_proc_iter *it)
> +{
> +	struct signal_struct *sig;
> +
> +	lockdep_assert_held(&css_set_lock);
> +repeat:
> +	if (!it->csi.pos)
> +		return NULL;
> +
> +	/* walk ->procs of the css_set, then move on to the next css_set */
> +	if (it->csi.pos == &it->csi.cur_cset->procs) {
> +		css_set_iter_next(&it->csi);
> +		goto repeat;
> +	}
> +
> +	sig = list_entry(it->csi.pos, struct signal_struct, cset_node);
> +	it->csi.pos = it->csi.pos->next;
> +
> +	/*
> +	 * Hide processes with no live task by default. CSS_PROC_ITER_WITH_DEAD
> +	 * shows them for as long as any of their tasks is on a css_set task
> +	 * list.
> +	 */
> +	if (it->flags & CSS_PROC_ITER_WITH_DEAD) {
> +		if (!sig->cset_nr_tasks)
> +			goto repeat;
> +	} else if (!atomic_read(&sig->live)) {
> +		goto repeat;
> +	}
> +
> +	return sig;
> +}
> +
> +/**
> + * css_proc_iter_start - Initiate process iteration
> + * @css: the css to walk processes of
> + * @flags: CSS_PROC_ITER_* flags
> + * @it: the process iterator to use
> + *
> + * Initiate iteration through the processes which belong to @css, see
> + * signal_css_set(). A process which stays in @css throughout the iteration is
> + * visited at least once. One which is migrated may be visited more than once or
> + * not at all.
> + *
> + * As with tasks, a process in a thread root can be missed if one of its tasks
> + * is moved on a cgroup1 hierarchy during the iteration. See
> + * find_existing_css_set().
> + *
> + * The caller can call css_proc_iter_next() to walk through the processes until
> + * the function returns NULL. On completion of iteration, css_proc_iter_end()
> + * must be called.
> + */
> +void css_proc_iter_start(struct cgroup_subsys_state *css, unsigned int flags,
> +			 struct css_proc_iter *it)
> +{
> +	memset(it, 0, sizeof(*it));
> +
> +	guard(spinlock_irqsave)(&css_set_lock);
> +
> +	it->flags = flags;
> +	/* processes are on domain css_sets, there's nothing on threaded ones */
> +	css_set_iter_start(&it->csi, css, false, offsetof(struct css_set, procs));
> +	css_set_iter_next(&it->csi);
> +}
> +
> +/**
> + * css_proc_iter_next - Return the next process for the iterator
> + * @it: the process iterator being iterated
> + *
> + * Return the signal_struct of the next process, or %NULL when the iteration
> + * reaches the end. The signal_struct stays pinned until the next call or
> + * css_proc_iter_end().
> + */
> +struct signal_struct *css_proc_iter_next(struct css_proc_iter *it)
> +{
> +	struct signal_struct *sig;
> +
> +	if (it->cur_sig) {
> +		put_signal_struct(it->cur_sig);
> +		it->cur_sig = NULL;
> +	}
> +
> +	guard(spinlock_irqsave)(&css_set_lock);
> +
> +	/*
> +	 * @sig passed the filters, so one of its tasks is on a css_set task
> +	 * list and can't be freed while css_set_lock is held. The task holds a
> +	 * reference on @sig.
> +	 */
> +	sig = css_proc_iter_advance(it);
> +	if (sig)
> +		it->cur_sig = get_signal_struct(sig);
> +
> +	return it->cur_sig;
> +}
> +
> +/**
> + * css_proc_iter_end - Finish process iteration
> + * @it: the process iterator to finish
> + *
> + * Finish process iteration started by css_proc_iter_start().
> + */
> +void css_proc_iter_end(struct css_proc_iter *it)
> +{
> +	css_set_iter_end(&it->csi);
> +
> +	if (it->cur_sig)
> +		put_signal_struct(it->cur_sig);
> +}
> +
> +static void cgroup_procs_release(struct kernfs_open_file *of)
>   {
>   	struct cgroup_file_ctx *ctx = of->priv;
>   
>   	if (ctx->procs.started)
> -		css_task_iter_end(&ctx->procs.iter);
> +		css_proc_iter_end(&ctx->procs.proc_iter);
>   }
>   
> -static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
> +static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
>   {
>   	struct kernfs_open_file *of = s->private;
>   	struct cgroup_file_ctx *ctx = of->priv;
> @@ -5651,48 +5769,96 @@ static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
>   	if (pos)
>   		(*pos)++;
>   
> -	return css_task_iter_next(&ctx->procs.iter);
> +	return css_proc_iter_next(&ctx->procs.proc_iter);
>   }
>   
> -static void *__cgroup_threads_start(struct seq_file *s, loff_t *pos, unsigned int iter_flags)
> +static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
>   {
>   	struct kernfs_open_file *of = s->private;
>   	struct cgroup *cgrp = seq_css(s)->cgroup;
>   	struct cgroup_file_ctx *ctx = of->priv;
> -	struct css_task_iter *it = &ctx->procs.iter;
> +	struct css_proc_iter *it = &ctx->procs.proc_iter;
>   
>   	/*
> -	 * When a seq_file is seeked, it's always traversed sequentially
> -	 * from position 0, so we can simply keep iterating on !0 *pos.
> +	 * All processes of a threaded subtree belong to the domain cgroup of
> +	 * the subtree. Only threads can be distributed across the subtree.
> +	 * Reject reads on cgroup.procs in the subtree proper. They're always
> +	 * empty anyway.
>   	 */
> +	if (cgroup_is_threaded(cgrp))
> +		return ERR_PTR(-EOPNOTSUPP);
> +
> +	/* see cgroup_threads_start() for the handling of *pos */
>   	if (!ctx->procs.started) {
>   		if (WARN_ON_ONCE((*pos)))
>   			return ERR_PTR(-EINVAL);
> -		css_task_iter_start(&cgrp->self, iter_flags, it);
> +		css_proc_iter_start(&cgrp->self, 0, it);
>   		ctx->procs.started = true;
>   	} else if (!(*pos)) {
> -		css_task_iter_end(it);
> -		css_task_iter_start(&cgrp->self, iter_flags, it);
> -	} else
> -		return it->cur_task;
> +		css_proc_iter_end(it);
> +		css_proc_iter_start(&cgrp->self, 0, it);
> +	} else {
> +		return it->cur_sig;
> +	}
>   
> -	return cgroup_threads_next(s, NULL, NULL);
> +	return cgroup_procs_next(s, NULL, NULL);
>   }
>   
> -static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
> +static int cgroup_procs_show(struct seq_file *s, void *v)
> +{
> +	struct signal_struct *sig = v;
> +	struct pid *tgid;
> +
> +	/* the tgid is detached when the process is reaped, skip it then */
> +	guard(rcu)();
> +	tgid = sig->pids[PIDTYPE_TGID];
> +	if (tgid)
> +		seq_printf(s, "%d\n", pid_vnr(tgid));
> +	return 0;
> +}
> +
> +static void cgroup_threads_release(struct kernfs_open_file *of)
> +{
> +	struct cgroup_file_ctx *ctx = of->priv;
> +
> +	if (ctx->procs.started)
> +		css_task_iter_end(&ctx->procs.task_iter);
> +}
> +
> +static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
>   {
> +	struct kernfs_open_file *of = s->private;
> +	struct cgroup_file_ctx *ctx = of->priv;
> +
> +	if (pos)
> +		(*pos)++;
> +
> +	return css_task_iter_next(&ctx->procs.task_iter);
> +}
> +
> +static void *cgroup_threads_start(struct seq_file *s, loff_t *pos)
> +{
> +	struct kernfs_open_file *of = s->private;
>   	struct cgroup *cgrp = seq_css(s)->cgroup;
> +	struct cgroup_file_ctx *ctx = of->priv;
> +	struct css_task_iter *it = &ctx->procs.task_iter;
>   
>   	/*
> -	 * All processes of a threaded subtree belong to the domain cgroup
> -	 * of the subtree.  Only threads can be distributed across the
> -	 * subtree.  Reject reads on cgroup.procs in the subtree proper.
> -	 * They're always empty anyway.
> +	 * When a seq_file is seeked, it's always traversed sequentially from
> +	 * position 0, so we can simply keep iterating on !0 *pos.
>   	 */
> -	if (cgroup_is_threaded(cgrp))
> -		return ERR_PTR(-EOPNOTSUPP);
> +	if (!ctx->procs.started) {
> +		if (WARN_ON_ONCE((*pos)))
> +			return ERR_PTR(-EINVAL);
> +		css_task_iter_start(&cgrp->self, 0, it);
> +		ctx->procs.started = true;
> +	} else if (!(*pos)) {
> +		css_task_iter_end(it);
> +		css_task_iter_start(&cgrp->self, 0, it);
> +	} else
> +		return it->cur_task;
>   
> -	return __cgroup_threads_start(s, pos, CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED);
> +	return cgroup_threads_next(s, NULL, NULL);
>   }
>   
>   static int cgroup_threads_show(struct seq_file *s, void *v)
> @@ -5820,11 +5986,6 @@ static ssize_t cgroup_procs_write(struct kernfs_open_file *of,
>   	return __cgroup_procs_write(of, buf, true) ?: nbytes;
>   }
>   
> -static void *cgroup_threads_start(struct seq_file *s, loff_t *pos)
> -{
> -	return __cgroup_threads_start(s, pos, 0);
> -}
> -
>   static ssize_t cgroup_threads_write(struct kernfs_open_file *of,
>   				    char *buf, size_t nbytes, loff_t off)
>   {
> @@ -5843,10 +6004,10 @@ static struct cftype cgroup_base_files[] = {
>   		.name = "cgroup.procs",
>   		.flags = CFTYPE_NS_DELEGATABLE,
>   		.file_offset = offsetof(struct cgroup, procs_file),
> -		.release = cgroup_threads_release,
> +		.release = cgroup_procs_release,
>   		.seq_start = cgroup_procs_start,
> -		.seq_next = cgroup_threads_next,
> -		.seq_show = cgroup_threads_show,
> +		.seq_next = cgroup_procs_next,
> +		.seq_show = cgroup_procs_show,
>   		.write = cgroup_procs_write,
>   	},
>   	{

-- 
Best regards
Ridong

