Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929396;
	b=ifRLcSJkbDWHAyOx+1sHnb1ietcF3WzHzGigBjYV2/3aK/ZsKcowidaeVY9zGtibkpTV
	 SJ5AYqwLvNXuQqNRcChraf02R2uxpJpE2ggtjE3GI5vipY46Np6XegXSYpntsIcLNVQfy
	 LrCn6NIN3Gk1f/5TnlyPfw/VLjPoPHWL2xf6gR19Ddbck41pxajFAm9DLAEwEAq47iEPU
	 0qaF1Jzp+EJ+Ks7izTgzJKPvgLOQ9J9cnvjseJf1GIhIwQ0JK3GvWyA1UOfqIGJeyL+h+
	 cRj2mtZKNLhGT0WK6E2+J81KRVXfP3qskZa3G0Vi8E75pHGXagElgPt5WGOsa/88ejw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
	b=uuXJL26DRTWR2wVnj/UQanxTlRob2LKLFFvaCee7306KVsTlNOo9+UqQDl7C3LPaueKI
	 OjK5mKGN6WX1sUtlrjjTl2BccCEkuEIRguj/dNPSCC9V89WQtdEQLVJrsD2lIIoDsn/ku
	 b/jKzmOsIDXpxLyWgub2sKXEum1bjpv5cRsDbfcR8YYcXJ8c6oCPcRQHYsgMLM+XNfzoN
	 0RsqnBbh1kby0FQk1lEBMl5pNnauYOy5uP+vX1xMOFW6z+Jh30QgWJ9StInaSHntFjK15
	 Xi+0CNgznGCWQubtgVw09JlofUaG+JN+RkCgnYPqR5GfiD7aRnFnV5HZnqdseRXJXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mGWt0Be+;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3005A606A327
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 05:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3005A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mGWt0Be+
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d07494b0so98806237b3.0
        for <cgroups@vger.kernel.org>; Sat, 28 Nov 2026 21:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929395; x=1796534195; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=mGWt0Be+ah338qt/qOVZAmCzV4dx2CZtYtMAP0/Uvp1F5hgWzVtZD/24mjrYMKWGMb
         6Sh3zILXEm75LJkwU0pfA2RGfqWCJMe30lW2adRCY6ep/F3K+aeMb0B6FROX/wZoTqMm
         mwLL8ITpuALmwjpmFfwuBRSO85rSb8VEV/quI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929395; x=1796534195;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=DF3DBxDTwnmLMTP/VK2HVxkRh8Vm0qYVh3xY5yhpIvgPJG94CW4keSeuaxELmejdvL
         NlVvtI0KBpjl+4nQNU08ii0VT58iYnZR7q3yqYrfMYi1pD+wT2s0hWAgouEMfV/I4cYm
         qrq4BZHEsZg5YFsGwq3He3JG4P+tICeHXJ8hQZGteHRbiBgN1QewkJUKsMHRELRC9+tY
         Su8CtMqUp3nmBASMwLyUvyi3kl1AA+roUnELoqbHt7lyKCSqsqlNhcL7jdn5hb5lmgvY
         wR4807QN/YSszBMYovZs+1gnZPdSLas4AJC3lsC3HovWdQLZ7YUz3UiHstbidUPrn9sB
         tdgQ==
X-Forwarded-Encrypted: i=1; AL+hErFysCiACMf4Un5q1f0SsLh7+x1nD+lNxCB31//D2ue9hJXQatJ1/fneEDfahf4u6JfSBzLiWEog@vger.kernel.org
X-Gm-Message-State: APuU4Z8+yppDn8gDyj13638oQxd7QvfNBg9JSiBALNeQgqTS7Ffe2Ucb
	yhbnkop3J9CJioGZ+2ymhxMfh4NbUyHgbFEIMEvC/mApsQvzpPv6SPkjnARnRaGbMsA=
X-Gm-Gg: AZFdTZfEiMVk8vy8mNTPirwSgEnTo+zbBFcFlNeKTAJZ6B2AYEaxiScl52mk8KU5EIe
	TvBrDZNvmOQfOT7ywD4r5mwdn/oZ8L0vuiEQG49MNld07SKZxt24yBhuE5+P0GhXZmDERCWKwMZ
	8l3Yc1Lip0HHwRgsrUp5k/Uj+CHD5Zoardm6l9EBT97Kohpe/MvL/JOvbekxj9rkMNFNd9GwSu5
	lYkht++aFDuI4OBUEfrpTyAEbdob208XxX4u8taNyILHMmq2qowTZjM2A5cSQFSR3irMqayXPtk
	86zbr47ElUVgZ3FlJAa0MLbIwfSPRd9vRxMUD+r3fAHGwHJx9vdgQL1sVFk+MZq6gwu6SUloBZK
	RfP3WMhTzOjW8IWuvYYQn//WcBxQBg7dK+pXvJPq3pqkVTsGcLY+lqk25rG8Ii+hjjDsZa74lgb
	4RQWWw41kZdej5A4++aW2KZKJhNMIheAPTSSmixBVyO56Rg9oRBRMYamRsE22SovvFzQeVMGN3W
	Lx/wovYXHhaDI7dYd8jSAsbPhtT/lUZdTh0xQC8MeZYGrh643xsyokFVotQNKcWNdnjCOPFiBMa
	WAUuaMPW1byhgOh7T/sSiqsNHDDVX32ymNxcWkHUald5D8p0hDL+r6ptV96G8b1D6q+U1OyWJ++
	eFo/TjXrRzzlB7vmNfwpJBk5lHeC9DKyWUCYXbTO9/h+5xFAUzVRGpqY8sg0VyrXtdU7RknEnia
	4krXbSBweT4AJPp0JGBiv6JBVwBbfHem3pFXerX09c0H1tVZB/W0DupH7+prmQDuTfsaXn7ALVP
	UuC5gcy4sxtXo4QRQXg2B4=
X-Received: by 2002:a05:690c:9986:b0:8b4:c8f1:666f with SMTP id 00721157ae682-8b52047a8a1mr106267807b3.17.1795929395170;
        Sat, 28 Nov 2026 21:16:35 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm114089737b3.37.2026.11.28.21.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:16:33 -0800 (PST)
Date: Sat, 28 Nov 2026 21:16:29 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org,
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org, Niklas Schnelle <schnelle@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev,
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-um@lists.infradead.org, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
	for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
Message-ID: <awu1LR649K_1PMrJ@chrisdown.name>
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

Hi Harry,

Harry Yoo (Meta) writes:
>While I tried to make sure the sweep is exhaustive, there can be a
>missing conversion. However that is not a correctness problem:
>the objects are just no longer charged to memcgs. Patch 13 adds
>VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
>missing conversion.

This series looks good, thank you. But in terms of documentation, I
think we are a little bit light on where the SLAB_MAY_ACCOUNT
requirement is written down. Right now it's only written next to
SLAB_MAY_ACCOUNT in slab.h, but with that it's likely that people
adding __GFP_ACCOUNT won't see it. Could you also perhaps put it in
the __GFP_ACCOUNT comment in gfp_types.h and in
Documentation/core-api/memory-allocation.rst, which both still describe
__GFP_ACCOUNT as enough on its own? The comment above kmem_cache_charge()
also still says that only KMALLOC_NORMAL objects are skipped, so that
could be fixed in patch 14 as well.

I wouldn't block on that, but it would be good to improve this. I've
looked through these and am happy with them, and have tested where
possible so you can add:

Reviewed-by: Chris Down <chris@chrisdown.name>

For patches 1, 13 and 14:

Tested-by: Chris Down <chris@chrisdown.name>

Chris
