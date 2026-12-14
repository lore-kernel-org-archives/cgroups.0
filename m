Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244729;
	b=UMXukrC6Cr0ldWMcq32Qt+uHDf4MFS6rl2BFgqEBkbzFcGFkrojdy5O8x+9mCc9Rind/
	 3LfkWln0tbFojiYDMYBGz/1V3pAVwxWuURndtoqf2a/42TNDF0YZn0yGDmN5QrMJmurCm
	 o8Qg0X4R+7fDkWViD8G2JcSRrbE2zk0nNtR8w0FieiFUDtyQRyzQkUX6nOCw2IAQxOOva
	 7r4a5/B32A9yKhB+YTEJAbPB9nDxLeDiPgyqHe4uThEoJyPJYPyZ6ZpoVkks9Huk+bGK5
	 PFH6DIM2dSlIWETvkjVw91RpZarMTF83f4F4sDr6w2uKkB57AL2o7MS/XWISJVfJldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=EZE/F4KjoC3T8BW7jFHFbgofy8NMZqOjItVChFV4O7s=;
	b=TfEqWdt63mieI/8bGcAHWUNODL0NOwhq2BKp2VWHDoYrwXzCN8KPEWQ7fryp0FUBN/e5
	 SDyqoIyC/29TKH3rPvNGCaMjOPPY+gfAOQKdCBQkGeN9PfR2SBl56GOfphi2nqeFKQQTM
	 LO39+15/OgyJXhIp0VLHItBxradqMT3+p2qPqO9zHwUToNn7pRoq/yeZulj/M/b3g1o/s
	 4RUqeLwJjVWygW+pql4iZGnxz7ur1wAZo35BWXmqgtC3S4QB8RyoTbXJAr0VKChwCz2nE
	 jkX9gPxT+NIr1YHKYb/PDEHZ0YkWk/PE2moVHxZfuRhmd/9IcpWC+Mdghb4+foBvIIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U7xZWVus;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91A4606A329
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 10:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91A4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U7xZWVus
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1727406f8f.2
        for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 02:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797244727; x=1797849527; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EZE/F4KjoC3T8BW7jFHFbgofy8NMZqOjItVChFV4O7s=;
        b=U7xZWVusMQQkvJjtNG7hUyDdxr64saEclPTr/7iqojS1zahmqiRXyDyXxV8ZV7W7A7
         vw/W0tiIKeaULmm4TJIpVbpvkL66bgiNXu0UArTPlAP/7svNs5/tOSo0mzHuwgP6UL2z
         zoYmq4n1Gu+URQVGEk4pN6KG3VGpbXNHqeuwipGQL18PPwUYlEHtX8FP6Q1sl0dqywsl
         qM1HTB9rV7sd09jg5Oh3zcjWDOLO3ATjNsxCc/qYyl9Ay/yx2uHfXw33MhdmEG6j3866
         IWZ9SciSsTs4j6icEMM8wSgGX+fMCPSGiYxfhJza+TG9WXieQbuAlVfWopbc8yZybP70
         R04A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244727; x=1797849527;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZE/F4KjoC3T8BW7jFHFbgofy8NMZqOjItVChFV4O7s=;
        b=JbiWcai0IPZI40b6VaMnVhiueLAhK0rh0wksA9bXP0lUEMh5GBszf+5yXDTjJa8HbQ
         daIub0b06tZL61ILzvRUP2SmcRmFSFF0X4fZF6ri9GF6GtVE/p9wcC6nqrr08zlwAfFW
         EYHAZ+BJB9PS8iGQ0XeXWUGJSFHP61ypV0TUIpHdgHVitaoXL1uEzN5mMbdLFOJBcoyi
         29zMFmtXkilzprOCuLJsr99KhW5+KXRNhbONsNWYL6N0XKwxjCjOCFd7GIs3z6jw8I/d
         IN3rgNtbpduoCFjd/pZbL0vbEXLffRQ+SfXYx+361KSV33N4S5JA5H66gRZtR4sh0Nww
         W8Iw==
X-Forwarded-Encrypted: i=1; AL+hErG6gIgo5hCLZBZ7nBhGs0VSH75l5pQiqbm7ojdASl/fs+pmKFCPqv46KWulToBt2Fa4cw1Fp/n+@vger.kernel.org
X-Gm-Message-State: AB4q+uECES+PePLWQCmLtUgmO0zz9wJEVdmReXNuvLPWqO2Hm2fpERG5
	u5pf5xxaodIv1S5ltjPuCLWRTkF/HwWGpTw/eFjgizqVhMhM3gqpIJzX0pOjTjXEboM=
X-Gm-Gg: AZFdTZeJHQmYvJgrRCLFSNgZkKSi4QmU6st9B0uGdscO4ga3ud5sQqffZIf2xL5x1Rn
	rnTv4j5ynpqBPyA9cSWxmJJfu83r4E5E8D2SApt6cQbNOJs3haZgA8o66U8MK8wTBIIx/v04mAW
	oR9pzJqwHjVWyZdvLI4j2m2buqkU5Mb68PVmbDvdWydW/C25TrB2oIODeggiCt+v5iYz4yzzhaO
	xHdQZOWdvD5S3b/Ltvt5E7Kqzo3PufEtTMxTeLkiDiKZ2x91LcQyA9YYId5ZQQDAzEoxIVD3cEk
	AE6Oi4zgzzpzCYfOVM6SA680PAA1PCPhBm0Gy3qij8n/Pmc0N1OMgDE3x9k/fIzda0CcMK/M36z
	/IhgVMQUdxuX/uHyibNXT+qJzeR+YmK9TSBGhRy4cExlOCLsuKvqVo6o8U+RtnljlFWAs2DC+wO
	IBs1tW7xn1KwZdODaa47emXa/oqUAkZJOez2J+RQNK9MqlIfEefU/9+ibcfhaJibWfT2XS7Vaw6
	VxwnZGB6/tPPhw369jxFgZI7J8yCXraE6b5qv6hbOof0oY5hcMEr7t93IBIoZrETjn0GWl/YrxE
	m97mgPiRRRYJeI2ifUlCwxbi66q1mE8GUcSo9B93HbQ=
X-Received: by 2002:a05:6000:40cd:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4e5590ce6camr9064529f8f.55.1797244726620;
        Mon, 14 Dec 2026 02:38:46 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm161992f8f.19.2026.12.14.02.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:38:46 -0800 (PST)
Date: Mon, 14 Dec 2026 11:38:45 +0100
From: Michal Hocko <mhocko@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	"Harry Yoo (Meta)" <harry@kernel.org>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Hui Zhu <hui.zhu@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
Message-ID: <ax_HNeXnGLGd-sa_@tiehlicka>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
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
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>

On Sun 13-12-26 20:26:52, Chris Down wrote:
> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
> 
>     BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
> 
>     write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>      css_killed_work_fn+0x76/0x320
>      process_one_work+0x59c/0xc50
> 
>     read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>      mod_memcg_state.part.0+0x66/0x460
>      uncharge_batch+0x17d/0x2d0
>      __mem_cgroup_uncharge+0x64/0x90
>      __folio_put+0x12f/0x220
>      anon_pipe_put_page+0x15e/0x170
>      anon_pipe_read+0x2b6/0x6c0
> 
>     value changed: 0x00000012 -> 0x00000014
> 
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
> 
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Michal Hocko <mhocko@suse.com>
Thanks!

> ---
>  include/linux/memcontrol.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 968789451035..e58506977552 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
>  
>  static inline bool memcg_is_dying(struct mem_cgroup *memcg)
>  {
> -	return memcg ? css_is_dying(&memcg->css) : false;
> +	/* lockless, callers must be able to cope with seeing CSS_DYING late */
> +	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
>  }
>  
>  static inline void mem_cgroup_protection(const struct mem_cgroup *root,
> 
> base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72
> -- 
> 2.56.1

-- 
Michal Hocko
SUSE Labs
