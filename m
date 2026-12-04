Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413460;
	b=YwDxQCKPDKYW8adQFRYLl1yu8Jd/xiGcZ8LEPCtF3eAHWv+c5rvzwGaubiwdqALS1Nye
	 g5Pr0BpouPvV35H5Ifj1i/by+dRX123znAipCUX15N9KRoeviC5THkNTIX1SYIaW6VA3Q
	 pqrAL+Jw8m/s8AKUpaZS8X7H6IDHjok0KOr9TMEiWwJ0D5c7NG1N6deHFG3qqQZKr+68h
	 1c9TrCx4Nw0p3AYboaI/Wq2LZeBoGOrPvmybNjq/l5wF507DQdrfSDKWXQN2iYrRWVWw1
	 aHK/zXvGleUz/DxnV3z89QUwxPi8l5fd0x5AmPYBg64AoO+vcCLPQIIEtAS7HfgFjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=L0fNvtPEN5CTbmnrKUGEGY9uS7zufaxf96c+iJlh7KE=;
	b=bAmLJ6fMLI/ZEKFxfOHohXCA1F/TeQ41YTdizOBXGorXFArkwjt301dJx3sa75IPj8Yt
	 Rksu0FzDUJa7Z1Iof/mfu3P/DflVr0/Hz7LlokVxE0qtIdnzHRPD1hCufNKU/5+TKCr/K
	 X1cdpp+mivcY/6788xrxC7drhB7X4x3Hil/PcGlUig0DzO71jFfW1cEATCsdQ87voWBeH
	 eACDw9GP6u1xvdTod6cwh4qkYIoLIkDGn4FbMnkAjALWj2K1Obw+Oy9ubUBKoX1MyUc1Z
	 9kEAdwTHYKZAs5R5HqDug6XGfOMDjaqdTeXN9AzoOr2JI9/x3040Cv+8WwAW6IcXWIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=NBIITo+I;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B70E606A322
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 19:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B70E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=NBIITo+I
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5c0d8a835so15609027b3.2
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 11:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796413458; x=1797018258; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L0fNvtPEN5CTbmnrKUGEGY9uS7zufaxf96c+iJlh7KE=;
        b=NBIITo+IYyhPFVfOqj8jVX/8pVgaRDipUoxYrLGHK8Sr8qfQZK6PmivxgyNr8OyJRD
         MhdAl/PRr6JVvwQuXVydVjNyMdrqE/9glEBK2679/JxMEzr/hm70/A/6/cowLdln6cI8
         VYR7e2NwL7qy0Gq1flc0eJNVs0Oc9bmaYGf03Jp2/AAItl/CyvCkP2vTlRyG32kbYW2g
         STkyP7NrwEc7ZaanqJN4cutbwpOXmctxUZsObnqsAGBZG+3RDuOlt6DAuevVpCrh65n3
         DPUfUXNb4BnfUvN1vWSpTyoHI0o+9+k2EzUAkMvSdiqOWEBSGhBp/uGMOF5ll5SNoUh/
         RGfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413458; x=1797018258;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L0fNvtPEN5CTbmnrKUGEGY9uS7zufaxf96c+iJlh7KE=;
        b=GCNtbAioipnSzUrNe55SI82GSXAGXCM+HFkyhHxRf/uC+x10t1i6pyymjVbIGhZAhB
         zJZp9SQ2SHETs9ZiUqbLmEHU/dCIXkLb6wsVZATu5+k0CiC3mnTSTQCeWTqxFVKeiGPE
         QYi39W8QxQ7AeBh4Ugcyltdd1tev0r99J4YVit2ueIiVmRnzV4WvFQU1wejyqmGxlJMF
         rdN3EVElFMDOKHjJnEsNrIIgH7UwbHAo2TU60rr8bvQdT9a6LvvO9jQQ/p5HseSwVWVf
         iCPws7bvIzYh+9hLAfH0LHnkf57AYXdMfXsqEHCh3Nx69djVmtEdmNXfP3NEKXsDgEbK
         1QUg==
X-Forwarded-Encrypted: i=1; AL+hErFYi0xoypfIQuXi2vhPHE9T39sUyRvURJ+BT3bfhzxXa+l+3J3qqswuGlYBGKGDY26u8hlnZzVN@vger.kernel.org
X-Gm-Message-State: AB4q+uEfl2OBO8CG3kQJcs3Ec+av73Ces08CfBJGFvX7OBTvwevz4ubO
	VZ4m/+LtGu5aa9qnHy/kZPs1SOASfiXUb4q8oRPDHF/vp7C97wmZzRoSMCbq7fN+RTE=
X-Gm-Gg: AZFdTZdmQ6CRk0yoa6lFb3oO0zwPXInoW3ptWKDeFYwbM4OJUqg7KhCIrKAKX2aqZJJ
	RgL2HiB6xtBr8I8mIF8pjjY4BnukGlo9sUkagm6okVH2uDtKqUBFhro3G+08U4F5nxwdsBgprdu
	pd8Y0IOWsIsvNi5j1vrLuq5mFw+/QNY5PiITOAH0tOzjq4zjV5jkGzA0kBRDlD0EyREjSaWRqgs
	j2cOKxXRQlZHrCZpTPQeARywX35oT9z+OSgybpNHVlXM1SUGSonlZIOuO0qQ3uEW+mbBkwUHesM
	m9fLRux0Df5SJ3L/9Ru2DMmbIAOsYoHI5JAEmX/Rn9ydTQPY6vGZezU7vlcd4aohA6AfHxaFTwm
	p2CR/ygsQEyjoDdeeVv2CfVM8CNOoMKY3Z0kwFRcsxImZtSWWHshrScUerOFP1gr40JQOD5Wq2A
	RM+SadUX5IB38+wxymf9/1V3CTiBzBNJOLbTDuQv6BaaiEVT9nbNGX6Wf4JKPGpmjePGMrQ59/i
	OQwlwSMwPLjmpsSyj4u8mw+QK2Oeng2NaCSRxrGQUNOC8JUJIJU97QLY33u7L8mmSRglZsV+q4i
	SIG0Moy+4KfKbsDdHzcc9HCVua0=
X-Received: by 2002:a05:690c:7344:b0:8b3:be52:9832 with SMTP id 00721157ae682-8b660df2a37mr17782487b3.43.1796413457979;
        Fri, 04 Dec 2026 11:44:17 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10477sm13901007b3.43.2026.12.04.11.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:44:17 -0800 (PST)
Date: Fri, 4 Dec 2026 14:44:13 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Nhat Pham <nphamcs@gmail.com>
Cc: Chris Li <chrisl@kernel.org>, Kairui Song <ryncsn@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Barry Song <baohua@kernel.org>,
	YoungJun Park <youngjun.park@lge.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren =?utf-8?B?QmFnaGRhc2FyeWFu77+8?= <surenb@google.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>,
	Wenchao Hao <haowenchao22@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	Linux Memory Management List <linux-mm@kvack.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>,
	Yosry Ahmed <yosry@kernel.org>
Subject: Re: Virtual Swap Sync
Message-ID: <axMYDd1BrX41s_H1@cmpxchg.org>
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
 <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
 <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
 <CAKEwX=MsPkczkkU8HsbOOCC-Ntf5k2wea+u51cgdnpGy4vD-uA@mail.gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKEwX=MsPkczkkU8HsbOOCC-Ntf5k2wea+u51cgdnpGy4vD-uA@mail.gmail.com>

On Fri, Dec 04, 2026 at 11:30:46AM -0700, Nhat Pham wrote:
> On Tue, Dec 1, 2026 at 10:27 PM Chris Li <chrisl@kernel.org> wrote:
> >
> > On Mon, Nov 30, 2026 at 4:26 AM Nhat Pham <nphamcs@gmail.com> wrote:
> > > Ah I see. It's logical footprint, but enforced on an allocation/used
> > > basis rather than mapping (i.e address space reservation, which
> > > existing vm.overcommit modes regulate).
> > >
> > > I think swap sizing is still the wrong interface for this. IMHO, it's
> > > a crude emulation, with some downsides:
> > >
> > > Say the desired logical memory limit is 4GB. We have 2GB of physical
> > > memory limit, so we emulate that by setting swap size to 2GB. Now say
> > > I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> > > allowed, but you'd thrash prematurely or OOM because you can only
> >
> > I think you and Kairui have different requirement and assumption in mind.
> > You seem to want the maximum compression. (Max memory savings).
> > Kairui's usage case cares about the consistency serving quality by
> > limiting the total amount of swap (a bounded performance penalty
> > caused by swap). My read is that, page faults have a much higher
> > access latency than RAM. He is trading less memory saving for more
> > consistent run time behavior. The compression ratio is determined by
> > the workload, which lacks consistency from a job scheduling
> > perspective; he does not want a high compression ratio if it causes
> > too many page faults in the worst-case scenario, which would impact
> > serving performance. It is OK to OOM there, because if you have too
> > much swap, your worst-case performance is trashed anyway. In this case
> > the solution is to increase RAM not increase the swap limit.
> >
> > Both requirements can be valid use cases.
> 
> Yes, my personal use case is closer to the second one (maximum
> compression), but I'm actually describing both use cases here, and I
> think static sizing interface seems wrong for both.
> 
> For the first use case, gating phys mem and gating swap size
> separately is not the same as gating "logical memory footprint". It's
> essentially the equivalent of using memory.max and memory.swap.max to
> simulate memsw. It's not quite accurate tbh. That's is my point. The
> user is only still using 4GB, logically speaking (1GB file and 3GB of
> anon). We're violating that guarantee, because we give the host 2GB of
> memory and 2G of offload capability, which fails to serve 4GB because
> we incorrectly predict the split.

IIRC, Kairui mentioned in the first meeting that he tried emulating
his usecase exactly this way in cgroup2 and it didn't work.

Kairui, please correct me if I misremember.

IMO, the best option is still a transparent virtualization layer at
the bottom. And an optional control plane on top for those who care.
One that actually fits the usecase, doesn't get in the way of those
who do not want it, and composes well with the rest of the kernel.

I know I've said this a few times without offering a concrete
proposal. But I'm also in the camp of people who do not care. I worked
with everyone who thought they had such a case at my company to switch
to psi-based utilization control, and still think this is a better use
of resources. It would be good for those who have that "fixed cloud
capacity" case to lay it out cleanly and help design a solution.

It shouldn't be a vswap blocker. This is as incremental as it gets.
No memsw setup is broken, no zram setup is broken.
