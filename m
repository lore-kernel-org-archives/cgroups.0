Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999118;
	b=CXR6tmOB4yq8SVVoEQ6tVp5Izw4BqrBz0VUU1vcS8NQzWJQcWsTB97hqnMWOy7sJnqRs
	 zmSjaJM6uwXKZrhlFDuC/dDfTXmjcfCGJa3uU9esOKv7cB4qfP14yoaN9UQwouFdbLwgT
	 te2297vFNQ6WrAx8cIREY0CV+SRUDs/H8zGw0MGyAgOVGx2cpAQV2tqBTRzno5YdciOOe
	 HAx6ZqbQvXq3bfq9IHIp/85KPYMHh/XdwIsipEWrCEu4JN9ZksCB+H+9J0e8w05KhPtvz
	 oXKEN8UJGgeZdVeHpROG4VwCaTwym2PsreccEYnmBH7op8/m5tgqwnKKaCce+O+69cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BIVYV0qtyNGaSj/2lKB30ddrTDpFUcAj2/3+znZ6jw0=;
	b=JQh0BBgyOMkocWZKRgLVFZXIoHNMqdGx4CaWB11ibkOkzTuFMcL/TfTBzVr+Cov8qiPO
	 13Tcg7Vz9b5IyDU5wBHR40UxZFUVVttvD8vH05RRQGvYCXjL+Gb4LwgdcQOQRaaFi6Jom
	 WFfSRutHRuFeOWkH6Epg5uLU7VbrWbRPqCwyz8a4kTFk9sRCudJbsyd6qwghKXmxLo7dA
	 X90AWP+4KJ3/eEYe08WtdtWGiOUSmBlnq67X/6y4IMSfYYPiXeQzRlkpVpYz/dVTAbrGm
	 7510SZ6DMr1dvdNMppOha6i3Zw7EYJxq6NeIljs0pgyxrig44ZOH7QnQUZ6XaQlHDSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weRqqDYK;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AD6606A325
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 14:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AD6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weRqqDYK
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862bb0a189aso406312a34.1
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 06:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999117; x=1797603917; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BIVYV0qtyNGaSj/2lKB30ddrTDpFUcAj2/3+znZ6jw0=;
        b=weRqqDYKRiVmIN58eqfs3jGOjmyY1C91jHfMPCr4SGt5tQcsPFsMnZ4xL666KMlafw
         QDQUwxv0Llo7E9hRJDSNtWCuiu70G9HH2iOhB27u99+JKZGQASkSEHMTDygnej+7vTKt
         V+JV+JilDCjzpxY+s0cAcW3SBA+EEnSlhIxf3zJnGEp2ovBWJbhubOZRsd/XRvFhpyYw
         eoQGOoOj8kffSQuAfORBqGsSWa57TbRKiV0YnWMLClf1SgEKnEZ5ybDI3RovhwxtIuv6
         0X0UXwS6h1vAztxnl/PXUAK7F+2LSiUJZ0UCeXkkoGanz512dNP+PKfO3SQv4XtNiPoY
         mXMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999117; x=1797603917;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIVYV0qtyNGaSj/2lKB30ddrTDpFUcAj2/3+znZ6jw0=;
        b=H5x4+0C1CzcHSyFHcHqe/WN2mFwkUXi+hN6kCXknaL6JE66oj0qRMULJhQZb1U8t4a
         qTWWwRGQkEpUpLiEpumsrQilpuYLy0/O2s++Ton/O8RWE4srJ6KJUsWKBJjMmyz547Sv
         MTU3/6XONGKCV7dop8XUAi9oqoj5APG51c+gqcWmQkoDf85RsfZEvjDEehwqn6aOPz7I
         eScSSq6kLg4Lt20p2VUDgaZvUUzu786k9kan4UYlBv8RHoO1CZJoXnVM5NbGwhYKX4Aj
         itflquOAV/esAcCMCJk2brcqW6Misx+ZVQOn5taq1S6o/WbnQYaeQ9Rx0MjCMZVv8lbq
         SvTw==
X-Forwarded-Encrypted: i=1; AL+hErHT9PoIQ1d268q83eaJx9FXa8SiTI8IMkAJzW3jv7zktGU2RKeOJoHAJEv9bKqihRYDE/GfiU79@vger.kernel.org
X-Gm-Message-State: APuU4Z8mXJ29ZILC2smZ0vLDe9nhIgGcltepZnNQIG+e7cLOQaHvegXC
	dGRv6HHcei1cbyTKkwAYYmVVY1dik+JGCxWUH3a0T2WmgNUwV7GORCAw
X-Gm-Gg: AZFdTZfq3MHEgOsG6BlCohouwVNa83n5jB5NSKGzueYUfIrFyKmmZQoEv/vlsOnQT+C
	2ezou1Fah+5o9aTciBpr9i3m1EKuLA27LNOvse99wty3P0K1g6RV9gSOLPha7NdJ7E0akuO16GY
	uSvGolx9Fn2nGLJew/MeiNqtOt5bx+kGMan46Hyl70qBDRtwHBJJCdKq+WyRCFve/I9tbkfQgWU
	+jtLCcEQK09ThwaxrVhlwLIq+rLPz4dazm6rb0/RkRc2x+9tam/CAg18Zr/qUlmpCq4v0gaGjsB
	sr86DN/06ipg6AM322meaYh79UXlC4XpE1q5fX2m9MoEZ4CN+e6q00aveBQztUXh3fkkhvja85J
	FaSSIl64L44ZDc31naCblHFZWMvYiFc++iFtuooUc7cn5X7R4i9a4vQMpQMsoWQ7gEAz1ImeBjz
	2s9zGpthzkqJNhknnlWbdrfJ+FIIKuoq5Amcsyq7y+BGcs9yrHUdgK9wl25Cru32RKgKXFl+Nlp
	WYGWafBFM2xSnNU5p0YPYAc1wqVvi8kzYV0+rBrRrWIGdVe/6XZfb1tM1fz3EBwbPVKVHtWtMby
	S6UtQR1KjZxOYN1qAwEcST5ZmykbuVck5yemMB3KBeqSvazXfBKk9QMxNlplEuA9t9R83v12QcD
	1nrNwbQ==
X-Received: by 2002:a05:6830:3150:b0:862:a391:3261 with SMTP id 46e09a7af769-8645bef95d7mr3520102a34.8.1796999116802;
        Fri, 11 Dec 2026 06:25:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:16::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d577a5sm1626368a34.17.2026.12.11.06.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:25:16 -0800 (PST)
Date: Fri, 11 Dec 2026 06:25:15 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 5/7] mm/memcontrol: move memory stock to page
 counters
Message-ID: <20261211142453.3155944-19-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
 <axuImGBdCaML7BMY@chrisdown.name>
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
In-Reply-To: <axuImGBdCaML7BMY@chrisdown.name>

On Fri, Dec 11, 2026 at 12:22:32AM -0500, Chris Down wrote:
> Hi Joshua,
> 
> Joshua Hahn writes:
> >+	/*
> >+	 * With separate stocks, raw memory can exceed raw memsw, so memory can
> >+	 * fail first even when equal limits leave no room for swap. Don't swap
> >+	 * in that case, as if memsw had failed.
> >+	 */
> >+	if (READ_ONCE(memcg->memory.max) >= READ_ONCE(memcg->memsw.max))
> >+		return 0;
> 
> Not that we care much about cgroup v1 any more, but this is another user
> visible v1 change from the separate stocks, so it's probably worth
> mentioning in the commit message next to the usage_in_bytes one.

Hey Chris, that makes sense. I'll note this in the next version!

> But other than that looks good to me, so:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>

Thanks a lot for the review!! : -)

> Thanks!
> 
> Chris
