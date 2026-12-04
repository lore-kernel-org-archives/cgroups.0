Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416376;
	b=QrNIvVFHNjqU0ZsGKa5qyLQjQbEd+Sn0JmzV6T+ZzNz7Txkakesj6FzUhEjvJuwNAixz
	 QUesc02z8eVp6/OqHy7h2FhwLHGcH+h4ExX+2vd3LMjMjQkuBQNNUT6jKr/HcHSuRT+6s
	 B/ecERZut/WKKGR8w7OUUkKG1PlbkT5Y3hoTgqzOFfH/Kv1aBp3izOVnFP6mFf8Rw0p1r
	 8KJ6O5gYIrgNyHiYBJPQvlk0Dmt0iAWAr9EcszikF/XNROw3IPrMPGdsEVI4uU4dQRx2+
	 oFMJdnX/DxQ/sosZJEI6RLo6tsWLxxwERtBTZWqEwjPNsMZiqhF95mbpFa4zuUnwDoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416376;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=c3davbxekaBfsKcGQyugBat0CsqsDpZaz4L9qNBVavc=;
	b=kcoQV4NBYYw59IwcsnE/qRjAkltvmyvVJH6SKaJ1kSrDzPfoTdJcssQreQ9+vO60gHU/
	 IRPXBwHThUPT3TQARZbDnI1EWRiuYXaSMtfzoXfcUM8kMGu9chBIU3HRNmfo+Yhf55QyK
	 ztZA9rz99yj+MVEIjYtR8/aaW6cUXarIrBOpc9nouoz2bJmiD2oRKLefa6KstfrEq8UK2
	 3DuZK591k8FyRKrwxmKPCn0npebOzP3qJiQTZQtbbz0YjGYAKasmIzeF/2WKGM1Unzw1N
	 17MuFNGIeQG7TjPHH8hMQjm/jaEBPIs7ciAhzaVYb43tEJiolRdjlPpUFTB6z/yhWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=ZC9cUkbv;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89DD606A32C;
	Fri,  4 Dec 2026 20:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=ZC9cUkbv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=c3davbxekaBfsKcGQyugBat0CsqsDpZaz4L9qNBVavc=; b=ZC9cUk
	bvwSJfzoc/p8W57rODD5OQJtBhMus1fJKPA4psLcb3hthXGMP8iSoIO09MWb13xklWqzQn7oskJ1B
	g2VWA+oN6ISZ86VX5+D12om/D7P7AiNKlFRFG0z7Q6D1P86GTNDLWNWbKZq6qO0XvnGwiqLSXMTda
	5lp2NwDWSHKj5v3AHE1NusnwRtnoP1OnJ10zvb+5z2snFy9Ma6EGMGq+oRW0wBEVQ5sNoPClIMJDt
	iFsaBgwCbgPTJgEoei0MLO+zKfiShKPhujkJiKnHpy3ff2gDY1AiqQUc+9Tg7KJHBrQ2BY6zHCh1M
	QTrzyBYP7J76dDRaGsf1IpgXLhAg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZZwl-00000002XTT-48RR;
	Fri, 04 Dec 2026 20:32:00 +0000
Message-ID: <23c44369bd3577dedc5026cdf37e7b48bbd4b740.camel@surriel.com>
Subject: Re: Virtual Swap Sync
From: Rik van Riel <riel@surriel.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>
Cc: Chris Li <chrisl@kernel.org>, Kairui Song <ryncsn@gmail.com>, "David
 Hildenbrand (Arm)"	 <david@kernel.org>, Baoquan He <baoquan.he@linux.dev>,
 Michal Hocko	 <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt	 <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, Kemeng Shi	 <shikemeng@huaweicloud.com>,
 Barry Song <baohua@kernel.org>, YoungJun Park	 <youngjun.park@lge.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)"	
 <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka
 (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Suren
 =?UTF-8?Q?Baghdasaryan=EF=BF=BC?=	 <surenb@google.com>, Qi Zheng
 <qi.zheng@linux.dev>, Axel Rasmussen	 <axelrasmussen@google.com>, Yuanchu
 Xie <yuanchu@google.com>, Gregory Price	 <gourry@gourry.net>, Wenchao Hao
 <haowenchao22@gmail.com>, Jonathan Corbet	 <corbet@lwn.net>, Hugh Dickins
 <hughd@google.com>, Baolin Wang	 <baolin.wang@linux.alibaba.com>, Tejun Heo
 <tj@kernel.org>, Michal =?ISO-8859-1?Q?Koutn=FD?=	 <mkoutny@suse.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan	 <kunwu.chan@linux.dev>,
 Meta kernel team <kernel-team@meta.com>, Linux Memory Management List	
 <linux-mm@kvack.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>,  "open list:CONTROL GROUP - MEMORY RESOURCE
 CONTROLLER (MEMCG)"	 <cgroups@vger.kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, Wei Xu
 <weixugc@google.com>, Yosry Ahmed <yosry@kernel.org>
Date: Fri, 04 Dec 2026 15:31:59 -0500
In-Reply-To: <axMYDd1BrX41s_H1@cmpxchg.org>
References: 
	<CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
	 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
	 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
	 <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
	 <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
	 <CAKEwX=MsPkczkkU8HsbOOCC-Ntf5k2wea+u51cgdnpGy4vD-uA@mail.gmail.com>
	 <axMYDd1BrX41s_H1@cmpxchg.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 14:44 -0500, Johannes Weiner wrote:
> On Fri, Dec 04, 2026 at 11:30:46AM -0700, Nhat Pham wrote:
> > On Tue, Dec 1, 2026 at 10:27=E2=80=AFPM Chris Li <chrisl@kernel.org> wr=
ote:
> > >=20
> > > On Mon, Nov 30, 2026 at 4:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com>
> > > wrote:
> > > > Ah I see. It's logical footprint, but enforced on an
> > > > allocation/used
> > > > basis rather than mapping (i.e address space reservation, which
> > > > existing vm.overcommit modes regulate).
> > > >=20
> > > > I think swap sizing is still the wrong interface for this.
> > > > IMHO, it's
> > > > a crude emulation, with some downsides:
> > > >=20
> > > > Say the desired logical memory limit is 4GB. We have 2GB of
> > > > physical
> > > > memory limit, so we emulate that by setting swap size to 2GB.
> > > > Now say
> > > > I have a hot file cache of 1GB, and 3GB of cold anon. That
> > > > should be
> > > > allowed, but you'd thrash prematurely or OOM because you can
> > > > only
>=20
> It shouldn't be a vswap blocker. This is as incremental as it gets.
> No memsw setup is broken, no zram setup is broken.

Agreed. The current upstream kernel does not support the
total logical memory limit functionality, so this should
not be a prerequisite for merging vswap.

This is something we can integrate later.

--=20
All Rights Reversed.
