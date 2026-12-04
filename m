Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348148;
	b=4cEtHWjte0i0oI9bcfXvXj2a30mv+CF2p/mG3uEwl6WKX73N14Wu7xijOMI6nmSDY+Rw
	 XjKQjvdjyUtndTaDDCdSpmV8L8l/QQXlHuDjmD11V3gVQmd35RZYZRph8dhO80R1fNfVS
	 HJUYdPsVZv8ujxZH82F8HoyKK1wcw2sWwvMw7KJ4Ns5M5YOP37V7+HdiyoV2GegFxq0Pl
	 pYOLtYq7fQm2g0TMFJxvWuNwtBzo4HAb00o4DbfXOlF11q+6oWwWI/A6vfXNsuEVFNpPb
	 PW2+sX8fg6wysYIDySNjzazL//Ljq9MrPpB50f5K77c9WgHIUIgoMU1bAFMVYDJX5Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348148;
	h=DMARC-Filter:DKIM-Signature:Message-Id:To:Cc:Mime-Version:Date:From:
	 X-Lms-Return-Path:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Subject;
	bh=PW1iqvgxc2u/p/hh3q6ktgCRHbECoExBHi5nArpQNfk=;
	b=apPwuvvxmKafPUExJuShkWD54fu503FHrjozHD/igI18pPWRBs3K5mJMQJBQzzGqLVtF
	 P/su0Ry7JAxP29+/f3PDI2HYAJv2C+N+HgG17em8TTZOeomEF+fG2qo0DpLHAHrvC9isU
	 Y7CLAiN0HvvqUGhiFC6gi2DwqDglc2a4hFrpkdIzDoqZzJgNoLH4JDs7hl7L3y+JGvmRN
	 lsIfG8DTpRUbdphrtPahmuTQaTTUnZ/d3aD8o2AEqpZwQWGXYm5ndAZ5XKyF4uS7w8xlj
	 0LyhULrEoj6XY4KpqEu02dbeHlP6TTgPByntlioc6HSbs3lILK6zh8kJyxmeHPksJ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Tpx+HWZa;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A677606A322
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 01:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A677606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Tpx+HWZa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796348142; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=PW1iqvgxc2u/p/hh3q6ktgCRHbECoExBHi5nArpQNfk=;
 b=Tpx+HWZaL7zYJFeCIdfC0TgbFH3b7AL4o53pQc07jZifhnoPVQZuKmo++L+EbgUu6paAXn
 /OM91JB0dze20kgZgQAQPsSApr0OC0zXOhN/Ww89Wr1mxfyGbb3nt9KuXauEocvd2OxQ4d
 B5okqat1Zwm2auK+Gv4FgAbkluhhCm1e2ibAJ/p5S9LcaQREg2i5Ibl4f0DJxyNghxNCq1
 +sd8yccfp0cFRJmYG3QlJLooyZa5CE5YJlpaio34WmJym15ai4nreb+YUitIseWhtr15H5
 1QtIANC0S5nSXuiTJPgH8lYz5okRwpYJgkaQs+kt/8eKHjR86w4BDhNfs0vnfg==
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.941cb9ee.e50d.4d57.b1a8.3ec531fafe68@bytedance.com>
To: "Jens Axboe" <axboe@kernel.dk>
Cc: "Christian Brauner" <brauner@kernel.org>, "Tejun Heo" <tj@kernel.org>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Christoph Hellwig" <hch@lst.de>, "Josef Bacik" <josef@toxicpanda.com>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, 
	"Roman Gushchin" <roman.gushchin@linux.dev>, 
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	<cgroups@vger.kernel.org>, <linux-block@vger.kernel.org>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Date: Fri, 04 Dec 2026 09:35:37 +0800
From: "changfengnan" <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+16b1218ec+572321+vger.kernel.org+changfengnan@bytedance.com>
References: <20261203130234.3718286-1-changfengnan@bytedance.com>
	<bb6feec1-5985-4963-abd7-c57d5078b1e1@kernel.dk>
In-Reply-To: <bb6feec1-5985-4963-abd7-c57d5078b1e1@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: Per-bio cost of BLK_CGROUP=y, measured after 7693e1350b06 ("memcg: make MEMCG select BLK_CGROUP")


> From: "Jens Axboe"<axboe@kernel.dk>
> Date:=C2=A0 Fri, Dec 4, 2026, 01:59
> Subject:=C2=A0 Re: Per-bio cost of BLK_CGROUP=3Dy, measured after 7693e13=
50b06 ("memcg: make MEMCG select BLK_CGROUP")
> To: "Fengnan Chang"<changfengnan@bytedance.com>, "Christian Brauner"<brau=
ner@kernel.org>, "Tejun Heo"<tj@kernel.org>
> Cc: "Shakeel Butt"<shakeel.butt@linux.dev>, "Christoph Hellwig"<hch@lst.d=
e>, "Josef Bacik"<josef@toxicpanda.com>, "Johannes Weiner"<hannes@cmpxchg.o=
rg>, "Michal Hocko"<mhocko@kernel.org>, "Roman Gushchin"<roman.gushchin@lin=
ux.dev>, "Michal Koutn=C3=BD"<mkoutny@suse.com>, <cgroups@vger.kernel.org>,=
 <linux-block@vger.kernel.org>
> On 12/3/26 6:02 AM, Fengnan Chang wrote:
> > Hi,
> >=C2=A0
> > Since v7.4-rc3, commit 7693e1350b06 ("memcg: make MEMCG select
> > BLK_CGROUP") forces CONFIG_BLK_CGROUP (and with it
> > CONFIG_CGROUP_WRITEBACK) on for every CONFIG_MEMCG=3Dy build.
> >=C2=A0
> > After it landed, our block/io_uring performance test kernels got 4-14%
> > slower on single-core io_uring 4K random reads: 3.8-7.4% of IOPS with
> > the task in the root cgroup and 7.1-13.8% in a non-root cgroup, on
> > cgroup v1 and v2 alike. =C2=A0Where the core is the bottleneck that is
> > +65..+172 cycles and +208..+590 instructions per I/O.
>=C2=A0
> Ugh... Unsurprisingly, because people seemingly never performance
> test features they add, they just assume it's free. Or if they know
> it has a cost, then the excuse is usually "but it's behind a config
> option so people can just turn it off", when the world runs distro
> kernels anyway and distros turn on everything under the sun.
>=C2=A0
> So yes I think a series (greatly) reducing the overhead of
> BLK_CGROUP would be _highly_ interesting. I'll echo what Tejun
> said, do it step-by-step, and have profiles and numbers for
> each step.

Get, When patch is ready, I'll send with profiles and numbers for each step=
.

>=C2=A0
> Thanks!
>=C2=A0
> --=C2=A0
> Jens Axboe
>=C2=A0
