Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568263;
	b=5OmPZ+Te/I0DgHAdrtEMyzrxBtID/EZVsKapRvBb3pjsJFi9N1r2Luf9i2GLcC7tAkLz
	 z2ss+jhLD9XMrVBUt8G3SJvNZGJUDbmBc6+H0pt4fmdVaRJNpn9KDgbM86/aqs+5FqJs8
	 rsgdf4kl1eWfEwJwdrV4OssKCH698055BGFVrnJ9F68YHiiYHoeS1iyWOHe6Uepx2y4Fn
	 K05eKcbarYL0g2Q4BH16c5vAklwG67x1tYxmD7ddestc+CvBQS2mugasUNO0Q6e9mR3d4
	 FFVzpEAP6qPkcQ8ofPug1Hv0IIYG9qUWdf3ztC/FQ1FjMX34etJyR+32LNCvy0s0I5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568263;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P8ewx5qsxZmYDqp2Ci75iE+Jb+C2Nwyx+wAL+2tnss4=;
	b=xwxCx7RL+JfICadLfYInoaXQ+iON75RzELpYT4MhYG5AAcIsZUM+yBqttV0KeHHanP3n
	 LJi46hZ6awFKEg3FxGbPMh5gBrNjYirDFaU6AaUIU/r0hBVAkDKzmksrLvMirLAmenHdb
	 hyXIVoGBC7bNJOtindMeZISGGODIno4KwRC76NkeMDZoW9PnV5bwHdSITbRkZQV0dU8WS
	 iasGK/YWDHL8mrpEwc4bap3onn9bNOnrFwNmyIbYqpwezCK7RU3nF6j2cRWPto92+hEeA
	 k5RSJ4xzDNppdOXcp+7yqGedsxMOe2YeyKM6TtsrNbE7WGgRde0BwLjw3h5O6Y/Y3Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDrbbTEE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F537606A31F;
	Sun,  6 Dec 2026 14:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDrbbTEE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9AD01F0092B;
	Sun,  6 Dec 2026 14:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796568263;
	bh=P8ewx5qsxZmYDqp2Ci75iE+Jb+C2Nwyx+wAL+2tnss4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lDrbbTEEL5N2yiJs63fPc8mwJrpWSFFoIfVRlPy9N0mEMP1XhWAdnVyj2LrGwW5ml
	 FHmaGXSKLNwjd3BOCc01MSJg2A3YdOA7TCe/UqkQLXucwSDv7e0mbndGISUTQcuPPz
	 52Y7n6j7IlDjjJ0kQU7YRI/e4mgzcKfCVDqk6cidC3KdccLuYUy73c680Os2X76Y0y
	 BbtqHtOBgI/6OwWHQVMjU2sy1kgUZXnSVUIiZm99O0BVRd+hjrAHyhd1IvWnyIX4pl
	 pcdKwC9/s0Zlrs3jiV+MzpPkPHPeojsfUH8dkVRbipItKDBXPpWGuqhFLnVIb2GF2R
	 uP8WQ8cNhk9NQ==
Date: Sun, 06 Dec 2026 04:44:21 -1000
Message-ID: <1ad048b68bbbc3d89b6cc388190e2ed3@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 02/12] cgroup: kill a child forked while cgroup.kill runs
In-Reply-To: <20261204184041.1489976-3-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-3-shakeel.butt@linux.dev>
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

Hello,

On Fri, Dec 04, 2026 at 10:40:31AM -0800, Shakeel Butt wrote:
...
> @@ -7208,7 +7220,8 @@ void cgroup_post_fork(struct task_struct *child,
>  		 * child down right after we finished preparing it for
>  		 * userspace.
>  		 */
> -		kill = kargs->kill_seq != cgrp_kill_seq;
> +		kill = kargs->kill_seq != cgrp_kill_seq ||
> +		       (kargs->kill_seq & 1);

Odd while the walk is in progress and a reader that fails if it was odd
or changed is a seqcount. Can this use one instead of open coding it?
Something like:

	/* __cgroup_kill() */
	raw_write_seqcount_begin(&cgrp->kill_seq);
	/* walk the tasks */
	raw_write_seqcount_end(&cgrp->kill_seq);

	/* cgroup_css_set_fork() */
	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);

	/* cgroup_post_fork() */
	kill = read_seqcount_retry(&cgrp->kill_seq, kargs->kill_seq);

Thanks.

--
tejun
