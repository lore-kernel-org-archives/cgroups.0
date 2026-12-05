Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478851;
	b=EnsPgjrEzj4Rl9xz+FTXQqBWoisVbCnKz/us+XTa35njvTHkl/2lT58ajWCZcsJm7+JW
	 C827Mwt8Mow7TiISoIay2B2WP3+vkyfDU0CdScknTPbC9tHjoF6XleEqd64x6NNJNpxOY
	 hiRaQ5B9VhMhw8fALbYFwOrVpLFcdMaf9mVzK2zwIsGtY7ez+QtktJYGMn5HKSRqKqGph
	 9FcsFmECgpeqLprVYrcti6sbaMLbjCBsSZ2u+xvmejxUzkMRLGIRc8gUcIr/M0SsTzHZj
	 a7hqV7ETAp61PJrX8X5HyvuRj84AFrAXyklLXksIAYsaHcp4lHzljQIMV5oAfMfrCIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478851;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=X6cLzCHN5d39eqammWKprWSROa8C6MWq2lnNRisvKKA=;
	b=2OB6Sf9BjfRNzkEwLG/tjFJz3iL3/u84ulbZOukB7pPnlq0ucJe1c5E7b9xATgG82IBq
	 T5xdN3Ou2Ob01ADJ7Ocgy6xwM7M58semj/vi6zQyadgbShx55aZzob3FRcbW+QXcGLAwT
	 pMUxhz4bdsKlhQxeAy27Q6AuGWY9byG8wScNERPoqNxa1xhkNFu3olgDYPfrY2a3WwKWI
	 wg1fk1JC9TtZqafyLWmE5xXgdgI1YBeQEvMPH6TRpyR5T8+vhRPa+dlS3HHtQRVj9/REa
	 MEBKMyEsXkDAyfgShkKTTaAHDHkEH6NYW4bSJW4FvEqnwu5b/WxQd7Ar3101VMCnuTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PL0UQdDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E5A606A322;
	Sat,  5 Dec 2026 13:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PL0UQdDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0F61F0092B;
	Sat,  5 Dec 2026 13:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478851;
	bh=X6cLzCHN5d39eqammWKprWSROa8C6MWq2lnNRisvKKA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=PL0UQdDgAQw+IzrltiGt9Od6V/LqVmNvh38xlQ/eqrg8eIYFD+9XihB/KIs5zJDRn
	 v66iOyH3waJZvYZtt+6Jy/dDe5PMed8oXsIllj7LsZrHKtWArZf6LMkzNsysWnOudi
	 Wn21PRdqJFfvJOVhmPB9CJYtmvYq0eFI0nrp4hirf+C+a5d3Wi+LGbq1fLK7G00y1G
	 99KSiqmtI9zLLJ4qyiuzZ31pXZA3iYj+z0HnG6+GHwbOQ7UJcqQu7yVWq0pdu+jCWj
	 CIbBPW4NMD0InxdYzPwv9zF4wpvEke4xzJiHbw5Rn8pIjX7jDltpMb9wx/uNd96Q8P
	 OA3IO6ZGlOz5w==
Content-Type: multipart/mixed; boundary="===============1278083357336716250=="
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <bc27151c37a65661fc6c3c11299a4db9aaf3ae9f33362f02483549cf1b62b332@mail.kernel.org>
In-Reply-To: <20261204233428.14861-4-mason@kernel.org>
References: <20261204233428.14861-4-mason@kernel.org>
Subject: Re: [PATCH v2 3/8] exit: reset a released task's parent and leader
From: bot+bpf-ci@kernel.org
To: mason@kernel.org,brauner@kernel.org,oleg@redhat.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org,peterz@infradead.org,mingo@redhat.com,kees@kernel.org,viro@zeniv.linux.org.uk,jack@suse.cz,tj@kernel.org,hannes@cmpxchg.org,mkoutny@suse.com,bsingharora@gmail.com,eddyz87@gmail.com,memxor@gmail.com,yonghong.song@linux.dev,martin.lau@linux.dev,song@kernel.org,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,sched-ext@lists.linux.dev,cgroups@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-mm@kvack.org,mason@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 13:54:08 +0000 (UTC)

--===============1278083357336716250==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> exit: reset a released task's parent and leader

TL;DR: Resetting group_leader to the released thread may let a BPF thread walk
reach a freed task (use-after-free) until a later patch in the series fixes
it; the commit message also omits this.

> diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
> --- a/include/linux/sched/task.h
> +++ b/include/linux/sched/task.h
> @@ -80,6 +80,17 @@ extern void fork_init(void);

[ ... ]

> +static inline void reset_parent_and_leader(struct task_struct *p)
> +{
> +	RCU_INIT_POINTER(p->real_parent, &init_task);
> +	RCU_INIT_POINTER(p->parent, &init_task);
> +	WRITE_ONCE(p->group_leader, p);
> +}

Can resetting group_leader to the released thread itself turn a safe BPF
idiom into a use-after-free?

The verifier treats task->group_leader as RCU-trusted, so a BPF program
can start a thread walk at the leader:

    leader = bpf_task_acquire(task->group_leader);
    bpf_iter_task_new(&it, leader, BPF_TASK_ITER_PROC_THREADS);
    while ((t = bpf_iter_task_next(&it)))
        ...

Before this patch, a released task T whose process was still alive had
T->group_leader pointing at a leader still linked on signal->thread_head,
so the walk only visited list members.

After this patch T->group_leader == T, so the walk starts at T.
__unhash_process() has already done list_del_rcu(&T->thread_node), which
leaves T->thread_node.next pointing at T's old successor S:

    release_task(T)
      list_del_rcu(&T->thread_node)    /* T still points to S */
      reset_parent_and_leader(T)       /* T->group_leader = T */
    release_task(S)                    /* S freed after a grace period */

    BPF prog holding T (e.g. tp_btf/sched_switch with prev == T in the
    do_exit() tail after exit_notify() autoreaped it, or a stashed kptr)
      leader = bpf_task_acquire(T->group_leader)   /* returns T */
      bpf_iter_task_next()  -> returns T
      bpf_iter_task_next()  -> __next_thread(T) returns freed S

This looks reachable for any untraced sub-thread, because exit_notify()
autoreaps those with release_task(current) while the thread is still
running the preemptible tail of do_exit().

The commit message only covers lockless parent walks ending early.  Does
it need to mention thread walks started at group_leader, and that
group_leader->pid, ->comm and ->start_time, as well as the test
task->group_leader == task, now describe the thread rather than the
process?

This is addressed later in the series: 438ba8469d28 ("bpf: Don't start a
thread walk at a released task") makes bpf_iter_task_new() refuse a task
that fails pid_alive(), and d4b728aefcfd ("signal: move group_leader into
signal_struct") removes the WRITE_ONCE(p->group_leader, p) reset.  Until
438ba8469d28 is applied, this commit widens the BPF use-after-free window.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47525108594
--===============1278083357336716250==--
