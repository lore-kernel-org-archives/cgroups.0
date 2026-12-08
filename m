Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758031;
	b=kWGJ0ogj2Y34yh6Cx5zBH3T/d+00lXX7NRl2o6xMlRLjuqH1FyQBBwDD/BMATJAhEGUN
	 u/f8Z12ypG1EnMzqPVrZV6oHE1EYNE10JDiLwpBKz+fyKUp3dbMBw93sbxVXqzKkRyToK
	 L2tBBhqCw2SABrQUvvnbWlfEbzQJ5QphqG/0IAkKyM+Uhsn2ZK/X3ByevbLu9MhbnDIRI
	 mfM3o6hJta5eJogmwF2ZBmWFlg41SzFhiboCe6vNUSa04ueiOV7NnD0AQ46ZAKMfOb6o5
	 YnfAfaiasESsaJ6dxo/V7xxh+ZwZTiLHXgu6d8/2g/g/MSEHndXXgXjmJk4XnBuzTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
	b=MR0p+0eHOh+17dcpnYGUvbIv+DRcMdslYN6550r0CPVv5lFIJ+Lphh7jFep9epzKWl0J
	 NjA80s8P38QhAExiHeuAaXaqjEHZT3OVZePL2ukuQeLUCKWeP898g8Csn0nRTZBoW5LVZ
	 HKRd35LIHOL1lgn698FB2muUfcF0angf+o21+y5cxaSC8V9HcoYc+f16QMos6HZ5aSKke
	 1ads+Qw4W8izRp0zONFrLMKqQ1yFnL9u6ECTLUUxWVu9o31qQ4+IWNZPRhCmx73xJy+O5
	 UrrfmeuZHbFPSnM8svke7YK049eOWD46SzXLlX5w7xa3espq3PQ2tUBDQAM9bRZrpIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SO75TO0T;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710F7606A334
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 19:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710F7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SO75TO0T
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f22a8515eso15972885a.2
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 11:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796758029; x=1797362829; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=SO75TO0TmnPdUfP6mWZIhz/3RnTaxKMiVT0u8NV1TXDb41IngRK4G7gY5/avMuhGGK
         FrX+ZF5BoDLpDqX0sME4nUJBTLrv4Zp9fZcV5lcxnU1hhxH4SPWRJqKHGvE3kBOkjak3
         E5QJJRGVN1Dg/qHfsZ58PivpF1JKnm/f4yw+Fpmfwmsi5X2lQeAmGGv+Cj96fSZ/zY/H
         sbBdgAYYisHf39KsOLRozFRascKoMIZnZkPBcCNqPJEOKTjcHKQpPXC85oIK7rpD1qMT
         pHUkpYejzpSmrCw8Nmvxc0evj/2aj3l2+upLAF2YU2xbANA/cN0LrcqjtmUYoVK5e5YI
         uoLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758029; x=1797362829;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=gqZLmGCjhn+WZ7lcGchwyn/vBLbm95yjSqXd+14+HNvVlrZUm9XUlr1TuT6D+t1DiW
         OUE/tE35WGNoQjLyKf2TBe6k33U1jcND757g3LLknZfjrdeN5G1nuuFW63iWVolK3tvI
         nNToCKvdS9nRMEuhoBxoDc7qLi+PFNJwRl6SV9NyBX32dvxPkWDM/whDiri2SCU/vWXl
         KxAiepboYXQcChAbnzvQIqKhMLuQzbAZsB/r05XQgCcQdqPqpthU5ny4cIBpUwk36PNg
         b6USPRVeGc85iR2VF3DxlrbskjnLoNoJhhi8jcIt5BtPBHiXeKqQbCY09F+ewjQy8FRm
         t7fw==
X-Forwarded-Encrypted: i=1; AL+hErENmldkbYQv4PsjfitBwOaFxOGNSjAXuqFD6MYRZbS+4CndXuGKJ/EYPP5IYcmOvDak4oCadXRT@vger.kernel.org
X-Gm-Message-State: APuU4Z8SfZlbuW7gK8Oz0bKySXaMxeUauy5I5/F2FopCjQbGoK/wzC2A
	NDhb0ibdIKED6M+BkF9dbNIpClnEuuqdzxMXx3zDNNzTIDGezg9b9X0xoyCTVpZnHb8=
X-Gm-Gg: AZFdTZcWhGSLRzdmEf6smatYOcTWm1T23qWMYvPS1ffr3DhN3AjKmYuInTArhSae+js
	dmS9gD4Fn8aepY14cUfbm4IuNuGjhpGsTcaXGKDzXFdMCpAVC93YpzHQDwFBhgYg7bqZO/PvM2c
	M2Kz3fzuN5Gd3ewmvPKs4m8nLVh5qY5NyJ6TWbd+NSfiqqi5Pe8aYZxsQeHbbcMhIPFqM4eDnGa
	OHO1GCY7zT5oTeDt8z0gjVYHNCzd6fZ4jA/iBa65b6scWNoIxe+1x1+jT304vOa2h3l8a+IeIPm
	xDsnEKxfoNXqQWHA5ZAmid4OYo/EkTCeYrLo6o+5Ang0GUJ7dTWO5jIGSsYvFBfKii6oJfrJzwa
	RC5Sxjl5b+5LJ3UBOFIUi7r2/R10Cds9060i0FnOfLnTtEF+VOebNv9/qo5mtvTv65QtTL5aJRB
	M9wCdQrfIh0Hrkdw1TPxg0V979QbofTkOGFoLJAnUk51z8leitwnFPxAmtT9cSTgMBVdVWVDgl9
	cb5B09WjfHWAIBep6J6v41t0/O8ssEMqKwDbsiIK3HXMTqU/Zc1QqdrXETxmFzL8+ZHP0QlTUoy
	+cUYD27k1QUGRxt23AUKlAXSEqlrtxMomYD/Onbz6Xx50n/VUr1F3gIEwWdMwxvNCMBGN4/Ue3R
	nEi674eM=
X-Received: by 2002:a05:620a:2954:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-94ac2f44cb0mr94230185a.46.1796758029197;
        Tue, 08 Dec 2026 11:27:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f82c7sm236885a.11.2026.12.08.11.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:27:08 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 18/60] mm/khugepaged: base the recommended
 min_free_kbytes on common memory
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: gourry@gourry.net, Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
 Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <awMbTMt2M876rTy9@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <20261120-private_nodes_v6-v1-18-74f5f9a115c2@gourry.net>
 <awMbTMt2M876rTy9@yury>
Date: Tue, 08 Dec 2026 14:27:03 -0500
Message-Id: <179675802355.2841792.17344328811543103384.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-22 11:41 -0500, Yury Norov wrote:
> On Fri, Nov 20, 2026 at 01:09:09PM -0500, Gregory Price via B4 Relay wrote:
> > From: "Gregory Price (Meta)" <gourry@gourry.net>
> > 
> > set_recommended_min_free_kbytes() reserves two pageblocks per populated
> > zone to help THP allocations avoid fragmentation. The reserve serves
> > ordinary allocations, which use only common memory, so count only the
> > zones on N_MEMORY_COMMON nodes.
> > 
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> > ---
> >  mm/khugepaged.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> > index 2dc4245814df..a930d99f89da 100644
> > --- a/mm/khugepaged.c
> > +++ b/mm/khugepaged.c
> > @@ -3151,6 +3151,9 @@ void set_recommended_min_free_kbytes(void)
> >  	}
> >  
> >  	for_each_populated_zone(zone) {
> > +		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
> > +			continue;
> 
> This is the 2nd time you add this check. Maybe fold it into the
> for_each()? Assuming, you keep N_MEMORY meaning unchanged, that would
> look like:
> 
>  #define for_each_populated_zone_state(zone, state)            \
>          for (zone = (first_online_pgdat())->node_zones;       \
>               zone;                                            \
>               zone = next_zone(zone))                          \
>                  if (!populated_zone(zone) ||                  \
>                      !node_state(zone_to_nid(zone), state))    \
>                          ; /* do nothing */                    \
>                  else 
>  
>  #define for_each_populated_n_memory_zone(zone)                \
>             for_each_populated_zone_state(zone, N_MEMORY)
> 
> 

After taking another look, we only seem to use this check 2 or 3 times,
it may not be worth the additional generalization.

I think i'm going to leave it for now, and if we decide the pattern is
likely to repeat, we can add this cleanup on top - for now it's not
much of a reduction.  Once things settle the patterns should be much
clearer.

-- 
~Gregory

