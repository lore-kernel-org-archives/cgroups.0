Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990376;
	b=5LLDdfHbzxrPTP66/DmdvweURrf6HtF5Wwq/wW47mCBwkde2V3rInLuc+suPWH8Wi1Ij
	 59Pp2RL98ZA9Y7c3ErCh0jBzqi2HR9IlkqlHLJpTP9iBShcwyOIyKgkJiP2wrl438EenO
	 sHTlEDruVf1SYSRcxgcxbhUUuGGVJnJvYAJROPT2HKa0PunaXmWn+sc8AE4/GMSAE7gzA
	 +A/34UN7RC62wq1bUPCVxjj7szWyERno3ZfdpxHOtAdxZu84htozvKmprOxrQRr0OgPch
	 XGxerVhewAoXJaKlMQreXldHv0XEa7Ra/qBsOVusfJPQgq1L4npqBeMskOFlzJGEbBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990376;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2py5Grriz8RKgUnBY+fkVBBh4YEi9cu14eJThwGtTDo=;
	b=4AsX2Hlg37YGFzXA8IfFi3O+7bF8Qtle3tk4pP18FGuOAqy3OSUnZXlhbNbX0UmReKg5
	 F0YXv/ujLJHQvweJmJgae/ctQBm4DXEMS4F7pRWfZ3cTti2vrmPpFojL/s1IUIYxxgH4G
	 5zwnWlKzBhCVrrmMBxd/C9mk0y4B6ljlGc/T/t1RhiG4pfsI3SQW+KDcjzzT9I947XYPd
	 mCpwZCnZPBPG5N3KtXaw3PVo9Vc8JP11LQPghIGclSlGQ3JXTg4EEvKGL0KLBEsWn7Qho
	 fCK2TFNtJdqjBc05GRqd3k7KA9G8fqJcdbFMqv5YiMztTeUfEIKN1ZmklpdSjTekLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmwkdqnF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3031E606A31C
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 22:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmwkdqnF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B224F1F0089B
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 22:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795990375;
	bh=2py5Grriz8RKgUnBY+fkVBBh4YEi9cu14eJThwGtTDo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dmwkdqnFrjVWWkQU34zyB3mg/9AIXO42dZjtJootEW8yWJgLVTZl+9OHmv6puYqUp
	 L4Wgk7eNP9BiQrB7TzmLa0fQkGvhmXOgG2M8rTUvr++Q+LLW7lpmmfwkE8T8Vj/i5N
	 oWlBehthzBGieMxgzqApvgwo0ckrjc76IHQL/9EvePrBESyCv4VTIgUjVERL+NmO2F
	 HRz8BpOu13o2xQFIl3ztSMkOH18v/pmZSk80+dMZpbnDv2f8l+XNU98Bkf4BzJ1B17
	 fuWAW63Mo2gyNHSDUrdXkYtpuBJP989KZEUE/hFKwH9GMDUPfdMyMdObcTi+e6FNJK
	 vUJIevpl2lyew==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso11628143a12.2
        for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 14:12:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHC9Iq5HKj3P5y/S1Gq2oD5xEqlq01N1Xcfs4D5xwRNCdrK8KMl7fSp2uwWSoU+tDns6/miXG6U@vger.kernel.org
X-Gm-Message-State: APuU4Z+7qluXiQhDnu5WaEhWFWYjOMWI3RWw+QFtBOspDxXXyEOamFQl
	k9VGdM9OJVDAfSIsY04z1VausitEoRQbZjhkV6BLJ+dLKFBCHk0oaXZCrSOecjxMxfsAP9BtsWb
	x6uCZu+grkCBOVPxXKXSh1ruTl/WAvtgrVLdK5P1S2A==
X-Received: by 2002:a17:906:1103:b0:c41:1e13:4ba9 with SMTP id
 a640c23a62f3a-c513a52dc83mr1835465466b.6.1795990374614; Sun, 29 Nov 2026
 14:12:54 -0800 (PST)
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
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
In-Reply-To: <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Sun, 29 Nov 2026 14:12:42 -0800
X-Gmail-Original-Message-ID: <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
X-Gm-Features: Aa3M54p4CoYpzCWzttfelWIfC5jkfsYxWoUPiYA9WWfDHsSgcaMxhkmLqxVAbnQ
Message-ID: <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: Nhat Pham <nphamcs@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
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

On Sun, Nov 29, 2026 at 9:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Fri, Nov 27, 2026 at 1:30=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wro=
te:
> > Hmm maybe I missed that notifications? Apologies if that's the case -
> > I do remember letting you in but I wasn't sure at which time. But you
> > were eventually in right? I remember you commenting on some
> > overcommiting stuff.

He was admitted to the meeting late, and the same thing happened with
his rejoining attempt from the waiting room.

> TBH It's unfortunate that Baoquan missed about half of the meeting :(
> , a lot of shared context was lost there. We can have another sync to
> get everyone back on the same page.

I took the liberty of sending an invite for this coming Thursday
Pacific time. Let's put some discussion there. I would also like to
discuss some other swap-related topics there as well. Sorry for the
repeated event spam. I will set an end date properly next time.

> On the tiering topic, we've recently seen an increasing growing demand
> for swap tiering, due to LLM sandboxes. This is fairly new to me too,
> I mean the underlying tech stack itself is nothing new, but the
> requirements are quite different, and tiering fits really well there.
>
> I do hope we can collaborate better on this.

Yes, the VM usage and the LLM sandboxes are something I am very
interested in supporting as well. Let's see some proposals.

Chris
