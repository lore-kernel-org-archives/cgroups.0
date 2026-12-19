Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663563;
	b=KQL+b1NP3M4/xogX6ffc6CR/tue4aGh0nCS7Av+2Fd6k5z5Zb/ANdtPYsEu+v7+AeV15
	 iesUsYGkn8hiu1I+pIPMAv7I3zf5LcasBKiGFFtPLS+IONAvP6tshYNLI3EFkDLHApHCO
	 loW5j1rcTNpr0bViD8GMHrPBHoGaY60tmdnAM5Hwh4qMsp0eCAJM/d50R7b8z1UFGiZNp
	 NtvLKgkAzG53sUxKjZ/sUx89FAb9Y7om7MeTBzrJzJp/GSr6vwaevzspydahFMSdKhj5l
	 CEJuorUPlJy8AvEUAAAIjToasgompcbfT6gE0PwbDtjesO+ZIlH09M3SW4Q40NwvpSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663563;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PX8Cen/V7ZatITEHVN5FhIS2BwHm0tvoGomqSvv7C0w=;
	b=V3GsGGaKf7vyY1r2ixb7qhf7+Ynza+DmwKOxm6o9yKyP2lZJNRb96XiFYXDODechTJM5
	 /mQgQVBxNqRG3AlboHsJasOq+ayCn14/Gsa1P4mlM2kFSmyK5xresnpHjPS7rH1uH8zGB
	 FnMp6g+sKl+hKYea+lgOfKUQbOP+HVJdoQ8hnkBPiqPOq8wieEH+f6Hqw++oI5OQsmQJD
	 TpO/1cu73I6nF7g7LqJ+VErQnaFcDU5WKR0jHpSuINZJuv5C6jWk0CsBmbvUolSBRsVY8
	 h0hTfGglVnR+5vVYQeGkt1bqt1o0BxmI7/yJCerT9T5TXFDXak1YH0TBkYXmn3YG/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JBpADtJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4A5606A32D;
	Sat, 19 Dec 2026 06:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JBpADtJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42C61F000D9;
	Sat, 19 Dec 2026 06:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797663562;
	bh=PX8Cen/V7ZatITEHVN5FhIS2BwHm0tvoGomqSvv7C0w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JBpADtJnePk8YG6pCHf8EB6QwkjUgzY4G2aU5AC7owNQUx+M4VgB+swnQg2O+DaVh
	 PUnfQ+xH6xgSHZs6FTgcKiVcqM1PlLJC2A84fcxK2TURC33n0bPDDgQze9uZhCjdLK
	 M548I84RzHi2SD7sVlrdYZdK0PCHu6+nQ2P0r+xA=
Date: Fri, 18 Dec 2026 22:59:21 -0800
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
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com,
 Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4] mm: fix /proc/kpagecgroup oops during large folio
 allocation
Message-Id: <20261218225921.a7c116a05875001ca395ddfd@linux-foundation.org>
In-Reply-To: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
References: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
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

On Fri, 18 Dec 2026 18:47:21 +0900 Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org> wrote:

> From: Daejun Park <daejun7.park@samsung.com>
> 
> Reading /proc/kpagecgroup can oops when a large folio is allocated at
> the same time. Reading the page_owner debugfs file can oops in the
> same way. Both need root.
> 
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer.
> 
> A PageTail() recheck after the load misses a page that becomes a tail
> and stops being one in between. Instead, decode the loaded value in both
> readers with memcg_data_lockless_objcg(). It returns NULL for every
> value _nr_pages can take. On 64-bit big endian it also returns NULL for
> an objcg at a power of two from 2 << 32 to MAX_FOLIO_NR_PAGES << 32.
> For example, s390 maps memory at address 0 by default, so with more
> than 8 GiB an objcg can sit there. Non-kmem folios charged to that
> objcg then read as uncharged, and the hwpoison memcg filter skips them.

OK, a root-only thing.

> Tested on x86_64 with KASAN (mm-new): six threads read
> /proc/kpagecgroup at head + 1 of THPs that are faulted in and
> unmapped. Base oopsed in 4 of 4 runs of 300 s, this patch in none
> of 4. With a test-only udelay(200) before the load, base oopsed
> after 0.23 s and this patch ran 300 s, rejecting _nr_pages at least
> 120,480 times (0x200 in all 600 logged). Compile-tested on s390 and
> i386, not run on big endian. The allocation race was run only
> through /proc/kpagecgroup.

Which is super-hard to hit.

>  include/linux/memcontrol.h | 45 +++++++++++++++++++++++++++++++++++++++++++++
>  include/linux/mm_types.h   | 10 ++++++++++
>  mm/huge_memory.c           |  3 ++-
>  mm/memcontrol.c            |  4 +++-
>  mm/page_owner.c            |  2 +-
>  5 files changed, 61 insertions(+), 3 deletions(-)

And the fix makes changes all over core code.

otoh, the conversion from open-coded reads into
memcg_data_lockless_objcg() calls looks like an improvement even if
the patch didn't fix a bug.

you-know-what tells me that we can fix the oops with a couple of minor
changes.  It comes down to whether maintainers think
memcg_data_lockless_objcg() is desirable (I do!).

(s/unit/ulong/ in the folio looks like a nope, but it doesn't actually
grow the folio on 32-bit or 64)

--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ struct folio
-			unsigned int _nr_pages;
+			unsigned long _nr_pages;
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ folio_memcg_check()
-	if (memcg_data & MEMCG_DATA_OBJEXTS)
+	/* A PFN walker can find the _nr_pages of a new large folio here */
+	if ((memcg_data & MEMCG_DATA_OBJEXTS) ||
+	    memcg_data <= MAX_FOLIO_NR_PAGES)
 		return NULL;
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ print_page_owner_memcg()
-	if (!memcg_data || PageTail(page))
+	if (memcg_data <= MAX_FOLIO_NR_PAGES || PageTail(page))
 		goto out_unlock;


