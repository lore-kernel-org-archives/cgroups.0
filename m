Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966560;
	b=rIXb3XnuuqPkwZf3eO/WRfFNWgXTu4bBvn5kNKoKCCgg5gH2+MyordZLI9nTgVtEu4dI
	 KZXEtLDDfWQlCF4ba+W1X8PpBCTl3n/jWX8UnkpTsHSrxHnqt0qVb4bIg6DuFQNqBSIu4
	 cattdtMmICyIaxjcENzjZ76QNH/lhA/YT+ygO4+ZnGIz25c2E2J3W9NO4y/pzxeJaN+nA
	 1KfgKY+YiSbrcNTHsoVzgAFuy+6eA87Gbg5Hrhc1rYDW2n4dbLIWhzJ8u1ABx54nwoh8K
	 Ejos8cfeMAla7TfLf173KObSvsKO82L6kimElbmxC6LnZDStvgiooGbHToV8zeLrnTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=lku2NV491hD0ac93EsqqeUSOPZ8VHF0w0+rKgMfc9Ek=;
	b=vPiDkZwvS/LdEUE31k+ZxFnvE/7zq/AnoIDPSzP2FkIkZ7iXjXW/QAi+V+t6p7ZrtmCe
	 xEWy751AKzmfv8H6l44Hc7Mjvk65Gk7qamUh8ll/Ik3ueFv4RQ5j8knb+OPz3/3sqT9mL
	 nXeFb+W6OGGNUeVIZMNt0BNPeD8UvvqCY3s/3fPi5XnR2/8CAKzaR/6b8YcsFXuDv9prh
	 jCGX+n0ZYBjTzt6SW+0hHqEO+TVhzFKmOtdoNz9lq6EiLIzS7v1wVCyYXMMfudm7+4wF0
	 q98/1jnF3pIi25S1tBry2HSvJSAeDGMUW3NRnrCW9bmuju1zL0lfHbi66CdonRNHdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jD1QuF5V;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A1B606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 05:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jD1QuF5V
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5f67966adso4504217b3.3
        for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 21:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796966559; x=1797571359; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lku2NV491hD0ac93EsqqeUSOPZ8VHF0w0+rKgMfc9Ek=;
        b=jD1QuF5VABg6rc76Aa7GsuwBwB0Vi49f1BLOAXj3zLH90+mgrykW4KpnhaxZPm5wug
         6QlKjXtHYNjlD8MmT2ArgcpROfRwyAFhwUiQOXG06h7MK+niqU9rOSX3368il4O1PMhu
         TduLMSVQyWDvECNOksrvOriG8QKYq7OtAM+sg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966559; x=1797571359;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lku2NV491hD0ac93EsqqeUSOPZ8VHF0w0+rKgMfc9Ek=;
        b=jNhsKYsyFvACa1ufJyznpFxTl1wEHAprOiZu6BpY8zx2bX02mGA7aLyJYOg64TWIGK
         VMCm2RsCQ7bF5Dpd3GySoQo5PP9/Sy+YnzxexGY/ka26wHlqeVg9ZngTVwFHQkocm05x
         le++1CXRDH8Q69sG3mhMAdBigQnseIGTD62IyTrFmMK0V4J8qebg8CMH6uS0MvNjy6lE
         7nyw2O8Kt+AZjJaTPMsBn/iR4RTzpGN/HpXQ0Gasp8HUVO5+1Z75VLi5YxDBlxhVkzcP
         yws1Nb3zoQ5fxocFvHYav0YndhlxHqiOrYMXLkYG3mpQEaHnESLtWb5c3H5+z80KP1Qq
         FILQ==
X-Forwarded-Encrypted: i=1; AL+hErFU/1Zxu0Dr0UB2vkLCs8ZslCmstcCKJV+3n/x8+7np3rvyQxS1FNdI24hRZM2soH0c7ZYNDeUz@vger.kernel.org
X-Gm-Message-State: APuU4Z8fMBeqZRj8YFoyhaZuOQZDn949zXZfPZSktYK3mS0a+oiVd3QK
	uADIVFTMa+V5XrIwFmWEwGOGxZtHBIVeITd2qHHBf7cbFhITBfy5EeQ1yzDKsJrtM28=
X-Gm-Gg: AZFdTZc76glP5d9tQD837WMkJb9A5zd/N+bvCh+HeBsPwMV1M52UpGnRRWSkzsX2SK4
	oHPamG1pWXum95Osk9gDE75noFH4bVxRVwpdbqK3LAZkL6qUr4WzOCJ+E2BCP2fY/ZD9jytR3Mj
	YTEKBfvj/E0o7KGHUZ7z38ZmyQQkIF8PmSWTXacfM0/uBNoPjHWkMXPvvpWThAkTKzXmg/odGjY
	0BBvTRNYNhd6Cm0JKhAiT7RvE9FZ03R0xMiNS45KYlqm7CLeEMqceVWfoMHXTwDx+xuiwOGl1ir
	RiTGO9Y3AQtnw6CVMyeeMt5LnEVma7pu8BON+k6guwUC/j11L26ydAeVhQjpoXWW+QsqdGuVZL1
	w/w/YTs/DGz/ch617DuK4KzqesQAbEm9RTAnCBRfkv12RXScOh2b8msa+AnJ2N8R+FzBwQksWUS
	z813ZaplIcy8RIG+kKGIij5daQUsAKB/w2ruFFjeKIQUNQ++AqaAsoH8MkATY76YL2iyjOuejjC
	tyQjPnHhrmA+bIcPEMSPYW7exfXpZHtlz56bVoqocssJkb9fYZ2xx2JZApncpQd/EqfAqOUK5kj
	jL4R5cfVmNk3uBwUtPy9gU04S6dJ7AWiiKcBTPjOyPGLFXrr/soOTYfAKVsKRS4e/HBaoag0Vex
	ASdegTt9ZcdMSOhmPc+DVOh/qUA/ZSD1jLS5TxP9T6AWMe/WWFjbeceZNMX5xuT5gLQPM7STWWJ
	Wtt2Jrqhud8uAoEtoTsFxTLMq2cQSWeSQlmbPYt8NgnmGgzZapB2R3pXhFFVn+HtV/JxriOeJn7
	GmWvjTcOlqYJBMnjxU=
X-Received: by 2002:a05:690c:e28d:20b0:8b4:b5e4:e776 with SMTP id 00721157ae682-8b75eafed5fmr6000957b3.51.1796966559027;
        Thu, 10 Dec 2026 21:22:39 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea6053csm6206637b3.2.2026.12.10.21.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:22:37 -0800 (PST)
Date: Fri, 11 Dec 2026 00:22:35 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>,
 Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, Balbir Singh <balbirs@nvidia.com>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to
 leaf cgroups on v2
In-Reply-To: <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
Message-ID: <axuIm4UC2XZLBcc0@chrisdown.name>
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

Thanks, this looks cracking. I tested the semantics under KASAN and lockdep
and all looks good.

As such feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
