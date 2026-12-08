Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769564;
	b=2ZRsvf+s9ewOXfl3mWnVGa2HIfA+xwaG7TjHxdANqIrQjFRC4O+w4GzeZ9geNAD1jJWb
	 1LkIFwfadA5c3K2QNpljjtPkzDAxcR29JOVZ+y/rAG1/lGJ8qH74++H7c5UPU/tOBKfsI
	 AyRhKd5FmyOZsf51xhJZkQArERIU+IeZ4rmUXuzyMZNz0coH0Iz7xtyn5WvSQczWR3+Xe
	 PWFZLNrTMonw3jqs1AgF7z/IpJE2OT2u3XaomW8QG5ht+W7mVOYHjJ1ZPo/1lCVx1jF9O
	 9ZSXR1jxDvyarI0HAEMuGY0PUeSXX9vPleFwP4TQ2WFxlrpQimLppfHoLru9dpNwv/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769564;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sZXsLy5drEjWXGyU1WRRCjmhKj3DF75o/dn7yXVK0y0=;
	b=Ralbrp1FHXACA7qr9gen+Pj/nlLhM/416ONLqWn2LQsG7BKicP6V2t/wHeJVZVeHa1/A
	 cgOQwr2aoay0p4s4GmbnX++n8gbpnMfZFWQt5DqBh5nuOIFpgobm413rVXiMsqEXF+0Ch
	 npihWuNsb7JRR9W0S9pO1x03OwSwMmKHR0m9Bo0VIGRTjJxCc+VBia3N81Tn3jYv5kxDm
	 YVfRQKqorrdX+lV6VY/BtqWwePNatuomqoiwacsZpxCAZD1VkMT2lRrK0k5YUIAGCxxr7
	 U5LPbvPZJA9RGdrHFb8j2LWwpIY+D0XxxAawEcDICIC2OoSGHhUj554S0OcDExOn1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L89KyHgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E252606A333;
	Tue,  8 Dec 2026 22:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L89KyHgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9BC31F00A10;
	Tue,  8 Dec 2026 22:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796769564;
	bh=sZXsLy5drEjWXGyU1WRRCjmhKj3DF75o/dn7yXVK0y0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L89KyHgptmDp6eX2Iq9smxCNgEyGezBArgB7Aaoez4QSI6XwXnlqWfyQsKqKKw5vk
	 D063VS0vh6vKNOjs3bgrTWGQ8UR1lyQex3CN2QNyfXGcxYcKzdnJB1+e8BtYAq+5Rm
	 ErpXfFRo5OOq0c/CY4NDv4wkkodOyIQB3K1rjCbJGtdhSmwIaH79CVjQZ/l9Sk0x9T
	 SH4kdSR8iyU9mTBJa93CYZsxg44IYMH34q8A5kMPa2RbEFuqvtZdDlO3q2LNB/w0lP
	 hNJnyDLgRdxCqBLfyomoYFw6GHisrF5EyGeBmdotKJopxgF07X8FpjMu/EYdpb4YHi
	 xrc9QOB2Yy6SQ==
Date: Tue, 8 Dec 2026 22:39:22 +0000
From: Harry Yoo <harry@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mm: zswap: Rename
 mem_cgroup_zswap_writeback_enabled()
Message-ID: <axiHE0qj75irZLWg@thinkstation>
References: <20261208222554.1468689-1-yosry@kernel.org>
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
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>

On Tue, Dec 08, 2026 at 10:25:53PM +0000, Yosry Ahmed wrote:
> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
> 
> No functional change intended.
> 
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

>  include/linux/memcontrol.h | 4 ++--
>  mm/memcontrol.c            | 2 +-
>  mm/page_io.c               | 2 +-
>  mm/zswap.c                 | 8 ++++----
>  4 files changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 72a2a385b3570..fe2381f858348 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1954,7 +1954,7 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
>  bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
>  void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
>  void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
> -bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
> +bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
>  #else
>  static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
>  {
> @@ -1968,7 +1968,7 @@ static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
>  					     size_t size)
>  {
>  }
> -static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
> +static inline bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
>  {
>  	/* if zswap is disabled, do not block pages going to the swapping device */
>  	return true;
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 3d040fea074ac..17b33f8a14465 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6431,7 +6431,7 @@ void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size)
>  	rcu_read_unlock();
>  }
>  
> -bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
> +bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg)
>  {
>  	/* if zswap is disabled, do not block pages going to the swapping device */
>  	if (!zswap_is_enabled())
> diff --git a/mm/page_io.c b/mm/page_io.c
> index 12deab296718d..0d2bc0037b96a 100644
> --- a/mm/page_io.c
> +++ b/mm/page_io.c
> @@ -252,7 +252,7 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
>  	}
>  
>  	rcu_read_lock();
> -	if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> +	if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
>  		rcu_read_unlock();
>  		folio_mark_dirty(folio);
>  		return AOP_WRITEPAGE_ACTIVATE;
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 811e240d71c8e..19aea0d90fd2f 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -938,7 +938,7 @@ static bool zswap_compress(struct folio *folio, long index,
>  	 */
>  	if (comp_ret) {
>  		rcu_read_lock();
> -		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> +		if (!memcg_zswap_writeback_enabled(folio_memcg(folio))) {
>  			rcu_read_unlock();
>  			goto unlock;
>  		}
> @@ -1285,7 +1285,7 @@ static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
>  	struct blk_plug plug;
>  
>  	if (!zswap_shrinker_enabled ||
> -			!mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
> +			!memcg_zswap_writeback_enabled(sc->memcg)) {
>  		sc->nr_scanned = 0;
>  		return SHRINK_STOP;
>  	}
> @@ -1313,7 +1313,7 @@ static unsigned long zswap_shrinker_count(struct shrinker *shrinker,
>  	unsigned long nr_backing, nr_stored, nr_freeable, nr_disk_swapins_cur,
>  		nr_remain;
>  
> -	if (!zswap_shrinker_enabled || !mem_cgroup_zswap_writeback_enabled(memcg))
> +	if (!zswap_shrinker_enabled || !memcg_zswap_writeback_enabled(memcg))
>  		return 0;
>  
>  	/*
> @@ -1405,7 +1405,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
>  	int nid, shrunk = 0, scanned = 0;
>  	struct blk_plug plug;
>  
> -	if (!mem_cgroup_zswap_writeback_enabled(memcg))
> +	if (!memcg_zswap_writeback_enabled(memcg))
>  		return -ENOENT;
>  
>  	/*
> 
> base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

-- 
Cheers,
Harry / Hyeonggon
