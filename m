Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972644;
	b=t8i4UdkU1YI/nx3JBkn/1j9XRCLVGYlr5eHsaPIIeYP6P5AGkViEKzPL/aItVlXUBbwZ
	 pBdMqOdVdtIa5B4yy6FifcAo5vTiXIpcKBjZ3sAVAYzJesMLr0INDXA2hl9rE2sF3nZC2
	 KVIRyUGCuTaYwOXaNkn9/XndNioijNnPG6Z+ETuyGeVfRc+YfgyogpRkEPdhLuekyPudM
	 CYYzBNol2a6elnJbXj/mn5RKrOp2GWWMwVIudajxNee/sSC6HWcUq7sxnNMoh4x5ZSYuW
	 70A4abXzM5sq/+DPrV1W908MYk/Jq7oCfdmjEI2gC3rW4vxLppvIkQbegP52SbguxAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972644;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3CSMJNjg4KZR1dhd17QOMF6HAXI2d34NqqpcsOMRo7U=;
	b=knZ9w0rmvnXid8fYLnjBsOeLtez0NIxVUHp1yQdwkNnqUfAU5/uMklMc7hlTY64pWvfW
	 wFQopWwZ0amo8Xc03VhDsPP/fi0Mmpj0u2w88AKuwV16PMxfYdkw8tclQJrRljZ+Mmmwa
	 inxlKi9jynRjdTul6zDvJUwO0hrUchlZTknQ5ITzy14UjuWnTHPXecgXOHv/f9T6S8yi3
	 YXWZUDz6nqYYxgThDRAfPXSkWD/89cEdBdISU31S4avdw7h7xbVu4cPN9aCnGJHJ9qC3k
	 vwVmN38KGnjE29SvA3Ph32/s2bYgbSlV4UO3S3SO+3zSywqVcvA+/+Om4a/3byurtaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RePAIdCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC90606A33F;
	Tue, 22 Dec 2026 20:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RePAIdCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2440C1F008B3;
	Tue, 22 Dec 2026 20:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972644;
	bh=3CSMJNjg4KZR1dhd17QOMF6HAXI2d34NqqpcsOMRo7U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RePAIdCjCPZFjWJhhcM+ZPij8U6022lb5ORI4YpBLNCt7DfXD5mSOELJpY5pjn/6r
	 ZFUFJbmYBGSBrw/pT3+iRtcIJ9puie2H/wN23uYlvkxDdxjDszJBgHiiiKvD7j01ZP
	 HKuFy+ZWymQipp+pm5gZDyh29qNwXix8/SuF/zsZPf6QctP0IIWUEivrg8jWbsEF9e
	 HoYSSShmCEIzMB5tySZ5TFRW+knJCUj7zjROZUC1rzfWQX4oXgoHXJRqaqSTmYr5K5
	 nCHAl5dD/fVfXW+6USQUiyeyXDMMnX/89lHR3x9JlhUKF0LLZ8HLQwSOyR9rYidSU6
	 0XFF9zkuqquSQ==
Date: Tue, 22 Dec 2026 10:50:43 -1000
Message-ID: <fe1a839c7f05f52a9112cf6a85d3376f@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter in OOM scans
In-Reply-To: <ayWr04dDn-If5FWL@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org> <20261215205342.1042564-12-tj@kernel.org> <ayWr04dDn-If5FWL@linux.dev>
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

Hello, Shakeel.

On Fri, Dec 18, 2026 at 01:59:31PM -0800, Shakeel Butt wrote:
> > -	memcg = mem_cgroup_from_task(victim);
> > +	/* @victim's own cgroup is not its process's if it's an exited leader */
> > +	memcg = mem_cgroup_from_css(signal_css_set(victim->signal)->subsys[memory_cgrp_id]);
>
> Any reason we are not changing mem_cgroup_from_task() to do this?

The charge paths use mem_cgroup_from_task() too. On cgroup1, the threads of a
process can be in different memcgs and each is charged to its own, which
going through the process's css_set would change.

Thanks.

--
tejun
