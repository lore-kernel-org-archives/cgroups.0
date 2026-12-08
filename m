Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755404;
	b=pxDqpXKoSsnCwiqAgD47xYi9r0N0zGYVr1wmTn9TjC3n+bkWiaYQy8lhYy4f9R/z9hPS
	 TkWGSO+Rxcf4IrJe31T9bLHqo7/fZawwbz8h8K10exh53QXOrzG3mrPYZXLRDLLWCZPJz
	 VUk+nrEgJNSJcpw9wQNgLF7kRTTjvmlHgzeB9gAQjOsbhpypgTPXxIYOONxAmtUTGJE+N
	 DimF2//ve2AKWDi8wNBK32VSVDU1Dg6Ck2gxuMlrrm8x2Yb7AQI3mIuvdr/uaN2qQm7Km
	 KaHymSdNSwwHNnHtvTQUDCaRxkA9e2kQe1RfkpyAyRqwJLCKZ6ZGHEaGCC7fKALWUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755404;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Oc8lpdVhZ+qI9Pycl81Bq87T4Ohqc8zF0knwJ++uqtg=;
	b=yoO8vGuwN944/EixnNIOb+BE+I84fWS7zvdMK5huuXxwjsfWMz1fwk4i6QzOeA3WyWn4
	 ET8qVj9sGC96vDSeSQ+YikdC8pXilrT2515r3jSkAo61WdBw1/IFO6+L0GtG+x2s+PCSV
	 Vk62kh5PQEhDlPq+7iKe1rkg2Rw6ADKa1ONLATYyqRfPEF/VxDXPo9g3qxuayLzgbny4Z
	 Yzdw2ToPcofkNcgBO4d8jPqQdZEcJBzix+EhwgZbZRE/p93MoM7trz85qHR7pNsBV5Ywn
	 f3+u9YkmtOiLgnS0ZrFp7rbqGVDYBmehWuLiZHSQuonVXzIcHcTW7RS+jvW0rQMEiUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAYRj+Bq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26C4606A335;
	Tue,  8 Dec 2026 18:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAYRj+Bq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D5D1F0092B;
	Tue,  8 Dec 2026 18:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755403;
	bh=Oc8lpdVhZ+qI9Pycl81Bq87T4Ohqc8zF0knwJ++uqtg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eAYRj+BqgLB/jLRxBYayFhVnuy60eWoNZ+cUK9jRtW0Aru8r8S95Z/NxP/ZDj3vhr
	 vqf69z6Mt/cqphOqzg/c2iYO3KqLgUrCWu6n2ZYycVqVLnBJ5xusiGrxuB105+mJ/U
	 Y96uVaky4K0itkcRGUk72FbNDgp59dLaeBLX8yY42xn8qnfQkllsouVMZMXgyCHEhS
	 VH8MqktFRSIbiCv5FnfS9OUrS8dgG438y9Nqosiz+zbcDwQ8ECB2Fnri/WIdz1Fl/I
	 jzNsZcuJEW7wC6WCnOP96ZbsPL3EK6Qk76ifetcOmo4ypgvfTI0NE8HhSSeLK1SBBC
	 vffJ0h8koppbA==
Date: Tue, 8 Dec 2026 18:43:21 +0000
From: Harry Yoo <harry@kernel.org>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Barry Song <baohua@kernel.org>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Meta kernel team <kernel-team@meta.com>, 
	Linux-MM <linux-mm@kvack.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axhNTcxU-BWU47mg@thinkstation>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
 <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
 <axezbfycwzxsFa87@KASONG-MC4>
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
In-Reply-To: <axezbfycwzxsFa87@KASONG-MC4>

On Wed, Dec 09, 2026 at 02:09:08AM +0800, Kairui Song wrote:
> On Mon, Dec 07, 2026 at 10:07:21PM +0800, Andrew Morton wrote:
> > On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:
> > 
> > > > ---
> > > >
> > > >
> > > 
> > > Hi Harry,
> > >
> > > Out of curiosity, in what scenarios do we actually need to switch between
> > > MGLRU and CLRU dynamically at runtime?
> > > This has turned into quite a monster, with tons of corner cases.

Hi Baoquan,

I don't have a strong use case for this, it's just fixing a correctness
problem I noticed :-)

> > But this patch isn't only about the switch - it's also about a zone
> > losing all its memory before the child is reparented.
> > 
> > That being said, the patch is quite a pain for my merging and
> > scheduling plans and it seems to be churning around a bit so I'd like
> > to pull it out of 7.4-rcX hotfixes and into the upcoming 7.5-rc1 merge
> > window.
> 
> I'll send a FG v9 very shortly, based on Harry's v3 I think, (I've just
> done the re-testing after rebase to v2 and just saw v3..).

Apologies for the trouble :')

> The
> conflict is purely because of code shuffle. So Harry's fix comes
> first I think? The conflict is still trivial.

That's the usual process I assume but I'm fine either way if it
causes pain.

-- 
Cheers,
Harry / Hyeonggon
