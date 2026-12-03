Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260612;
	b=RsXJj6knA97RnQOhPeNCr5HsCBsDUY5ZlsH16mW+2bC5Wx8syWmD8p7aQlstmq+SgU1G
	 hi6tD2BZqUuSPItI+rUgczOoiuj0kvxqGte+rkpuRYsj1ASZYhItDjKkn08RTBfNYSXqa
	 aY2LveZiIXxMIaYHgDGgbLeFd0BE/QfUm1Cn22Fd1m35CiBRekneUnTtujqCMjwmMBcSk
	 thXs356aCtAQ+PNnqvR+c/7k4S/LFFZyD8SxEW5WUl/qTN//k1znO2h+een9oXvQtN9ju
	 pKuk8OMF6YB80cHjwwpz4NrUGI+bhNL1onJ33lCEY8MDead9dS9HGy9Ce/4eKL+S1gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EjfAGn9vpk52JIaXvrOcOG4z1svPNUcQoOir3Tlg724=;
	b=Ye9viKn/iI4eYvXjBM6zqMCk5coKUr5zy6hGilIXYFim8Uqbk+nYScfzfsHJylaTHakJ
	 ZUicC3lPooD5tdZiyi3tcGMnfwvknwXzdpQdqB3XS8MT58jnuorloGsnVr+0iSsGDc5dw
	 X2KWsobHR/X4fGD9fALXCQDIO0so6wN6iK9+5rFnsk8TGMvwKxM3qLZN5jn9UBparwVZs
	 bCpZvdETC+jottANEJGHdu4TKMfSCJIpC1OhvGM8u9RWuuPpAPMqW7yaH5ku53yf8dYN6
	 TVg9xaFzEsp/iWLi3H6M28CG5ItLmuIeuG9NGGFfuxu6ZemANth6c5L2s7GgN8SlxrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRf93obh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE40606A338;
	Thu,  3 Dec 2026 01:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRf93obh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B9DE1F00893;
	Thu,  3 Dec 2026 01:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796260612;
	bh=EjfAGn9vpk52JIaXvrOcOG4z1svPNUcQoOir3Tlg724=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FRf93obhB2tLuxu0uRieIGIWXogiavzAuMcVuebsOsIVYqWUKjw4dj8Yk6/k24cZl
	 QgTxkxxwGIyQ/CNVEvh8ybgDq0I3tef1MxUxryuViL1K0CI2S1+fybA3mrUAqQGm2o
	 55eLpOYTPY9aTnOFekjd/N9N24lyZrN9eG4ewuGUga8Vzm0Hrx4Ij1O6vdKsZfMLr/
	 TxSdx55igKldGGMhp4RR+3E/MmUDb080hoAM1Hxke44/WgctmQ3+UOOUR21H+L2DOL
	 E5m566UhAAJ+w3zRJNg9tcz9RxNTzEO+YshRw+8JrLYYb2p0ynWJvUKh+MFJSvB36r
	 wLF//31YCliWA==
From: SJ Park <sj@kernel.org>
To: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Nico Pache <nico.pache@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Zi Yan <ziy@nvidia.com>,
	Gregory Price <gourry@gourry.net>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	David Rientjes <rientjes@google.com>,
	Yu Zhao <yuzhao@google.com>,
	Vernon Yang <vernon2gm@gmail.com>,
	Zicheng Wang <wangzicheng@honor.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Kairui Song <ryncsn@gmail.com>,
	Xiang Liu <liuxiang.277@bytedance.com>,
	Ehab Ababneh <ehab.ababneh@intel.com>,
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>,
	Lian Wang <lianux.mm@gmail.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Hui Zhu <hui.zhu@linux.dev>,
	Maxim Muzafarov <maxmuzaf@gmail.com>,
	Tianyi Chen <hi@tychen.cc>,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	Kairui Song <kasong@tencent.com>,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations for MGLRU
Date: Wed,  2 Dec 2026 17:16:37 -0800
Message-ID: <20261203011638.1143557-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: 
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

On Wed, 02 Dec 2026 04:18:52 +0800 Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org> wrote:

> From: Kairui Song <kasong@tencent.com>
> 
> damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
> corrupts the folio's refs count. That flag is now
> bit 0 of the count (LRU_REFS_FLAGS).
> 
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

Looks good to me, thank you!

> 
> Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Kairui Song <kasong@tencent.com>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
