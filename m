Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816251;
	b=NHAGOpmo8Ugz6BrnU6YY+oaG1qgXDlo0z/rykDL1Hu7aTREGx6kRNPCUvEZc9vdcYp7X
	 ewlI81ZBnx+F1fnACNch6aIPEGlxBpuMSys587uPHLYnO2LCgej/BGxdgSEji6LZFOVfk
	 v75kj8t+5/9bbJii0i+FbVubmHrCQ7yVLszCggJr9Rr3rHyJPFuLRiUyYin1HBsL/FQ1V
	 i/SkndTf8a+jiiUh2K3s/jZVqiwChVXrpXn5GJXR4/g2PbpwjqmlnnC+rimCMF5vTBTVb
	 4JZrskgXitN6J57m/WHJM9dAkSawC3sfehRcxa4VGM2SXSKVzQWe74xiA5Sxmdn/nTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=53TUK4zzVXxYIchIyUxVH/xedkguw/YNZquJ0FlfuPA=;
	b=UrwLGUpKPtFe7ct6iFRNwA/UJQl7y7TRFT8M2VPEb5HnA0mH6W8Gm4tnQ1mqvZPYsMtb
	 ULE0B5NVlrj7XTjK1KMBi0KqX2ItttV5HQM5f+AGkNuUg2BS5k+SXa2FLK3pyb8EKyKW/
	 zUw1auVuz4d/PRZ5+1kzs7N2U+heguQmd0XbbBJ2pNKvnNq16AdViOFIOygUqx/rN1++B
	 3tcMdZrOtFE10xtyBHAR3TU9YJN+LcmeXLtiuUbhPLmCjEkvsCX8vP0b8a+kvVXc7oRtS
	 90YnJ0/9PuNnvhEMcoICqSGy/H3fOo0MKiSvzt0GqnfrQQMFaTCq50qA0sxoUUzBWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wC5y3Uar;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6711C606A33B
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 11:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6711C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wC5y3Uar
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so607337b3a.3
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 03:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816251; x=1797421051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53TUK4zzVXxYIchIyUxVH/xedkguw/YNZquJ0FlfuPA=;
        b=wC5y3Uar8gLq3Yeq/2YtLRMVq8rV2NPwCizjXsWNcgW5BDjUgrdX6Ywjuv+0DHi6/e
         8lrjQbwqfA4kbr0TupRBO3yMz5lU7j67Nz/+/plUzbiSuEmEzWnlb96k/0/eQGcmyoAc
         xjHngXHQae0ZOKozpQCudVIIpXIOv/qabiujd9mqS93YJZKGiRopRfupLQZWseK5Jtuu
         O2vZEPVA8fNc7KMJAzgyKTXh9psl7NM2E7fXSDFer1vdApTGKy0FZg3yXEGdo+irGLwG
         PjQeqTSDokIKy6EP8y167MIWfA/YtAOjayMwB+BSTwQMUEYvdRo4XaExkZjdLGdAH1WY
         qXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816251; x=1797421051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53TUK4zzVXxYIchIyUxVH/xedkguw/YNZquJ0FlfuPA=;
        b=j0WsQ6xg/jmdbHmzz5SBfTbFiVlUA4aZs1KyflKg5Je3d+O07oLvh4P3G1BdqnY341
         kBukruYQvY9EDf/IkexD+TRPn2fsRYQY6YNeTsbSm4qtRxPZBWUn1DNDTmHOwbnxCtAe
         GwvXraCw8Fkane5F/7vk7cCh/NNbRaueRaKb+1pBAiYsIIUGGU4QS+cK/AOHYCueLTw9
         qgjednSWVbAdaBK1PO+6he9/5IiYMWMPImHGc/eEhE2Ky/griFxlwh6MFZJbF5vZ8SbO
         y3qv+YdLHE8szgEP89lNqW4mjYtZR4xXkZCaKWzL3PCdun7Wkv5yddZ2wLWPNjLK3qkU
         Tn9Q==
X-Forwarded-Encrypted: i=1; AL+hErG1tBqm+FOXs3pFDKVJQse4xcVZ65rxzDKIX2muDMmgECXjqh92yt2uUgOPhmMfXWI0M8TqAFn4@vger.kernel.org
X-Gm-Message-State: AB4q+uHP9Llv/AKhE3iak5rggBxbBrIFgwnaV+8fQM4EDrMDOllwfeEq
	SjB/JbTYhXYfMutpr3x4MjzG+Tpb6Dbx/ngPIURqSiNMDXGFtHV990AG
X-Gm-Gg: AZFdTZcNeWBDxbGuWxzsmRtjWc0x+mS1tp+Z/ETdPyIIDvbDrnIkQVwUlVITGUQxJOv
	NBgo4gmEYiYwNfiB53XWghdco5haIlE36FgoF7lhbpcLpht+bZlTn0aP/ZJrWO8qQWyYiGTqOfw
	4zOW8B3DgzNhO94iVUT5FaApxGswnY/MyP/Nis1T6bS4BG5RfgdeklQCkA06IKs8FOMbAm73T9C
	WM6/1+7tJV0v3Ak16bchY6JTSMADLwnTAQIMSQDmVzNFRkuh868n/p4f29ZrjTafCUL2TtjWhTV
	yPDpTxZlw0XnA9ZfK1UgcT3zngBrxSO3t175Bq1vb2a3sf/1YvWzDVAKGKvPxDeg8RgFOQY2Zgr
	p5z6sq3Raxv5wUEAtuXt9urGLPtUgTxTpHUt2Bmh3PjtVOEk++Og8iVawnuJu8rOfZ4Rb9e+EUQ
	2re45WQylW0RhZCB9UuP9ImILsf64gfVbg2zEUpUMchA4yyBfL97FJesEllCgNQCFdyjs0ObJrd
	XZOv5pQL70MnXf/8NA39zR7Fxk8Vb8+64bHcE7RnjKAFT63abPGqaUtXUNQZYhWDOSzbLrEjIRZ
	bOVTwDYvtni/WS5S++DDPwYiBHyCvBjxew5DVEamx0tRJh1F8ggLCQneAohnvxmRSBXXkaK2XLE
	xFUEgqg==
X-Received: by 2002:a05:6a00:2e23:b0:8e2:80ca:5333 with SMTP id d2e1a72fcca58-8e4fb9a4f62mr3030419b3a.31.1796816250672;
        Wed, 09 Dec 2026 03:37:30 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb9a5391sm1551862b3a.29.2026.12.09.03.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:37:30 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: daejun7.park@samsung.com,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Wilcox <willy@infradead.org>,
	Zi Yan <ziy@nvidia.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 20:37:16 +0900
Message-ID: <20261209113716.8-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com> <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 10:29:16AM +0100, David Hildenbrand (Arm) wrote:
> On 12/9/26 03:08, Daejun Park via B4 Relay wrote:
[...]
> > A PageTail() recheck after the load misses a page that becomes a tail
> > and stops being one in between. Instead, decode the loaded value in both
> > readers with memcg_data_lockless_objcg(). It returns NULL for every
> > value _nr_pages can take. On 64-bit big endian it also returns NULL for
> > an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
> > folios charged to that objcg then read as uncharged.
>
> Why not simply trylock the folio and avoid all that?

Thanks. A trylock alone cannot close this race. The race is a free
page being allocated as part of a new large folio, and without a
reference a trylock does not stop that allocation. It would also set
PG_locked on a free page, a flag the allocator expects to be clear.

With a reference taken first, as Lance points out, folio_try_get()
fails on charged large kmalloc pages. They stay frozen at refcount
zero, so /proc/kpagecgroup would report them as uncharged. v3 checks
the loaded value instead, which needs no reference.

Best regards,
Daejun
