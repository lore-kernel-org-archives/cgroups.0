Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651266;
	b=ULmtW1/SxzomHovbd2qpu3y0BP25sHm1miWQH4rRk+ktas8HKMJoXK/uPPUuUF0f1++u
	 GXnmtPlAWHz38Go+y8wxkV9l3HHjVAi1QX1Hs2bXYOknORj/jc4Xj0pjDVvrQbRkNv179
	 PHn1kwldYZi8DJAaYMu5Af2buc80nAryxuErw6pNuAmeYviLeH0dc0S5PyW+v6BJFGwxe
	 WpRZDTDASF+gZ0YwEx/CRFP65VymFPGYgCS/Dsz66qM/BB3nD9qucPf+PVCGWRI/kjBK7
	 7go4F3Q5WBY04IjUjb1mvkwpnqGpTj+aOzbOZAOpTAKTJQPl2f8+B4QF+xKJkfdhxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651266;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y4nAB9uZ8Iec/W4yFOP5Go1AGeoktrQQ/PIHNTmHPK0=;
	b=dwPGJDdQ2GkB33DzZQhbCnQqJMwG5+KnIGC1sCAUdp3xdRNmR0Nfz2LxtEO4gIRukg18
	 vcblCLjP+anfRaOdt3stdQ05wYT4+kfZVFBhbi7+f0JhZJNW2bdnxWn/p7Xd2i+tq0bgC
	 x15ZzwDCXrRWWSgiKX1/0PBCQtGwI9Qqj+d8CTLL456P4TKzFOPCZNdgkgx82kR66phq4
	 rKeWCNRoTGXrLi9pJLZ2gOj+S2x4uWpFnRnszVFHOf3ae8C69HqCNR/LRbo4YgaPTrPFE
	 IctR7zDU1xXUKZJzyhQPECcH9EIZIc8d/6xgH69abvaNX/pk76RPGt9G5PKkr5bYWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KT7u5wgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB75606A31D;
	Mon,  7 Dec 2026 13:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KT7u5wgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B182E1F00A07;
	Mon,  7 Dec 2026 13:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651266;
	bh=y4nAB9uZ8Iec/W4yFOP5Go1AGeoktrQQ/PIHNTmHPK0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KT7u5wgZBReQXggS4rmwke5TWt3njP8UL/doBEWrb3k9A3vXwwpWPXytvT6Obwt36
	 DaP06KwDQZwzqOMhdAFElLUMVWpDtEMhJFRjuwaUaspit0gayUM7gaW93AX4J+Ffrk
	 c2+ldXhsUDq5UxZGSDeQBLamsMj3rKtMhVKiInKO1BAChMDWsdfLh2XXBXOt8k6gob
	 pXtJnQRI1Dp3+tfEizvq93UEud086T7jbj2VtVtrvwZ5JQNoTohVhsxMvyqGq+KmmT
	 wmOdEL9wlQLzIjN8UyqTe3wOwgF6OdVZEgaaUr5v7tWFXEXycax6UxbSqZaiCt7lk9
	 xxvTXu3k4JCPQ==
Date: Mon, 7 Dec 2026 13:47:44 +0000
From: Harry Yoo <harry@kernel.org>
To: Qi Zheng <qi.zheng@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axa4dcVBWx0jZZoK@thinkstation>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
 <5373ceb5-3a9c-49ca-b738-7fcb13530f27@linux.dev>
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
In-Reply-To: <5373ceb5-3a9c-49ca-b738-7fcb13530f27@linux.dev>

On Mon, Dec 07, 2026 at 10:53:05AM +0800, Qi Zheng wrote:
> Hi Harry,
> 
> Thanks for fixing this!

Hi Qi, thanks for reviewing!

> On 12/7/26 10:15 AM, Harry Yoo (Meta) wrote:
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index a44cdbb30569..63bdf6900aff 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -4725,6 +4725,32 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
> >   	}
> >   }
> > +static void __lru_gen_reparent_size(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
> > +				    int zone, int type)
> > +{
> > +	struct lru_gen_folio *child_lrugen, *parent_lrugen;
> > +	enum lru_list lru = type * LRU_INACTIVE_FILE;
> > +	int gen;
> > +
> > +	child_lrugen = &child_lruvec->lrugen;
> > +	parent_lrugen = &parent_lruvec->lrugen;
> > +
> > +	for (gen = 0; gen < MAX_NR_GENS; gen++) {
> > +		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> 
> Do we need:
> 
>                 if (!nr_pages)
>                         continue;
> 
> With that, the common "this memcg never had MGLRU pages" case is a pure
> read, and the redundant lru_gen_is_active() evaluations in the loop go
> away as well.

I wonder how much we care about performance here, but this seems trival
enough. Will adjust in v2.

Thanks again for reviewing, Qi!

-- 
Cheers,
Harry / Hyeonggon
