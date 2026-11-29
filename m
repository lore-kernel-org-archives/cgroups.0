Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795970450;
	b=KFYpHn/hz3mSuUrcDdGXN7Ar8xfi5TlqEp0ouIkbJecCXo+eTZo8yepmeUVYercMg/Kq
	 e7xKi+xAPoeohx9RallqGlZyqWDfCb9YnvsLe/mqaZlYZO+8AsW7Tzieov6NVAlwDXhah
	 LbiF/2XzkWWNS12yYhBkTmZ4I242/po/VjuJ4vkuD8pSWJLZEvwz3FX7GgmfUJ3EnvucC
	 x7z+pExPsoIEg37q3S+z0JS2x0oMVMyRhkSsYFykWj5GZf90QhmEG0woorTfR77PBBOqd
	 b/juu6r8uhlvg3eEuWwixeJ1LDqbndhWFfQYAoR5ROVzjkyrcdC4TYbSRzJmNbvsLHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
	b=FjimbST3spxfjuGB8v5Kg9+0zj7CuETf7j6nIvA2DXl3CDhdT73PT6Eldpli3oaDSrG5
	 766k5km9usnJeZjWbM+emScV8ZhMiY2LKWc7iA3nZdykOGJ3vnNylo7CGNKTd3XeNdiMd
	 sAV25TctpspPZKtYUnotIQvIaiAFQbIyrIjkeRF/ioBUd/hW26JxARLJN5BNl5aQncYsX
	 9v7UEDZWrgC6NQmOy3AVukD9BylaIbtXT3oBhNpmi3JnizivOWHdst+K7KUM5UXJd8cNs
	 5zQO4C2uxyS+r9dhmkLjhT87TVOAsov1YlRHN1p20OWcwX10qiDlxuJ5GyqVKfOBaXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9VrV84X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A68606A31C
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 16:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A68606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9VrV84X
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5118deebcfso1447270166b.1
        for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 08:40:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970448; cv=none;
        d=google.com; s=arc-20260327;
        b=kaYh5IweUcAp9IKM6VoMW+hsthlTdqBODuACZT/oW1fd2N7Gp5OZdGlfxzRcsP1jIb
         zAAHzQ6OQnnXO0o3yOkqz8PZ/aZ+/d57K+zZFHD27TWrYq0gX0bs6SxAwRArpH/VWmOX
         7o1SpBbfB5MOKnyPbRp0KP9jZTvkrQHeyFlh/W/5JYVDhES1JLrgenmlzM8Rqs2yUabf
         Hdz0VAObN6IAsz8ZFZvrMOMSB688bdi/itASZAyx4uzGWmHEOXcR9W1knvzzHailhk+q
         7p7OvzO8uLtUBm4yjgm1rIJoTenLThPQF7Nk9P5D3ixqcpqO8olnrJ1huVyBb29HnzDX
         W03w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
        fh=6cmxVzLmNTnTbSp8L4QC/M4niTW4+8R1Iaj2DeDv7oI=;
        b=SpmF0wkumitu4hIIANzhP0bizA8b16rJrWUVGje9mCKvDUqN/HT8DmpaAWHdAEKIdo
         wHzVOXdVYrgxOtc068XWiiwVqlw4SHYTeJsETw5qsDCW+p+74Fg492D2DmTaALbqiG92
         IqyWYCbeQcPb9DevG/Le0nyRRPpAioZhy4TuFPB5dhb5zjg2Ao8JuDUDWQ4YWJAs4GFW
         Vxgj9FrD2q2YLkpj0/oNYPBidYQ+4qWU73Z1ITZNFtWFE0L7DbEPSkw3Cqbp5icmbGHu
         59v5O6OAUsgFn+RaS3nsX7l5b6yIfiBA1H8Swz0kLBST1YPKXhZQqXZYAii7MmGgxxS/
         62YA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970448; x=1796575248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
        b=D9VrV84X4EtPxWXuMZSZizwrnBBDUpRxyC9FYefRLTKSlqOzH372VwX5QIyO2oMGwT
         BUyWaveaZc/JSOn+st/7D4oxLKyb/nPpQkrJoO+7ezTkI+Bu3ebRR6sWbEuM6cRB7Dj4
         StpP0F8ezK2+wtUXcSXCqTOKMNCdDbBu7qAYrUo+Nuq6eWIJdaN3CDZ760Xo1+Ujuod+
         aBTVsQlZKReXVh4CbNBz3C4vzzmpQs9zJs55r4aoU2VN4XIgdXDAB5PLLOJ68yxc+0/F
         Jun+GEKdrSbwcHo94heLhM5W2FJ7AtubuERLxrtT0zU5imdJy8ase5sbUtbfzk9SZuxW
         WsqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970448; x=1796575248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
        b=Dx1FB8WoIRqSTU6liV8d9aXodNTQa48a4r7aETU/Bev7tUv0jKI0RzCWwRopyMbzSP
         gkl7dDsyR4O+OqJ0liXK3kOOfjJRoUbr5rbUDwB41IjnkSABLnpzKVFQ0/PzQn0rExgT
         Mq1xnF357RcxVNa9/M07m5rWQAmoKSXLqq2QcmYw4j2WDllZlTLZ8Oi36iOKKYc0CriD
         FIAlk6MJCpbvVQcOCcnS3NibD1iTZdilJg7ksPDTSSJ/KLRz4NEApAr7bKKyDQtJr13v
         uKNh1t6BDx5dvBcoUh2uR215IED3OWZNym3d/yXqFyg36UR+CL7dJt4Nqlz3hzBjRGwK
         8Oog==
X-Forwarded-Encrypted: i=1; AL+hErELTBJOIYPuSmAx2Ya1I1Cf3/6dXZv8aHTWpckZtSSmNXgIDOu6hw/eft1lTsrnq18Kgwg4JMjo@vger.kernel.org
X-Gm-Message-State: APuU4Z/J/g8MdknOsUS/RYAVWeAxe/AxOSiAYHbMVJ0vjrlq/OFNx8RN
	CmC+/1RqY5ZbHA1UA1wuaY4ARRsYpgye0HhlPgh9NLisFSKR1WA5zSmTXHGFdAR2NQMS2m8mxuo
	I4boS36Ox9luZqTCZXJ/1YGils/6wpzI=
X-Gm-Gg: AZFdTZfNVPZv6kscgjE0N6Dqzy/GzCoSYZQTHJKcvPp3EVqqJtQ6O5ctSpd/varYasp
	xgE/phpSvEV3rftsJ6RrMgg+mj+f29hnADlA5smW9kYKLDe42ipR4Z6YjG7ZJqPOnD6xcq4BKIX
	t4MhlQSZey8Y/2GtNa87E7JLwK7vZOoDde6q9HjeL0XuhMqW2TzNMwpiLhxaj06ZT/izOFVdkgn
	pcpTHp2gpY9QDnipi2Nj5rDDhyAyFjHnIGX0UnGKxpIXfixTuSyHu3iGtjytWVw/sV2jZnzIgsY
	svHv1+/QwkBRkRHXdrAlt5ktfIfwh0UAygBVAvnGXblD/QRtI7AsVwVZuwLISbbz3uklXimaKGo
	5DzB+CE6h7jEGTX7ogzibBXrEBQQQS2Vc6Az+rV0kkEnddFFgfikAjHVMUKnd9K9/TFSl/fA=
X-Received: by 2002:a17:906:f5a5:b0:c36:7579:fe6d with SMTP id
 a640c23a62f3a-c513a88a87cmr2683371766b.11.1795970447824; Sun, 29 Nov 2026
 08:40:47 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
In-Reply-To: <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 00:40:11 +0800
X-Gm-Features: Aa3M54qCaoEclHakOqlR-gWaTMJU0QgUzq6reSaqrVkHTwvXnkwH3bkytOH5c6w
Message-ID: <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Nhat Pham <nphamcs@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Barry Song <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 22, 2026 at 11:32=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
>
> On Thu, Nov 5, 2026 at 2:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > Hi folks,
> >
>
> Hi folks - thanks everyone for attending. :)
>
> I summarized the points we discussed below - please let me know if I
> missed anything or misunderstood a point.
>
> * Control interface: Google is interested in a knob to cease zswapping
> (which already exists and will still work in vswap world). Kairui has
> a use case for remapping all swapped-out pages.
>
> Vswap currently bypassed when zswap is off; per-cgroup selection could
> be added as concrete use case arises (for e.g migration/compaction).
>
> David objected that a virtual swap abstraction should not carry a
> swapoff interface per se. Folks also asked whether making vswap a
> mandatory layer would make the implementation cleaner (Nhat will
> explore this direction and follow up on this).
>
> * Virtual space sizing: We discussed using vm.overcommit_ratio and
> vm.overcommit_memory to limit the host's logical memory footprint. The
> exact sizing formula is still unclear - Nhat will follow up with
> Kairui on whether it is acceptable.
>
> (Kairui, if possible, can you respond here for your exact use case? Do
> you want to limit physical memory usage, or virtual? My understanding
> is you want to gate physical + swap, which would be closer to the
> latter).

Hi, Sorry for the a bit late response, got too busy with many other
things recently...

For this part, it's a bit tricky, it's the logical / virtual part,
basically like memsw but without cgroups. We need one host-global size
for the logical footprint, enforced by the OOM killer, I think it will
be easier to understand with the usage described below:

Lightweight VMs are very common and we have a similar situation, and
nowadays they are increasingly even more popular for AI agent
sandboxes. Basically, these VMs run without components like user
space oom killer or cgroup layouts inside.

In one of our use cases, we give the workload a fixed logical
footprint, e.g. on a 2G VM with 2G zram, so memset(region, 0xff, 4G)
will work, memset(region, 0xff, 4G + 2M) will OOM (NOTE, it's not
about same filled pages, just to demonstrate the usage, non same
filled pages with high compression rate are also very common. And yeah
it can't actually hold 4G that way but you know what I mean ;-) ).

The underlying memory can be compressed or swapped. That's fine.
However, letting the app use a much larger logical memory size would
cause unexpected CPU time overcommitment or hangs. And leaking apps
(especially nowadays with AI agents :P) are very common too. We do
want to kill them.

With cgroup v1 we have memsw. With lightweight VMs + zram, we set the
zram size + RAM size to a reasonable size to limit logical usage.
memory.swap.max stops being a logical limit anyway since vswap entries
aren't counted there. Alternative solutions like, reclaiming memory on
the host side, is not always doable, e.g., some hypervisors force
hugetlb, or we simply have no control on that side for some platform.

Problem with overcommit_ratio is that it is limiting the mmap size,
not memset size. xswap provided a size option here.

I really want to know more about the Android case here too, does
Android set a limited zram size for a similar reason?
