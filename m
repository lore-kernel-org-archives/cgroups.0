Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393011;
	b=0X+vJFExgyIugSiqLTkvVGci6/YVjfgrn4KJWOLvOQRXMcii6X+w/TK7LsUK7jsB0tE6
	 RnRLf+QTfCxNa5x0KsKU6wliDJWSW7cbCwfMJIc0uRozP14HLGJ2P4zjWl2lwLdNSI38K
	 xcVkRzQaawAJDyx68FnQPot/WskaYQlxyrwLrVMvLPauJrGuReSbuMGWs69j5ZuwfjgL3
	 Qo351sQww9CntpLkYfoPk2rYg3ujOhtKpw9ALq8LZ7zmoCKurqvPpl6paBcLS7T+ahLtD
	 Sgn5FoW0v4SSaHCFXi4iO7tCUpkWCpyNGYpaP6zCpgNayi4seTlC/Pn/eLLssam+onw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9GssfkuMGb4wrhpEbEwLqAB/nsLgsTHBOULzF6uGB00=;
	b=XBIWaTRc+mTq31Y7Cf0VeqZ49JmjC0JvHYOjzq1n2hA3rJkJ44+esQa3wcw0UWdPWdvV
	 jM0ydddDoE+UPOwpoGqSUEP4CrPIUz74u4/K5hSrRiggW8HzkfeQbISarsWOvMM8ilaAE
	 zgqCmhN9VHpXjO0OZssZsUlcB4MYmPOH8jt5dttrmN3Ea8iTHlKSrR8Fl48V+bK3K4ntc
	 Ht7/Z0qbrfWoqBLtronPeP4I+BNIfuzwzknNwcdaTPSQgp1qv5fqF+Bh/wjApf0P1Nb3T
	 R4R0kukuwq6Di/r3hi0+OFYqOWIwhoyfKj/93uZosaJgtVLJgVXqvr5FpuzUkFWcAbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=AAqkuqKA;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78589606A32D
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 14:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78589606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=AAqkuqKA
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b0dba37a7fso5666897b3.0
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 06:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796393009; x=1796997809; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9GssfkuMGb4wrhpEbEwLqAB/nsLgsTHBOULzF6uGB00=;
        b=AAqkuqKAVua68qcTTnoAx76uv/8hzO8qnKbpJ1kEsZNoJ0i7cOsfCwf+sg9y/R+YxW
         jFw3rnP0XFWJbmwgyP9TSBG2pu7Lykl21ZqmWD9n32ud7NXQGdVOuJ6zrQuTEahTbFo3
         WwWcyOzTVK7P7C3Trl0gKXltdxVo6JVhagPUhfk/F5UJeuo29yT+uWpjbr0NuJh+zHop
         iybpbNAcF4H6phSvdfbW4OtIluq/+1C9OKFJDiP2t4lsGk7W5O1M4SpZQPfPzeGBevY8
         01gZNc3ZZcNSuGp39CTEEhi2/Eps6VOKOmrTSi8ww2Ivohu85z7UGts/cWFEP7vvcehI
         Mh+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393009; x=1796997809;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9GssfkuMGb4wrhpEbEwLqAB/nsLgsTHBOULzF6uGB00=;
        b=nDkvQaDxL6RiQLqX1R8OaYFtWeC6Y/fo9atPIWhDm0lnud2iZAjTC6flnUkPzt8z+H
         tKQ8l2mmcHZysHILuffOU2bp4ku7VGdPUsuP4NpESQjco8TOhWssvjv4BZJdvISOpP9k
         Fv8eXdwsfKLk+PBKNvSQU0rz6WwGbfSiGjVDFVUkKbtY3dl5hlmyqbtU+A+80ZNx7T/W
         ap40XZ7GlGynMwS/oTu3U2b5Ln287PUSRZQeznlDUdo94DN9rZtqSNms7i63b7RmPQMl
         P7uR6QmEHdQscHgB7Cm7ZL9qs0JZe+0p4Dr9Wmzubvpj/33bXP8B/Pb2hhgZg57XMqEj
         xV8A==
X-Forwarded-Encrypted: i=1; AL+hErG6b4eo9X5gcoISm3K7jNHBR6Ie3HyNFahXYR5G07+xSFDXn64bSSj6sVrYXYUNnqIC7BbYuedW@vger.kernel.org
X-Gm-Message-State: AB4q+uEP4OG6JA2mkK8r64Ule0RVxgyinpCXIRQxfAf+b2sMtL38sOZ4
	/aJC4cI9fLXp0AQj80MPeaFRKf1o4gzsdmwux+gOnv4QSG956y60iH6ri8BDmzxke8Q=
X-Gm-Gg: AZFdTZfiN4U29uV5N8yfVELJo9tlHEGAzjoWtVBfj/UmP6PxMVEmyAduu+AzFNmA2rY
	lDmD91hAuglEsx6iDQ40TcCUZdDtw9GFMbO+bb5P2qt4UcFOVySfStMnypYZfrAxv+OM+YYxRPU
	QCmBgH5SMdTg7MgEATyCjv/+mlyIoIoKZoJTw5ik3O3IkytnD57uXCCP54CjfvHD1p1+VwMvSHo
	yQ0hhi3Y8qldNZ8cxDIGbDHe9V/ukhS2yjnJjES7qlFa6HdW/4kDFNfnr1mPSjSXtFE8+06O7RJ
	04C4TIonz/kD6izPS5tp2sdeD21fALRtkinCW1VV3c46HLj+1a6KmZaggPyrrWnGEqwVN1ldCwN
	KqvzQO+KQII12P2LGZGjndwFfiJ04kxtTddVkwDhiejSktWPmNtOxF0pzwAAAORwDAov9O5Gqtb
	GZe8jz+VjajPCQ0rPaw/tqRVAdRTHTQn5ZuJBSsPcsQim25yNYw/UI+iVZbf1PxfK0Menqnvrbq
	8btyEk0EEiZ0A6KAmkqBL72il5YIJEpU7L+/aBo0/+Cy9xhJJD4sbgDmbD230N6ZG5ZrqExRnro
	PXlenqFGKI5CC5ptXfiTaV0NdA==
X-Received: by 2002:a05:690c:6806:b0:8b2:ff8c:63b5 with SMTP id 00721157ae682-8b660d78611mr9145397b3.46.1796393009344;
        Fri, 04 Dec 2026 06:03:29 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660869004sm9808797b3.10.2026.12.04.06.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:03:28 -0800 (PST)
Date: Fri, 4 Dec 2026 09:03:28 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>, zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Hui Zhu <zhuhui@kylinos.cn>, stable@vger.kernel.org,
	Song Hu <husong@kylinos.cn>
Subject: Re: [PATCH v2 2/2] mm: memcg: fix memory.high throttle lost to u64
 overflow
Message-ID: <axLIMApn3qztLsYo@cmpxchg.org>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
 <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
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
In-Reply-To: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>

On Fri, Dec 04, 2026 at 03:18:20PM +0800, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> calculate_high_delay() squares max_overage and scales it by HZ in u64.
> max_overage is the ratio ((usage - high) << 20) / high, and memory.high has
> no lower bound, so the product wraps once a cgroup is about 130x over its
> limit (at HZ=1000). The wrapped value is arbitrary and can be exactly zero:
> with memory.high set to one page and usage at 2049 pages, max_overage is
> 2^31, the product wraps to zero and the penalty comes out 0 jiffies instead
> of the 2 seconds the formula calls for. The caller then takes its
> "penalty_jiffies <= HZ / 100" exit, skipping both the throttle and the
> reclaim retry loop.
> 
> Use check_mul_overflow() for the two multiplications and return
> MEMCG_MAX_HIGH_DELAY_JIFFIES when either of them wraps. An overflow means
> the exact product is at least 2^64, so the delay is past its cap even when
> nr_pages is a single page, and the caller clamps to the same value anyway.
> 
> Song Hu reported this and proposed check_mul_overflow(). Zhang Jiao posted
> an earlier fix using an overage cap; per Johannes Weiner's review this
> version uses check_mul_overflow() instead.
> 
> Fixes: 0e4b01df8659 ("mm, memcg: throttle allocators when failing reclaim over memory.high")
> Link: https://lore.kernel.org/all/20260818012115.65838-1-husong@kylinos.cn/
> Link: https://lore.kernel.org/all/20261029073857.974-1-zhangjiao2@cmss.chinamobile.com/
> Cc: stable@vger.kernel.org
> Co-developed-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Song Hu <husong@kylinos.cn>
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>

Andrew, could you please pick those for 7.4 still?
