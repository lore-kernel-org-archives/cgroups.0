Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747007;
	b=R0aKD9FvyRQd3P//AY2/Ucw9jUFePRH99pL5qEClrZtOhTWRFD5In1gGQXvMWFoJk6H+
	 MDRUnBnj2Dhg4hGu/+yIksriAT7iwg/kxIRabBgGrnTY8VoisLzAwKENugUFu/leLmlgh
	 1s3QkfSYRrLl/j1Uwpx4UPiiIZAntzlzLX6dX3qbSmJTMqkmPhG3+HRzPnJNgxXSu4OHO
	 EiSQ+dzggNTz3xbECgSX44tOSi4+ErUK4N3s2Orm+XLgxDcBbdBtIKhZZRN9n6Xf280z/
	 SgPE/7chfc9JeWpdsAEqnHrxfBWNcV7RFlOOz7n9EQPk8HOLapBfYUdM3DOVT1A7xXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747007;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IdZNBcuP2Kfulkih5UmUj799wZ8MB+TWoebzLk76zyY=;
	b=2D67pXZjD1llZMhJU8qRNVt5smS5cjrzNJq/KXAnXdxBc+ugJ1d3lFmlvQz5ZuB+3xda
	 RWeUyoGyWKrICmEznpa/xtdqaU+e2lA/pjaQRG6HMbKE4xRKz18rj5KWV5HaxjenXS99s
	 23wjEch+/LpkZM33W8hPHw1BzoK/mbdpHMuBVU9YtOzirH4jvehqptcK7NqOVjPvYYtbI
	 QUQ6ZlA5qkOkegntlchZDQupNcMiHZvLFxBpIS7q5Wh4q0KoeJH51jyxRD6C2yJKV2tPV
	 /GA9kV88Z0kCl/jF457Y8pXLoLubDALk0MuSyEwP5Y/LIAKWMcrmmHv/sXzfbd+M44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Po/wlksf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A54606A32D;
	Tue,  8 Dec 2026 16:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Po/wlksf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542551F0092B;
	Tue,  8 Dec 2026 16:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747006;
	bh=IdZNBcuP2Kfulkih5UmUj799wZ8MB+TWoebzLk76zyY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Po/wlksfzGIQZ71CKtW/hC8PvrTpIRhafIykmLldzM8HjgpKpNv6Fl3R+zfi1JOtK
	 6HoT6mf5ymoZSznbjjooKEu1y+MqXWbSQYufXcyXvc8HlVy9YO28gF+yit/rCLGq/w
	 7qBRVBoDWDXi3MMm2+SFL5vz3g8FIvBtWdycbIYBd42n0z7bz2BlLWAqTol/SzdLlR
	 6dOOlWePrG61zffDgANm4BvLK8/9e3DIDzojUdSRUB/U53qs1qQdLQWPSrPvyie8A+
	 mwUPLNH6hmv/5TG3iywVrFZo5kJlrpX3sForcjzpiULLGy+LnIezT//jXiTPdS/NNh
	 kMve9/SfKStRw==
Date: Tue, 08 Dec 2026 06:23:25 -1000
Message-ID: <bb111514d227930662791327906e8d6d@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 05/12] cgroup/freezer: don't update the frozen state of removed cgroups
In-Reply-To: <20261204184041.1489976-6-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-6-shakeel.butt@linux.dev>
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

On Fri, Dec 04, 2026 at 10:40:34AM -0800, Shakeel Butt wrote:
...
>  static inline bool cgroup_is_dead(const struct cgroup *cgrp)
>  {
> -	return !(cgrp->self.flags & CSS_ONLINE);
> +	return !(READ_ONCE(cgrp->self.flags) & CSS_ONLINE);
>  }

A cgroup's CSS_ONLINE is now cleared with both cgroup_mutex and
css_set_lock held, so it's stable under either, and only the other bits of
the word can change under a reader. I think asserting that and using
data_race() on the read is a better annotation than READ_ONCE(). Something
like:

	static inline bool cgroup_is_dead(const struct cgroup *cgrp)
	{
		lockdep_assert(lockdep_is_held(&cgroup_mutex) ||
			       lockdep_is_held(&css_set_lock));
		return !(data_race(cgrp->self.flags) & CSS_ONLINE);
	}

As this is a different locking rule for that single bit, can you also add
comments explaining it here, where the bit is cleared and maybe on
CSS_ONLINE itself too? The bit is set in init_cgroup_housekeeping(), before
anyone else can see the cgroup, so the rule only covers the clear.

AFAICS, freezer_change_state() and cgroup_get_tree(), through
cgroup_get_live(), call it without either lock.

...
> +	WRITE_ONCE(cgrp->self.flags, cgrp->self.flags & ~CSS_ONLINE);

and this can stay a plain store.

Thanks.

--
tejun
