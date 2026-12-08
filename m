Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711973;
	b=usy6qfbOtauX3fvbw8itsMQ7F5nxGX000yzNyPYBDfKws9qSZGkRWZT+Ijg5k1AahsoE
	 HIOZ5PBw9vBVdkDfguf584whypIYW0NfJrtXwH6sXo8wiONINUvHJX594L2K9kEoXf7t5
	 0P6cW91dEOTjgzAXcnUgBUPDejjI4+hq4YuHbuxHdEeUaxIOMfvXT9V0ZRIvwX6bK54yo
	 BBhGB57+eJI0/FEOmtq/YWiZPdAhhLsJE8LnU+RZx9lTIMBoXclqqIEaMYtM3mMpqh3IE
	 QX+VlB0V2BBoFDVSdhL0SW3Q6gx2TIWpfKpRtOlhTrg3JZ9YfW6yrQoAO9WMM4SG+Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711973;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FqgNXjgadKg3obO2ZO9GHJNB8AyeiwHtaFQDatp55FU=;
	b=XUf4omagXr6G/eCJALyZUBhW3y9UDNjGvRs/D2zjn2bx9ccSn3KklQKOyQ7//AB+BN7D
	 Ma3uzh8IShq4EB0FXDEUj5w9Gl2ePQsJ//7UBiLGpPSIpvOb3Zr1I3vQAxUdJtF0ORDDX
	 MA8E4KArOYYVbyBp9q84RVi82LaMKStKijhrXORBLvDBy7V9DXW7iHkkmvupN0h6sDJo5
	 ejU5xW4jzqRdBs/U1JK3a4Z8jma64Q8YhZTc369sEeneJXkKmtHieWw7uzDlUJogVB7dk
	 Clq0Wz5Kx2ed3A8SrDqKE+MAjdsgYnAwm50vCKsnPJzh31CSZhHjOWMSj+K7QGgpRag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hBXlogdW;
	arc=none smtp.remote-ip=95.215.58.71
Received: from mta1.migadu.com (out-71.mta1.migadu.com [95.215.58.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5EA606A32D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 06:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hBXlogdW
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Pl4R4DY0QNSDSWC18sDt9L4nehF9TJlZjSAh27XAaFY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711970; v=1; x=1797316770;
 b=hBXlogdWJLcMkn0vSM1qdfaAHp7n5CN3rvUzKBGuGXyYAJedZWENPgJZqSdp3boB0UHWDRYQ
 tBW39/gK5XY1LKb6YuGmvcfUpzTIr5iaCi6sUKqWOBq/tKtjVrTT683VFZIYBiRZn0GZl/RPoeJ
 EuGZ/5b589VtfVyxE5B6U2GA=
X-Envelope-To: cgroups@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id ab9768c454431626;
	Tue, 08 Dec 2026 06:39:29 +0000
X-Mizu-Trace-ID: ab9768c454431626
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:39:20 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Barry Song <baohua@kernel.org>, "Harry Yoo (Meta)" <harry@kernel.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	Linux-MM <linux-mm@kvack.org>,
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>,
	stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axemGIlNOCLXtIkA@fedora>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
 <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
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
In-Reply-To: <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>

On 12/07/26 at 10:07pm, Andrew Morton wrote:
> On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:
> 
> > > ---
> > >
> > >
> > 
> > Hi Harry,
> > Out of curiosity, in what scenarios do we actually need to switch between
> > MGLRU and CLRU dynamically at runtime?
> > This has turned into quite a monster, with tons of corner cases.
> 
> Very good question.  Claude:
> 
> : You asked this in March [1] and so did Michal [2], in the thread for
> : a6a8c087dce0 ("mm/mglru: fix cgroup OOM during MGLRU state switching").
> : What I can find:
> : 
> : - Server fleets which can't reboot to change it.  Yafang said they are
> :   enabling MGLRU on Kubernetes production servers that way, and want to
> :   turn it off again where a workload gets worse [3][4].  Kairui said
> :   they keep a fix for the switch downstream, as a fallback in case
> :   MGLRU doesn't work well.
> : 
> : - Android.  init.rc writes /sys/kernel/mm/lru_gen/enabled whenever the
> :   persist.device_config.mglru_native.lru_gen_config property changes
> :   [5].  That is an experiment flag, so it happens on a running device.
> : 
> : - Distros which build MGLRU but leave it off.  openSUSE has
> :   CONFIG_LRU_GEN=y and CONFIG_LRU_GEN_ENABLED unset, so its users opt
> :   in through sysfs.  There is no boot parameter, so even "turn it on at
> :   boot" is a write to that file after the LRUs have pages on them.
> : 
> : - What it was added for: a kill switch for when MGLRU misbehaves,
> :   354ed5974429 ("mm: multi-gen LRU: kill switch").
> : 
> : So I don't think we can take it away.  A boot parameter would get the
> : distro users off the live switch, but not the first two.

Then add boot knobs like lru_gen=on/off for distros users, keep
/sys/kernel/mm/lru_gen/enabled for system which can't be rebooted to
switch. Like this runtime switch will become corner case, we can
better evaluate it when tuning or fixing.

> : 
> : What we didn't settle in March is how good the switch has to be.
> : "Works if the machine is quiet" is a lot less code than "hitless under
> : memory pressure", and we have been moving toward the second one bug at
> : a time.
> : 
> : [1] https://lore.kernel.org/CAGsJ_4xA3tApXCs2S-sZh2qA9RK_1masQ7nb1NYyCHXwnP9FAQ@mail.gmail.com
> : [2] https://lore.kernel.org/aaW6UwI1JuXIgz59@tiehlicka
> : [3] https://lore.kernel.org/CALOAHbBRBot0EXmzPNb2zpgC2GV5NfnzAZuosTb-iygjaw3U=w@mail.gmail.com
> : [4] https://lore.kernel.org/CALOAHbC0XbvG4OCy94j+ZUyTZt65QB0Y=p1UwKvGcsgcWKy7mg@mail.gmail.com
> : [5] https://android.googlesource.com/platform/system/core/+/refs/heads/main/rootdir/init.rc
> 
> But this patch isn't only about the switch - it's also about a zone
> losing all its memory before the child is reparented.
> 
> That being said, the patch is quite a pain for my merging and
> scheduling plans and it seems to be churning around a bit so I'd like
> to pull it out of 7.4-rcX hotfixes and into the upcoming 7.5-rc1 merge
> window.
