Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974839;
	b=kACiPX38YqNiTCk+YL+viGsZy+APTpHCAdo4B7rPYtcrCC8ouFwIgBq7z1udttW2Zx8x
	 01+2MauwKLqFA26uaitxz2ATfr6w37XQLnowuYrwRyDJfENBlnuS/NC9W9w2c3z717orQ
	 rgJFQ7j/T0glMa3qFQqq61f6/uAfp2qWQ2vYGeb5JqxBm1rEcFcDfusLSW0oYAIYYckYt
	 S365XcVhqflBs8//W8QEu9WcijAj7KXuaIeNwNUH/2lO3fif9nKBc2GcfpDCJml14D8QN
	 loqlnhMDoMUHK2leHt2wK+TxzCLK2l/2MYIGiUsRER9rhz+IWgxetm++hX/Eg+ZSeHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=a6JDB46Isk2OmeHEAbchDuFqivV5RF84BGMxmLrqXw8=;
	b=zJ3lWT7VFgh7b6m/3dtXNMiJNRa0hufXy5cRjIR5aXPm7ulR547b/JEi59JxxmgxwOQX
	 WLfhawpx7ECtwiONb4DovKlXflKD1d+tfGZK9okTekXrsO4Fvk/d9EYEp/5411lX74kX2
	 GoGlDPq/dSDp7i3I01EAMZLZb4YYr7arJbC1i/sSKsSpPYwMRYgs0DvOPqF33rBNYC19V
	 Gtsaf5flRlCNn7Ng757xStqHDPMsfJr4WXCL1uk5i3HknwRuuT2NC19URx/8Rp7Xr18Gp
	 45JaJ4fyNPNXNS8IJu80G5df5023mwHVunszYzx+wXXnzgs3EMKpFGqqd5yvYDPrXbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=webANLvO;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49299606A325
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 07:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49299606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=webANLvO
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2ed3df47bc7so2547955ad.0
        for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 23:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974838; x=1797579638; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a6JDB46Isk2OmeHEAbchDuFqivV5RF84BGMxmLrqXw8=;
        b=webANLvOdnUjBy4J6tCH0F5iQk1nESn8BW1TWa4V21nYvMb4u/lurqemhiPm1oTHU6
         iAjbD/SY2F3oki9HOOZNKZecveTe37/9as06apLXZgyqheofkvTT7I7vTQgZAKGws1KQ
         Ywj5RaiTCMnOhRuiBVymeRqNf3FVdOxJBYvUk7Z2HVzUT/xOmZP6URCcGwh9eDK1HUR0
         /gEZPbG/QBZhQpocnp7JeIeWpQ+7//plOWPlIr62hVvVPpmcGFcVHH+vy3sG3uI2HJ8Y
         meOBRY/kRYhIOXwHamsyKL+OwfddSPT5NIffoJo/AbpIaY1gQNW5wV9bmT9k9WRmXUIw
         8lGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974838; x=1797579638;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6JDB46Isk2OmeHEAbchDuFqivV5RF84BGMxmLrqXw8=;
        b=OLjqBQZSAXhgZyohrF5mDt9spKHLcQqkxn0YEVtq/8I16qpltTlBhp+XHavYNBOnG+
         3GJRIOXb7q7SOKvfWfDB77xtfn13I9Pil1o+erhcLKENJdgDrPU0mPusEaGDg2p+bJJM
         K2AIEPk89iBQOQgwIH/YYMbrPFRzlcQnx0n4o0KJTezVU7hpmMLEakObb2qO6X2cZxYH
         NOsn+jFBK795Y9GoCQNBKgiR6Ia9Nb3H3Tpkm6QjqqE3nrlBn8vtiePTsCdickz4X+Z8
         +an551GEaI2Bwfb4xbAdPXxoQHLD3VQ+V041ShpTubSw5cq7gGP4Yaf1GRimbliXI81K
         oW6w==
X-Forwarded-Encrypted: i=1; AL+hErEYpKvW+axIAHLB4uQ+Iw5fHie9Unll/889+blJbQj9GUEmEXyV80L2AJGBcM2jDM24sfju7Pwd@vger.kernel.org
X-Gm-Message-State: AB4q+uHAQ4qoahJTzGFlNwHx2166oICpS74x5efAEiHNq60fz4AJhxIN
	A57bcfHyr5gKuju9uEK3wH9/I9yF7nK7Msfl1zG/S7Cfki71hHRJtgmU
X-Gm-Gg: AZFdTZcYP54lpm/P8ZNdvYN8a/ZTZQ0qUCK27m63fsvN3a3r7zXTgIDKJBWzSWsUVwf
	nY8WQAvLsh6CBS0tfdEtfgTTtm6mu6WuZO5ZseW7uHRt2SjXw8RJ0UG6sHSBFfIFX4r4ZDWAEp7
	T2gXdVX6KgDvOqO5cF/1+p33wMM0y9V7W9oCAbhwHr8lvFdIX7n4J7bGm0uSDfAwxngSnj3DG2x
	yS26EjFu+vrQzAnHZVOZ9wNyciCAEcKNGS3nmox4diHJH5xYG/cfVRYB5hsi4elucn3T8BnLQ6f
	vH0WTxFbCEd+7xddx2jlQ4vyTUXZ0wRQB4ycVphvwhxcU74dZX3xT6S5inKY4PutVafziJehp5q
	J0uGghOfwvBi3VrJVyGQ9XFjwZOAxDTVeNboBouYNMW0OkWNPZ9TdIu0SIyHA8G26zHA29s8mbR
	p4pR37DJ+2wNlLolURvgdzBa83x1It9k52zUiPLru+BTxTKOgn9OznMhcHHvPSP7cZlQnNY/AUs
	DBGWZGyCyayMD6/MJ2xxvjs7nfhXJ2ZdlT4XOHk10FD4PXISRzkr0m2SD8AKnwyk9Ft1iKfNqRF
	f7EN5c8876BT9eJ44iZyW5SMDvJaTu1IcayBka+4DHn0s3sjS2V7Bvpo4X3i510jmSt7
X-Received: by 2002:a17:90b:3952:b0:3ae:629:ca12 with SMTP id 98e67ed59e1d1-3b8ba69d025mr2314631a91.3.1796974838258;
        Thu, 10 Dec 2026 23:40:38 -0800 (PST)
Received: from o6.lan ([2602:fce1:44f:115e::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm2211771a91.0.2026.12.10.23.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:37 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm: multi-gen LRU: migrate every mm owner on memcg
 attach
From: Xueyuan Chen <xueyuan.chen21@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brian Geffon <bgeffon@google.com>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
References: <20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com>
Date: Fri, 11 Dec 2026 15:40:28 +0800
Message-Id: <179697482851.480236.883600760611251350.b4-reply@b4>
X-Mailer: b4 0.16.0

On 2026-11-12 01:11 +1100, Aveline Noir wrote:
> When a task moves to another memcg, MGLRU should move the mm it owns to
> the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
> first thread-group leader in the taskset, though.  A taskset can have
> several processes, e.g., when +memory is enabled on a parent, or no
> leader at all if the leader has exited.  An mm missed this way stays on
> the old list, so the new memcg's aging doesn't walk it, and it keeps the
> old memcg alive after its memory controller is disabled.
> 
> Check every task in the taskset instead.  Skip this when MGLRU doesn't
> walk page tables, since lru_gen_migrate_mm() does nothing then.
> 
> This takes task_lock() for every task being moved.  Moving a 256-thread
> process via cgroup.procs got about 2.8 us (26%) slower in a QEMU/KVM
> microbenchmark.

Hi Aveline,

I have an idea to reduce the overhead of your patch. Since threads in the
same thread group share the same mm, could we cache the last successfully
processed thread group to avoid unnecessary task_lock() calls?

Something like this:

	static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
	{
		struct task_struct *task;
		struct cgroup_subsys_state *css;
		struct signal_struct *last_signal = NULL;

		cgroup_taskset_for_each(task, css, tset) {
			if (task->signal == last_signal)
				continue;

			task_lock(task);
			if (task->mm && READ_ONCE(task->mm->owner) == task) {
				lru_gen_migrate_mm(task->mm);
				last_signal = task->signal;
			}
			task_unlock(task);
		}
	}


I tested this on ARM64. For a process with 256 threads, it reduced attach latency
by 31.3% (53.4 us) compared to your patch, and all functional tests passed.

What do you think?

> 
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
> ---
> Reproducers for both cases pass on x86_64.
> ---
>  mm/memcontrol.c | 21 ++++++++-------------
>  1 file changed, 8 insertions(+), 13 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 84f4a8fd4d16..4590a9bfd9ff 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -4762,27 +4762,22 @@ static void mem_cgroup_exit(struct task_struct *task)
>  	task->objcg = NULL;
>  }
>  
> -#ifdef CONFIG_LRU_GEN
> +#ifdef CONFIG_LRU_GEN_WALKS_MMU
>  static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
>  {
>  	struct task_struct *task;
>  	struct cgroup_subsys_state *css;
>  
> -	/* find the first leader if there is any */
> -	cgroup_taskset_for_each_leader(task, css, tset)
> -		break;
> -
> -	if (!task)
> -		return;
> -
> -	task_lock(task);
> -	if (task->mm && READ_ONCE(task->mm->owner) == task)
> -		lru_gen_migrate_mm(task->mm);
> -	task_unlock(task);
> +	cgroup_taskset_for_each(task, css, tset) {
> +		task_lock(task);
> +		if (task->mm && READ_ONCE(task->mm->owner) == task)
> +			lru_gen_migrate_mm(task->mm);
> +		task_unlock(task);
> +	}
>  }
>  #else
>  static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
> -#endif /* CONFIG_LRU_GEN */
> +#endif /* CONFIG_LRU_GEN_WALKS_MMU */
>  
>  static void mem_cgroup_kmem_attach(struct cgroup_taskset *tset)
>  {
> 
> ---
> base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
> change-id: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c
> 
> Best regards,
> --  
> Aveline Noir <jm5905938@gmail.com>
> 
> 
> 


