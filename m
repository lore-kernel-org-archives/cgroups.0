Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778614;
	b=FJ9ANk/xjzcBtfzrnAA6H5Thz4ON7/a0mE9OIeYBEVDXoqAu3vOjpgEt61MgJUbRnA4t
	 12g5Dt1WEKiO0MhXrFuU9tgVDxikGKxkVGnZDoO0RVWbAyQjG3nWdfUpxbZw7OEQVydX/
	 JanXNjBINikxIieHKfvpr7FbXrxPyhfY0qFX/isnoscJ8Wf/bptZDp2g+fpXNAJkPz2nI
	 x+ZZXIf9afa7zl1BGHU1iasIEVbJj9nFmnKkbhtgLeOMuT3/EtuHekfV1ULFh3HjeVPxk
	 lP4SlZsBQCT3VC9ETmgpWG2eUbtRh9LQTY3GfF4mDb3zs0zRyraukOuQjikLDqJ6R9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
	b=VGBw+19Pgnx0gu4+6F6vdhHmpkZYbjJa8LdkEILQlDGR5sGf/2wTeRQiC7eRcOtnUiuZ
	 blrHBHK+O6Brg9K/Fq75gzrSAiIsX0CXafoGm00ZzdE7hEdYXeUGNxJAvCW0PVr6Qz5Cq
	 EX1/4wDIojLw3qeF8oXFgfYlzx75UjqyprRIvDuJQbuOloXhgQE2TnAJcpeMzkDrXdMqM
	 eZQtsUYTR4jk+tlhg5kzM9fsfDzTNeynNq773WxystHTZFgs2faFJ4GA4qCkX6sHHLgCq
	 wZC/DGfXENbCzYbSlFOE86d9xK7fnYy+m0M1+O5m2ONBYhAAfwsUEm/WNd7hgyf2cGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CFXv7+WL;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A7D606A6AB
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 01:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A7D606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CFXv7+WL
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d543b6b6so3045727b3.3
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 17:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778613; x=1797383413; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
        b=CFXv7+WLbhnEQzzEvTwIXz5UJU9vAbzL9i6EJOhJ3Iw0PnhKpB/2YPU3hju0d1tuY4
         msEt65mVfrTadm/qbgIaHdgCHtTdFYZyj+e7rn30c8v35E0gN+6MlLVpyevQ8gk2fT9T
         s2QKOU0W2neo4RRFv+L6pS22GQh4alnWrAWUs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778613; x=1797383413;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
        b=oeJV3JkU8JtaAvXpgI/MMGrTO+IzwbfWAU0bQTQc06IfOhGRdbtF3YgDlwOOYLf0gU
         zhZnAlWI1Zw5Hv75K3PPAQ5V0ZZ/mnvRkMpMhaUFk6wjIl91U90bgsvlzWbS6P1jhDZJ
         caOe57FRKuePRaT7FA3vR7GlB+JkWGnUWkr7qMWfeUeMk9xnKiyaoaF5oZIPYdXGrVxR
         kv3dnbhjcaJiiAQa8pFIBfT6h6AFEeHCM/yh+rtEq+M5ScnjKu3n34gJjjtp/B2deTQZ
         ShFWaHAxD+sLJMc/5c+hwNHISAyJ+iUR9qPP4+kSSaVk9aFa0xZj8eb6xmE0dwo+qBmR
         +42Q==
X-Forwarded-Encrypted: i=1; AL+hErFEcENs4NFi8cm6Lo109t7y/zPClzMLxDA35B6aUyAgS7v25Ne3K4rArK1Tq3ljtpSD8ZPrQdV6@vger.kernel.org
X-Gm-Message-State: AB4q+uF/0odQraSMleNRdsXZurMynC+MrRM+n75J+p9EfTno0XTfa4D7
	qNrZKsw0aU2+cP506az+aFzzjSYv+FMZ412JgO8DU7g0w2sucV8u1RwPIFlEsKg9eIY=
X-Gm-Gg: AZFdTZedufUj9G9sZm4Zv6RustOttYIqEyYHBrRagAGyKCaVytUEmbsrxCk2dWKWgim
	u0m7Mkw+WjWH9No/P+yUgxW/+30wlRFJARqLa0+iul/BbGDwrk3tjCYXFHsPDz57yHDYTt/tqjj
	clj+T989gmSFR9AifP93UpxQgpdnRmqBjljJWEQP6dqkUwCT+pAdjPWm2vE6PdlJKsLF3vaR3HX
	T37RlUxDyp2e8xf4E/hwVhveBEw8SdNaY6T6qL6B/SyLLFjZ4bYPq2/c8Ji/0xfyo/yiK3IaPUS
	wkaCM3EkGNesceHaaJfAADahJ+rhOfpg9D7OEg1fVPlcFsNmhbJJGDGcVX5CsxP3921MeM68Cac
	2URxAhHsYKmMUlt5fvUsY9TOADd/8gJvKlLHbPgLxIyi9fIPDzyJ7WS6A9w+F6/IIUcctWFjh8Y
	nlc19bxQogpxOIQgHXoFxExkznm6jWZu15z9lIvuRKgy8GQaE6yPR5QRPG/aUCL8xCLlM9mhKWO
	/m0PhKuCrxAtYWAD9EHPUl78HJ1stAkbwfDny1Gyc+0y0+mIDlSSzzG8C8ZoJV9pHQ/gNzcADyM
	TX9iij0mNta1YMvljj3Eug5zk1/uoAWzOELj8r3dYy6rKdEZ18aMIJICuEtyjPXxk+lrOR5WbAo
	E1wvU+iIwNj+p9BRwuZh5ZbT1i/A9aWW33tZyAN8MaIuqd207p0pfwb23Ok69Bwon+tsQVz0Z+O
	xlxkM8kGktGQvvDzBRyYP0vQkN1ldy0HPLafS2pJJjNPu/hmzxFMiQglHGry+g3cwsozWOzCjfU
	9YdHzFg60muoMd6+qs=
X-Received: by 2002:a05:690c:e3c5:b0:8b4:c469:bfcc with SMTP id 00721157ae682-8b735b26885mr3593757b3.65.1796778612939;
        Tue, 08 Dec 2026 17:10:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm3589177b3.37.2026.12.08.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:12 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
In-Reply-To: <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
 <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
Message-ID: <axiqcjNaRWZNe49Z@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Joshua,

Joshua Hahn writes:
>I also took a look at the history to see why we even had nr_kmem in the
>first place then. It seems like it comes from 5e8d35f849b1 ("mm:
>memcontrol: teach uncharge_list to deal with kmem pages"), and at that
>point page tables were batch-freed throgh release_pages() and could be
>batch uncharged.

Thanks for digging that up, and for the review!

>I left a comment on the Sashiko review, I think this is fine too.

Thanks, I agree with what you wrote there.

(For anyone following along, slab already behaves this way anyway. If I
free 100000 kmalloc-256 objects after removing the top-level cgroup they
were charged to, the root's counter keeps their pages, so there's nothing
new here.)

Thanks again for the review!

Chris
