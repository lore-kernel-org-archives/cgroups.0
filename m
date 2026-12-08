Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698713;
	b=dZRCCiSy2Zu4MJHh8883V4LS4sCdk8+IJHb3VbQ57PIh7Kz/L+DWLgHSK0F5WbxSKwN/
	 3FZ2E8p/TfhxN1x+kYNmnY/QLB3x+72e7aUCYPZbnprLIly0Phe2CdFnZaizPP2WW4L1b
	 m+Rtyh1xuq0Epq7ynpR/u3/+vZ8s1FyU4OupszauNHXHIPp91JsKI+AQDWwxBkzFjXbqX
	 ErjRky8QpP75lYXJaa4TTmkA6DI9/IT6XkXRbiVvqSk+4vMHEOqc3Upg1/Nj2JGgWEsEt
	 rERAr+O3JZMUmGnJ7vsLc4NPl6Pk/w/rbmIfjQuJ6EVab8gR7F9laE6knunLaB+o1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AszqYacMO6SRN1Vl2yxHidp3n+Wn3oW+RIF7eL0a8K4=;
	b=3KpBHhWAn5l5TvzoHjpwacPQ6pPwhWTRo2RAcV9N/3hdwyRMZOc3izrcgZdG30SQbhKK
	 cdjOn9OoCKEhD6i/qaxYRhdBuayKKhEOSNfxsbCqXs7mhVFke+x8mY0qB2Hf3eCJ5pX6A
	 lAenS2QWpP7lJwDxD2qeXv7LZJGcJrFSd+5/LnWYhspsgSlTleZKLysIWhSh2qwYe0WXV
	 bt4Yb89W6Q5BRy6IoBf3nWzwIPmDxMYmSflZZoeASwRSRQn5+TOgbh7wLOvMOHMyQuNI5
	 D+K0X0iyUraVUsYcy8Y/mqhgVytVhprLpU7un1TfCcuqjxOH/yAIlxG3JHr9t3KUyxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VnrQ9k75;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283E4606A31D;
	Tue,  8 Dec 2026 02:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VnrQ9k75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCA3A1F0092B;
	Tue,  8 Dec 2026 02:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796698712;
	bh=AszqYacMO6SRN1Vl2yxHidp3n+Wn3oW+RIF7eL0a8K4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VnrQ9k75g9atiM9c8+ArWgdHSYOFxk5hr+4xaFGolu22r4uJZoDCMmxO5qOKY/tk6
	 wW4NlVUpT1fw4OQNwKY7vjU29QLwtpugrT9uGGnpKFC1wSPazy2wzryf0EO3E7Cb2H
	 1htXNVpZUNfuO6WAYqje8ylVFV3tb2mGGB7HJyfo=
Date: Mon, 7 Dec 2026 18:58:31 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: daejun7.park@samsung.com
Cc: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>,
 David Hildenbrand <david@kernel.org>, Matthew Wilcox <willy@infradead.org>,
 Zi Yan <ziy@nvidia.com>, Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner
 <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, Ryan
 Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song
 <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Suren Baghdasaryan <surenb@google.com>, Brendan
 Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Sashiko
 <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
Message-Id: <20261207185831.ec705da03a14188e0c416ced@linux-foundation.org>
In-Reply-To: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 08 Dec 2026 10:11:09 +0900 Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org> wrote:

> From: Daejun Park <daejun7.park@samsung.com>
> 
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer. Reading /proc/kpagecgroup as root then oopses.
> print_page_owner_memcg() can oops the same way.
> 
> A PageTail() recheck after the load misses a folio that is freed
> again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
> instead, so the reader gets no memcg. Make _nr_pages an unsigned long
> to keep the bit in bit 0 of memcg_data on 64-bit big endian.
> page_owner tests the same bit to print "Slab cache page", so also
> check PageSlab() there.

Thanks.

Changelog is a bit painful, sorry.  "mm: fix /proc/kpagecgroup oops
during large folio allocation" would be more typical.

And let's lead with the important info:

: Reading /proc/kpagecgroup can oops when a large folio is allocated at
: the same time.  Reading the page_owner debugfs file can oops in the
: same way.  Both need root.

The mm/huge_memory.c hunk alters a comment which was added by
mm-unstable's "mm/huge_memory: set memcg_data before a split page
leaves the folio".  That's undesirable for a cc:stable patch, but I'm
thinking we don't need cc:stable for this.

