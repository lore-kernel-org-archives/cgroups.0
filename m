Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382112;
	b=BcavbJgd8WAehI54m43G+R7DjEaai62V+AQT5rCDXSxLhL6fdTFR9qnzT+ZIaPfFMLhm
	 Tz5lUW2BPy+NZndqDstgHSs6Gvd9h4E/F7iKdZGmB5O+jez/oO3BbxntxG54nbA6RpTTv
	 f6yZdN/A0OnV9rzIJo5OKr1y7E6AgYjOvl7w6W7udW+lGkarbqTUNN8AdQbo5/mDAw9N9
	 LflRjyljzODboIXbIP0vfQG+XNkI/e/fLI/5LvHGm6ZlbsjxIkUcl+kDyrjOKnDAr6Y+Q
	 6vRnSwSkv6yzHsbyLVD19eZhvTnZStPqFw+ZcJVH+x8/aeNUR7bDuWRAelQ5/hMkFfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382112;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/AkEuaod7v27ceZ66oRjIvcp8Ole+voVOmX4RScRAkg=;
	b=1KTn8FtYkg1RorBRcQ5OxQvxvY/YtOAKrH9LaLJXd8xjvLdAzmqKiDWr8r6C5O0qhQHM
	 3m+HCyLdOSchx5Xl2Gj7G+orEBTiHIY5JahFx+aZhzHKnHSl3iGWpDyiCrqMXBXQYh9PC
	 L0Jemrb1PqU8sI0lJlGJVSo89rlbPb2a2wvjMEJr/UpMRnh/jD72hbdnSVc4g0+37NPrj
	 Vf5iwL5B38rygMkgCamVHLll7PHVEN0aqXD/Xde/3WvndcbG3BXZQnkodpcIqtqxbcLbQ
	 hfelEN5j4peZ2Eyy3ADfCV9PXBTA17ofJRqos4j34kzE0eyjdgi5ytvG8PQce7SSB9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pS94UK7l;
	arc=none smtp.remote-ip=91.218.175.84
Received: from mta0.migadu.com (out-84.mta0.migadu.com [91.218.175.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47923606A31D
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 00:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47923606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pS94UK7l
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eFaAJxdnOuawUZU/4FPGPIzZGmwnrtSEt0yXC5Dcoxg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797382109; v=1; x=1797986909;
 b=pS94UK7lWjCQxSOrsehkUJOuCC8EOl2yuTxWZsVtHGXs+ngKkJVry3KDzsCKFWiLz5HhHKO1
 VIk6pGSW1wKuB3dRoQFxvmhaHnI8N8cyaCxc4FJkmi38D+A1SvxSVJE3BsZDrauhqVrgmeWwuF9
 pU0iATE+przuBZiyPhU/Ka4g=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1c42f919977843a7;
	Wed, 16 Dec 2026 00:48:29 +0000
X-Mizu-Trace-ID: 1c42f919977843a7
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 16:48:27 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Jin Huang <studyjinhuang@gmail.com>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@kernel.org>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
Message-ID: <ayHfx2Yo7w5vEyBS@linux.dev>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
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
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>

On Wed, Dec 09, 2026 at 06:01:25PM -0700, Jin Huang wrote:
> test_memcg_sock() creates a pipe for each tcp_server child it starts,
> through which the child reports whether it could set up its listening
> socket. Two error paths jump to cleanup without closing that pipe:
> 
> - if cg_run_nowait() fails, both ends of the pipe are leaked;
> - if the report cannot be read, e.g. because the child exited or was
>   killed before writing it, the read end is leaked.
> 
> The leaked fds stay open until test_memcontrol exits.
> 
> Close the remaining pipe ends on both error paths.
> 
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
