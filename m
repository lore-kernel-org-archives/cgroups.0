Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935241;
	b=Xvp2lEGB0vlAHpJXw1fY4BIhBPKrIRvfZZk0+Saw+9SmAyMaQQtHOnzdK2wv0v9GeAwC
	 7G9v6pPblS3okomN2TsRZRaw/ry4ct+E6TDoQysaJD5H5My8JrP072wTCKkQ0GVhGDKfQ
	 iiVQnKyhlP0c8oujWS2FttnYAld3+gh4w9F/9iaAAuhKLt4E/66kumAcOwsXMZgFQqWp8
	 Hv8yB3b/EcAog9p5uAA7UWMqZqdFmtifMoJqq1oVlilg8MuIXob7Zpu1hm2WORL0u4Q+Q
	 qkyVRgUBh5vvMksfByHhKYqgNKAMl8h3JdWfY2LSfR3wYlHVcm6oD56sxPuccYvCC7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=0PBUpB+LlqTdMGt968bH6O0EwoFO4VfBa+9Nh9nD+dQ=;
	b=PkAMiZoZO2U+npKmSQT+BNBk6afuXB7c+JzSs8kCQan9qc/dxwlId9LzPVq48dN2JfkZ
	 GnES0a/cro3EKiJcZkga2TKn5cafxgP8bLNxs77zuAwm6+0bpzWNv/9NC6azlHqEWeIj9
	 25V6xzejs0m+1krP1kzeD4Fhuw+FDFBBmOoz80c1eshWFzgG6cAmmOprFzOBZwc2ydrbo
	 +4aBxbq2ACN7ZC8jIoMRW9NIzeCJXG7j28YzJO6jSbpqO2fZQrHrS/7DedmPaIodBwl6U
	 1EE8t/ioSpo+CTlqN8nXKfmaf5y58OYVZm6YqNlDYMou9oVwt/Z84v/+joVmU+u4xQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vY98gdGV;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27827606A325
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 20:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27827606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vY98gdGV
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4fb5d96b3so2626037b3.1
        for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 12:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796935240; x=1797540040; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0PBUpB+LlqTdMGt968bH6O0EwoFO4VfBa+9Nh9nD+dQ=;
        b=vY98gdGVWCbFjjUkougxtyxxyJbPR2tGx/rhYR7eGIYfpFtmExllTRHJZtFTFXAd9j
         5wGbJJPF0HC8a7Rdlprk611VZdYD+KykNYZzl/i7AB56QWKm8VLHZOYi1ph8xnzvGzTa
         0K7bN71Zxmbx+dKZfwyK1vbxypfnCBGowsXk8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935240; x=1797540040;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0PBUpB+LlqTdMGt968bH6O0EwoFO4VfBa+9Nh9nD+dQ=;
        b=CO6NGjagznw6AEdcYuJOJj5m0h3lLK0Lks/Gh5gTOE5QEcvlUyA4hjww3mQIP1gtnA
         WnvvDdq3d2sE+md9R5EICFCdzqrDTv5RDRgTTinhJuALQVG/Zy0tDB1sBoUDw9nbgXsA
         vVGOaqrEwFB8dmRRz7e+LPh+tBEhFIqN0FbbwpIIdCO5TUK2P75JGTmR3Xpu5XnIj06j
         5UeAZ2jYs5XRKWn+Od+2BbBmL/lJyGNgzZbutEvYBKNZYyAFlVog4ofdV2Uq0tRuX3BH
         wF+11p5iHkz3nNVDSVXiw35ej2GbTxI/3Rxpn1/xn31pzRTSTBcRy7Z3ZMrra3ScNxIX
         66OQ==
X-Forwarded-Encrypted: i=1; AL+hErFjF5mVT6PtFCMdcE0dWmGXIGsBR1ofqGU+R1Q+rGY+gEtbHEW50oe0WPVTwC/Bcmn2WODIF8Kk@vger.kernel.org
X-Gm-Message-State: APuU4Z9LFoFzHkQnvvN9KZDhMp2SzeKAK0YGAfM9u66OI3fZqMj5E1q3
	g75vMyschuqMIoftn07DShq3y7jd0Ku/I/JVPvxJiu+jdk/XkagnjOEbh+CfmvBISx8=
X-Gm-Gg: AZFdTZdyKaSpVVJK3X4iCTFzP4MaCw88PP00fsDGrrjkKwDxmxwJgncr53FR74QrGW+
	lwv4qSO7Zmzy+/Rv4r5mGsjgeuoUly7q9BwJVZD1uOLIAaUOb82PYVRyQveEV2cTufoJLgA8aJc
	AgEJlyhAs05IRLDUcqWnLFqo/pkv8j2T/xt91dE+MUeZekprkOWR8Z5Tb7XBlOLWfmTE9eKyKb+
	Hsl4hPZE7IldquYtob1r7J38DKqg5zi99xzyffG2nol92XBIVLalOHeqbUUTlp3P2mp6I0EIZhF
	snfM2MWJc6c5k/BeO97wcqmvUoa5+j8CZBOOHXfujPJ1a4N2YnSlVTrcRmdn7ETIi07MHXvnmZ9
	V6MJk80jYaggmmUVY3FGoIKATopyfjLcwQJLGVxw6JjSab4hfkfP2n2EvmwoYvIvM/gnhYNkUw2
	qKMKpLbqpZmFyGgNVa52R3EkOYxceJ/p7kd07JSzJNpbWhkt9cC+rLFSyWhibaR+Cq99HjcV84Y
	iFMURAjrhuafYIe6t+iLDiIyC7z0OU0fqudxQ/TH//sHuhZ3yAAAsEStwompDWOZpntlehKj9xR
	sE/p/8mS/2FVMQE64l4HescdZ44TM0LocxIMHHR6aIeOKV/leRghEOZ/khzTSVV8jkhQ8uzp1Mn
	00xdePkawoRU8ijFlPsI5kU6DERnanLH+GxFr8yM6vYCqEeUeBQQVgeJb2tZ5v5+yHsX0FoVNFR
	913892efqIdk+Uvzonb0ckjgMB6yT7vkDAyEAW+ym3OzLKFDbBHJRLGx70cT0i2cSogcSMPvIvB
	KDT406NW1PLg6ULnzM=
X-Received: by 2002:a05:690c:9986:b0:8b0:c8be:f884 with SMTP id 00721157ae682-8b75fd38143mr218087b3.1.1796935240183;
        Thu, 10 Dec 2026 12:40:40 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea5ff50sm1141507b3.4.2026.12.10.12.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:40:39 -0800 (PST)
Date: Thu, 10 Dec 2026 15:40:38 -0500
From: Chris Down <chris@chrisdown.name>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Suren Baghdasaryan <surenb@google.com>,
 "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>,
 Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
Message-ID: <axsORlbPDkhOIeNV@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Shakeel,

Thanks, this looks good. I've reproduced the issue and stress tested it
under various sanitisers and things seem quite nice.

For the series, with the kernel-doc warning from patch 6 fixed:

Reviewed-by: Chris Down <chris@chrisdown.name>

And for patches 2-8:

Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
