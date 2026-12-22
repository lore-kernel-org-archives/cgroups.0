Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971815;
	b=hmmJP7h9v2x3ErNmL5hGjwnASMmXmtFIejSEvmESbiNdqremn2plsLW5LdBxAczWzp5/
	 4RkhuBpa4+YGpPNFTigLGPbQfAhdEcMreDmNi563v7U+wH7sM6D6g/PdSda8xM/lwNbme
	 oJNmicgjy+TW98xkzpfgX2dJtXLgi25oNAD2NVGvnx1rd1+lU47quQ6Zoj8BVlmuPnqc8
	 AANf6cFezYYBhFNtwvHtz1vuXbdVfiS00Jqk5C/+KL5MmTaI1SIf4dHAKLiVy9pNaWwm0
	 FpTSt7PbDX/J9yacmtoExxXSOl7KjxSYt7BQO/JK8jEbIxQMKbtMzRR32YPUREgTAkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971815;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X0/HGGwvEY4OMJZvV0aXVtQ5pZYdFXSbRH/s0R5apNo=;
	b=MvQ2s9gWu9m6Fp2VhbbRVrNYKai/gPnakUg8w3SE++lNcdnIxi16oI8+BFoBwz+ima6z
	 YnagCOX/grOyDTA5MsXYwyqLRkiWzcIOP+2oX+FpOwvdKsdhqBid3j3cZzfs7/7QJkLhF
	 v1wxunuJUoY5u6G+qXNRh3jMYMRdoMkHZ1tgLOSU7JlMBFuOD6DPIsURqkfJsOVDY2aaa
	 +NCoqtbEJ00BqqsVDxQ+4nPn9OkBF4cyxRZFsq/RUVkGSMymnhCCHyODtGJaBuaINZTrx
	 Xn5ctrtC5Y/FZAQU3iIf6WyIfvf5nN6hZS31e/1gW9nud0UFYwknxlxI1BgPHtix0RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s7zUcQ2j;
	arc=none smtp.remote-ip=91.218.175.121
Received: from mta0.migadu.com (out-121.mta0.migadu.com [91.218.175.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7A7606A31A
	for <cgroups@vger.kernel.org>; Tue, 22 Dec 2026 20:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=s7zUcQ2j
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iGeDVXVyCCcB0Fy1cXx63iNfZ/W4VueDk5MrMNX3/0w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797971811; v=1; x=1798576611;
 b=s7zUcQ2jko26NwfDXDtpj82AaYEl1r2pAEWNizesQxHubvtMATdB5ysPQmKA2YtL2xkSsxoZ
 BlJd6pdfwK9rMY+3EAQ+xUZUeo8yrp+qJQELNFK70tvTdB76VUkYdM4f5zSlCPndpEbLUXQ02sj
 H0fcy2ofu6W+k60PfusfOcX0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id baada39a516de9ef;
	Tue, 22 Dec 2026 20:36:51 +0000
X-Mizu-Trace-ID: baada39a516de9ef
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 12:36:49 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Christian Brauner <brauner@kernel.org>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Hellwig <hch@lst.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, Jan Kara <jack@suse.cz>, 
	Matthew Wilcox <willy@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 3/7] mm, fs: handle memory.high overage in buffered
 reads and writes
Message-ID: <ayrfO7WGWGidWwcB@linux.dev>
References: <20261122024737.2741569-1-shakeel.butt@linux.dev>
 <20261122024737.2741569-4-shakeel.butt@linux.dev>
 <20261202-entgleisen-erlitt-seelenruhig-b2b94243cd9b@brauner>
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
In-Reply-To: <20261202-entgleisen-erlitt-seelenruhig-b2b94243cd9b@brauner>

On Wed, Dec 02, 2026 at 10:46:23AM +0100, Christian Brauner wrote:
> On Sat, Nov 21, 2026 at 06:47:33PM -0800, Shakeel Butt wrote:
> > Writers hold the inode's i_rwsem there, and dirty throttling already
> > sleeps under it.
> > +		/*
> > +		 * A large write can charge a lot before the task returns to
> > +		 * userspace. Handle memory.high overage here too.
> > +		 */
> > +		if (!(iter->flags & IOMAP_NOWAIT))
> > +			mem_cgroup_over_high_throttle(high_gfp);
> 
> Seems fine to me. Christoph should take a look though.

Thanks for taking a look. I will CC Christoph in next non-RFC version after the
rc1 is tagged.
